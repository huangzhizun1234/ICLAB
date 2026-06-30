`timescale 1ns/1ps

module pattern #(
    parameter DATASIZE = 8,
    parameter ADDRSIZE = 3
)(
    output reg                 wclk,
    output reg                 wrst_n,
    output reg                 wpush,
    output reg  [DATASIZE-1:0] wdata,
    input  wire                wfull,

    output reg                 rclk,
    output reg                 rrst_n,
    output reg                 rpop,
    input  wire [DATASIZE-1:0] rdata,
    input  wire                rempty
);

    localparam DEPTH = 1 << ADDRSIZE;

    // ==========================================
    // Clock Generation
    // ==========================================
    initial begin
        wclk = 0;
        forever #5 wclk = ~wclk;    // 100MHz
    end
    initial begin
        rclk = 0;
        forever #12.5 rclk = ~rclk; // 40MHz
    end

    // ==========================================
    // Golden Model Variables
    // ==========================================
    reg [DATASIZE-1:0] ref_mem [0:2047]; // 加大容量以應付 Hybrid 測試
    integer push_cnt = 0;
    integer pop_cnt  = 0;
    
    // Golden Flags
    wire golden_full  = (push_cnt - pop_cnt) >= DEPTH;
    wire golden_empty = (push_cnt - pop_cnt) == 0;
    
    reg [DATASIZE-1:0] d;
    reg [DATASIZE-1:0] expected_data;
    integer i;

    // ==========================================
    // Tasks (1 Cycle Execution)
    // ==========================================
    task push_data;
        begin
            @(negedge wclk); 
            if (wfull) begin
                // 如果硬體滿了，我們就拉低 wpush 休息一拍，避免硬塞
                wpush = 1'b0;
                // $display("[WARN] %0t: wfull=1, waiting...", $time); 
            end else begin
                if (wrst_n && golden_full && !wfull) 
                    $display("[ERROR] %0t: Golden Full is active, but DUT wfull is not asserted!", $time);
                d = $urandom_range(255);
                wpush = 1'b1;
                wdata = d;
                ref_mem[push_cnt] = d;
                push_cnt = push_cnt + 1;
            end
        end
    endtask

    task pop_data;
        begin
            @(negedge rclk);
            if (rempty) begin
                // 如果硬體空了，我們就拉低 rpop 休息一拍
                rpop = 1'b0;
                // $display("[WARN] %0t: rempty=1, waiting...", $time);
            end else begin
                if (rrst_n && golden_empty && !rempty) 
                    $display("[ERROR] %0t: Golden Empty is active, but DUT rempty is not asserted!", $time);
                expected_data = ref_mem[pop_cnt];
                
                if (rdata !== expected_data) begin
                    $display("[ERROR] %0t: Read data mismatch! Expected=%h, Actual=%h", $time, expected_data, rdata);
                    $finish;
                end else begin
                    $display("[PASS]  %0t: Successfully read data = %h (pop_cnt=%0d)", $time, rdata, pop_cnt);
                end
                
                rpop = 1'b1;
                pop_cnt = pop_cnt + 1;
            end
        end
    endtask

    // ==========================================
    // Main Test Scenario
    // ==========================================
    initial begin
        // --- [Phase 1] Initialization and Reset ---
        $display("\n--- [Phase 1] Initialization and Reset ---");
        wpush = 0; wdata = 0; rpop = 0;
        wrst_n = 1; rrst_n = 1;
        force wclk = 0; force rclk = 0;
        #50;
        wrst_n = 0; rrst_n = 0;
        #50;
        wrst_n = 1; rrst_n = 1;
        release wclk; release rclk;
        repeat(5) @(negedge wclk);

        // --- [Phase 2] Burst Write to Full ---
        $display("\n--- [Phase 2] Burst Write to Full ---");
        for (i = 0; i < DEPTH; i = i + 1) begin
            push_data();
        end
        @(negedge wclk); wpush = 0; // 手動結束 Burst
        
        if (wfull !== 1'b1) begin
            $display("[ERROR] wfull assertion failed!");
            $finish;
        end

        // --- [Phase 3] Burst Read to Empty ---
        $display("\n--- [Phase 3] Burst Read to Empty ---");
        for (i = 0; i < DEPTH; i = i + 1) begin
            pop_data();
        end
        @(negedge rclk); rpop = 0; // 手動結束 Burst
        
        if (rempty !== 1'b1) begin 
            $display("[ERROR] rempty assertion failed!"); 
            $finish;
        end

        // --- [Phase 4] Hybrid Concurrent Read/Write ---
        $display("\n--- [Phase 4] Hybrid Concurrent Read/Write ---");
        // 使用 fork-join 讓讀寫在不同的 Clock 獨立且同時運作
        fork
            // Write Thread
            begin
                for (integer w = 0; w < 500; w = w + 1) begin
                    if ($urandom_range(100) > 30) // 70% 機率寫入
                        push_data();
                    else begin
                        @(negedge wclk); wpush = 0; // 30% 機率休息
                    end
                end
                @(negedge wclk); wpush = 0;
                $display("[INFO] Phase 4: Write Thread Finished.");
            end

            // Read Thread
            begin
                for (integer r = 0; r < 500; r = r + 1) begin
                    if ($urandom_range(100) > 40) // 60% 機率讀取
                        pop_data();
                    else begin
                        @(negedge rclk); rpop = 0; // 40% 機率休息
                    end
                end
                @(negedge rclk); rpop = 0;
                $display("[INFO] Phase 4: Read Thread Finished.");
            end
        join

        // --- [Phase 5] Flush remaining data ---
        $display("\n--- [Phase 5] Flushing remaining data ---");
        while (pop_cnt < push_cnt) begin
            pop_data();
        end
        @(negedge rclk); rpop = 0;

        // 結束驗證
        $display("\n=============================================");
        $display("   ALL PATTERN TESTS PASSED SUCCESSFULLY!    ");
        $display("=============================================\n");
        $finish;
    end
endmodule