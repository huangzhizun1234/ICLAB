`timescale 1ns/1ps

`include "../00_TESTBED/PATTERN.v"

`ifdef RTL
  // 假設你跑 RTL 模擬時，終端機所在位置能找到此檔
  `include "asyn_fifo_final.v"
`endif

`ifdef GATE
  // 加上相對路徑，讓 Testbed 知道要去 Netlist 資料夾底下找合成完的檔案
  `include "../02_SYN/Netlist/asyn_fifo_SYN.v"
`endif

module TESTBED ();

    parameter DATASIZE = 8;
    parameter ADDRSIZE = 3;

    // 宣告所有的連線 (全部使用 wire)
    wire                wclk;
    wire                wrst_n;
    wire                wpush;
    wire [DATASIZE-1:0] wdata;
    wire                wfull;

    wire                rclk;
    wire                rrst_n;
    wire                rpop;
    wire [DATASIZE-1:0] rdata;
    wire                rempty;

    // ==========================================
    // 實例化 Pattern (產生激勵與比對)
    // ==========================================
    pattern #(
        .DATASIZE(DATASIZE),
        .ADDRSIZE(ADDRSIZE)
    ) u_pattern (
        .wclk   (wclk),
        .wrst_n (wrst_n),
        .wpush  (wpush),
        .wdata  (wdata),
        .wfull  (wfull),
        
        .rclk   (rclk),
        .rrst_n (rrst_n),
        .rpop   (rpop),
        .rdata  (rdata),
        .rempty (rempty)
    );

    // ==========================================
    // 實例化 DUT (你的 Asynchronous FIFO)
    // ==========================================
`ifdef RTL
    // RTL 階段：硬體未定型，需要傳遞 Parameter
    asyn_fifo #(
        .DATASIZE(DATASIZE),
        .ADDRSIZE(ADDRSIZE)
    ) u_dut (
        .wclk   (wclk),
        .wrst_n (wrst_n),
        .wpush  (wpush),
        .wdata  (wdata),
        .wfull  (wfull),
        
        .rclk   (rclk),
        .rrst_n (rrst_n),
        .rpop   (rpop),
        .rdata  (rdata),
        .rempty (rempty)
    );
`elsif GATE
    // GATE 階段：合成後的電路已經是實體邏輯閘，絕對不能傳遞 Parameter
    asyn_fifo u_dut (
        .wclk   (wclk),
        .wrst_n (wrst_n),
        .wpush  (wpush),
        .wdata  (wdata),
        .wfull  (wfull),
        
        .rclk   (rclk),
        .rrst_n (rrst_n),
        .rpop   (rpop),
        .rdata  (rdata),
        .rempty (rempty)
    );
`endif

    // ==========================================
    // 波形輸出設定 (Waveform Dump)
    // ==========================================
    initial begin
  `ifdef RTL
        $fsdbDumpfile("asyn_fifo.fsdb");
        $fsdbDumpvars(0,"+all");
        $fsdbDumpvars();
  `endif

  `ifdef GATE
        // 告訴 VCS 去哪裡讀取合成出來的 Timing SDF 檔，並標註到 u_dut 上
        $sdf_annotate("../02_SYN/Netlist/asyn_fifo_SYN.sdf", u_dut);
        
        $fsdbDumpfile("asyn_fifo_SYN.fsdb");
        $fsdbDumpvars(0,"+mda");
        $fsdbDumpvars();    
  `endif
    end

endmodule