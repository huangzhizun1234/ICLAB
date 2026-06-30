#======================================================
# Synopsys Synthesis Scripts (Design Vision dctcl mode)
#======================================================

#======================================================
#  Set Libraries (請依照你的環境解開註解)
#======================================================
# set search_path { ... }
# set synthetic_library {dw_foundation.sldb}
# set link_library { ... } 
# set target_library { ... }

#======================================================
# (A) Global Parameters
#======================================================
# ★ 1. 你的 Top Module 名稱是 asyn_fifo
set DESIGN "asyn_fifo" 

# ★ 2. 雙時鐘週期設定 (對應你 Testbench 的 100MHz 與 40MHz)
set WCLK_CYCLE 10.0
set RCLK_CYCLE 25

#======================================================
# (B) Read RTL Code
#======================================================
set hdlin_auto_save_templates TRUE

# ★ 3. 因為全部寫在同一個檔案，所以只要讀這個檔就好
analyze -f sverilog asyn_fifo_final.v
elaborate $DESIGN  
current_design $DESIGN
link

#======================================================
#  (C) Global Setting
#======================================================
set_wire_load_mode top

#======================================================
#  (D) Set Design Constraints
#======================================================

# ★ 4. (D-1) 宣告兩個獨立的 Clock
create_clock -name clk_w -period $WCLK_CYCLE [get_ports wclk]
create_clock -name clk_r -period $RCLK_CYCLE [get_ports rclk]

set_input_transition 0.5 [all_inputs]  

# ★ 5. (D-1.5) 跨時鐘域的最關鍵設定：宣告 False Path
# 阻斷 DC 去計算 wclk 和 rclk 之間的 Timing，避免合成卡死
set_false_path -from [get_clocks clk_w] -to [get_clocks clk_r]
set_false_path -from [get_clocks clk_r] -to [get_clocks clk_w]

# ★ 6. (D-2) Setting in/out Constraints (精準分類你的 I/O)
# 寫入端 (wclk domain)
set_input_delay  0.0 -clock clk_w [get_ports {wpush wdata wrst_n}] 
set_output_delay 0.0 -clock clk_w [get_ports wfull] 

# 讀取端 (rclk domain)
set_input_delay  0.0 -clock clk_r [get_ports {rpop rrst_n}] 
set_output_delay 0.0 -clock clk_r [get_ports {rempty rdata}] 

# (D-3) Setting Design Environment
set_load 0.05 [all_outputs]

# (D-4) Setting DRC Constraint
set_max_area 0      ; # Optimize area max effort          
set_max_transition  3  [all_inputs]   ; # U18 LUT Max Transition Value  
set_max_capacitance 0.15 [all_inputs] ; # U18 LUT Max Capacitance Value
set_max_fanout      10 [all_inputs]
check_timing

#======================================================
#  (E) Optimization
#======================================================
check_design > Report/$DESIGN\.check
set_fix_multiple_port_nets -all -buffer_constants [get_designs *]
compile_ultra

#======================================================
#  (F) Output Reports 
#======================================================
# 確保 Report 資料夾存在，否則 DC 會報錯
report_design   >  Report/$DESIGN\.design
report_resource >  Report/$DESIGN\.resource
report_timing -max_paths 3 >  Report/$DESIGN\.timing
report_area -hierarchy > Report/$DESIGN\.area
report_power > Report/$DESIGN\.power
report_clock > Report/$DESIGN\.clock
report_port >  Report/$DESIGN\.port
report_reference > Report/$DESIGN\.reference

#======================================================
#  (G) Change Naming Rule
#======================================================
set bus_inference_style "%s\[%d\]"
set bus_naming_style "%s\[%d\]"
set hdlout_internal_busses true
change_names -hierarchy -rule verilog
define_name_rules name_rule -allowed "a-z A-Z 0-9 _" -max_length 255 -type cell
define_name_rules name_rule -allowed "a-z A-Z 0-9 _[]" -max_length 255 -type net
define_name_rules name_rule -map {{"\\*cell\\*" "cell"}}
define_name_rules name_rule -case_insensitive
change_names -hierarchy -rules name_rule

#======================================================
#  (H) Output Results
#======================================================
# 確保 Netlist 資料夾存在
set verilogout_higher_designs_first true
write -format verilog -output Netlist/$DESIGN\_SYN.v -hierarchy
write -format ddc     -hierarchy -output $DESIGN\_SYN.ddc
write_sdf -version 3.0 -context verilog -load_delay cell Netlist/$DESIGN\_SYN.sdf -significant_digits 6
write_sdc Netlist/$DESIGN\_SYN.sdc

#======================================================
#  (I) Finish and Quit
#======================================================
report_area
report_timing 
exit