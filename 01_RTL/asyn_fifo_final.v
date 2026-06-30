module asyn_fifo #(
    parameter DATASIZE = 8,
    parameter ADDRSIZE = 3 
)(
    
    input                  wclk,
    input                  wrst_n,
    input                  wpush,
    input [DATASIZE-1:0]   wdata,
    output                 wfull,

    
    input                  rclk,
    input                  rrst_n,
    input                  rpop,
    output [DATASIZE-1:0]  rdata,
    output                 rempty
);

    
    wire [ADDRSIZE-1:0] waddr, raddr;
    wire [ADDRSIZE:0]   wptr, rptr;
    wire [ADDRSIZE:0]   wptr_rclk, rptr_wclk;

    
    fifo_mem #(
        .DATASIZE(DATASIZE),
        .ADDRSIZE(ADDRSIZE)
    ) u_fifo_mem (
        .wclk (wclk),
        .wen  (wpush),
        .wfull(wfull),
        .waddr(waddr),
        .wdata(wdata),
        .raddr(raddr),
        .rdata(rdata)
    );

    
    write_controll #(
        .ADDRSIZE(ADDRSIZE)
    ) u_write_controll (
        .wclk     (wclk),
        .wrst_n   (wrst_n),
        .wpush    (wpush),
        .rptr_wclk(rptr_wclk), 
        .wfull    (wfull),
        .waddr    (waddr),
        .wptr     (wptr)       
    );

    
    read_controll #(
        .ADDRSIZE(ADDRSIZE)
    ) u_read_controll (
        .rclk     (rclk),
        .rrst_n   (rrst_n),
        .rpop     (rpop),
        .wptr_rclk(wptr_rclk), 
        .rempty   (rempty),
        .raddr    (raddr),
        .rptr     (rptr)       
    );

    
    reg [ADDRSIZE:0] wptr_sync_pipe [1:2];
    always @(posedge rclk or negedge rrst_n) begin
        if (!rrst_n) begin
            wptr_sync_pipe[1] <= 0;
            wptr_sync_pipe[2] <= 0;
        end else begin
            wptr_sync_pipe[1] <= wptr;
            wptr_sync_pipe[2] <= wptr_sync_pipe[1];
        end
    end
    assign wptr_rclk = wptr_sync_pipe[2];

    
    reg [ADDRSIZE:0] rptr_sync_pipe [1:2];
    always @(posedge wclk or negedge wrst_n) begin
        if (!wrst_n) begin
            rptr_sync_pipe[1] <= 0;
            rptr_sync_pipe[2] <= 0;
        end else begin
            rptr_sync_pipe[1] <= rptr;
            rptr_sync_pipe[2] <= rptr_sync_pipe[1];
        end
    end
    assign rptr_wclk = rptr_sync_pipe[2];

endmodule
module write_controll #(parameter ADDRSIZE = 3)
(
    input  [ADDRSIZE:0]     rptr_wclk, // 這是格雷碼
    input                   wclk, wpush, wrst_n,
    output reg              wfull,
    output [ADDRSIZE-1:0]   waddr,
    output reg [ADDRSIZE:0] wptr       // 這是格雷碼輸出
);
    reg [ADDRSIZE:0] wbin;
    reg [ADDRSIZE:0] wbin_nxt;
    reg [ADDRSIZE:0] wgray_nxt;
    wire wfull_nxt;
    assign waddr = wbin[ADDRSIZE-1:0];

   
    always @(*) begin
        wbin_nxt = wbin; 
        if (wpush && !wfull) begin
            wbin_nxt = wbin + 1'b1;
        end
    end

    
    always @(*) begin
        wgray_nxt = (wbin_nxt >> 1) ^ wbin_nxt;
    end

    
    
    assign wfull_nxt = (wgray_nxt == {~rptr_wclk[ADDRSIZE:ADDRSIZE-1], rptr_wclk[ADDRSIZE-2:0]});

    
    always @(posedge wclk or negedge wrst_n) begin
        if (!wrst_n) begin
            wbin   <= 0;
            wptr   <= 0;
            wfull  <= 0;
        end else begin
            wbin   <= wbin_nxt;
            wptr   <= wgray_nxt;
            wfull  <= wfull_nxt;
        end
    end

endmodule
module read_controll #(parameter ADDRSIZE = 3)
(
    input  [ADDRSIZE:0]     wptr_rclk, 
    input                   rclk, rpop, rrst_n,
    output reg              rempty,
    output [ADDRSIZE-1:0]   raddr,
    output reg [ADDRSIZE:0] rptr       
);
    reg [ADDRSIZE:0] rbin;
    reg [ADDRSIZE:0] rbin_nxt;
    reg [ADDRSIZE:0] rgray_nxt;
    wire rempty_nxt;
    assign raddr = rbin[ADDRSIZE-1:0];

   
    always @(*) begin
        rbin_nxt = rbin; 
        if (rpop && !rempty) begin
            rbin_nxt = rbin+1;
        end
        rgray_nxt = (rbin_nxt>>1)^rbin_nxt;
    end
    assign rempty_nxt = (rgray_nxt == wptr_rclk);

    
    always @(posedge rclk or negedge rrst_n) begin
        if (!rrst_n) begin
            rptr <= 0;
            rempty <= 1;
            rbin <= 0;
        end else begin
            rptr <= rgray_nxt;
            rbin <= rbin_nxt;
            rempty <= rempty_nxt;
        end
    end

endmodule
module fifo_mem #( parameter  DATASIZE = 8,parameter ADDRSIZE = 3)
(
    input [ADDRSIZE-1:0] waddr,raddr,
    input [DATASIZE-1:0] wdata,
    input wfull,wclk,wen,
    output [DATASIZE-1:0] rdata
);
    localparam  DEPTH = 1<<ADDRSIZE;
    reg [DATASIZE-1:0] mem [0:DEPTH-1];
    assign rdata = mem[raddr];
    always@(posedge wclk)begin
        if(wen && !wfull) mem[waddr] <= wdata;
    end 
endmodule