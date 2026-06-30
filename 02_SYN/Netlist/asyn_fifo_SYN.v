/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : T-2022.03
// Date      : Sun Apr  5 16:01:01 2026
/////////////////////////////////////////////////////////////


module asyn_fifo ( wclk, wrst_n, wpush, wdata, wfull, rclk, rrst_n, rpop, 
        rdata, rempty );
  input [7:0] wdata;
  output [7:0] rdata;
  input wclk, wrst_n, wpush, rclk, rrst_n, rpop;
  output wfull, rempty;
  wire   u_write_controll_wbin_nxt_0_, u_read_controll_rbin_nxt_1_, eq_x_7_n25,
         eq_x_4_n25, n101, n102, n103, n104, n105, n106, n107, n108, n109,
         n110, n111, n112, n113, n114, n115, n116, n117, n118, n119, n120,
         n121, n122, n123, n124, n125, n126, n127, n128, n129, n130, n131,
         n132, n133, n134, n135, n136, n137, n138, n139, n140, n141, n142,
         n143, n144, n145, n146, n147, n148, n149, n150, n151, n152, n153,
         n154, n155, n156, n157, n158, n159, n160, n161, n162, n163, n164,
         n165, n166, n167, n168, n169, n170, n171, n172, n173, n174, n175,
         n176, n177, n178, n179, n180, n181, n182, n183, n184, n185, n186,
         n187, n188, n189, n190, n191, n192, n193, n194, n195, n196, n197,
         n198, n199, n200, n201, n202, n203, n204, n205, n206, n207, n208,
         n209, n210, n211, n212, n213, n214, n215, n216, n217, n218, n219,
         n220, n221, n222, n223, n224, n225, n226, n227, n228, n229, n230,
         n231, n232, n233, n234, n235, n236, n237, n238, n239, n240, n241,
         n242, n243, n244, n245, n246, n247, n248, n249, n250, n251, n252,
         n253, n254, n255, n256, n257, n258, n259, n260, n261, n262, n263,
         n264, n265, n266, n267, n268, n269, n270, n271, n272, n273, n274,
         n275, n276;
  wire   [2:0] waddr;
  wire   [2:0] raddr;
  wire   [3:0] wptr;
  wire   [3:0] rptr;
  wire   [7:0] wptr_sync_pipe;
  wire   [7:0] rptr_sync_pipe;
  wire   [63:0] u_fifo_mem_mem;

  QDFFRBS u_read_controll_rptr_reg_1_ ( .D(n272), .CK(rclk), .RB(n168), .Q(
        rptr[1]) );
  QDFFRBS rptr_sync_pipe_reg_1__1_ ( .D(rptr[1]), .CK(wclk), .RB(n166), .Q(
        rptr_sync_pipe[5]) );
  QDFFRBS rptr_sync_pipe_reg_2__1_ ( .D(rptr_sync_pipe[5]), .CK(wclk), .RB(
        n166), .Q(rptr_sync_pipe[1]) );
  QDFFRBS u_read_controll_rbin_reg_0_ ( .D(n266), .CK(rclk), .RB(n168), .Q(
        raddr[0]) );
  QDFFRBS u_read_controll_rbin_reg_1_ ( .D(u_read_controll_rbin_nxt_1_), .CK(
        rclk), .RB(n168), .Q(raddr[1]) );
  QDFFRBS u_read_controll_rptr_reg_3_ ( .D(n265), .CK(rclk), .RB(n168), .Q(
        rptr[3]) );
  QDFFRBS rptr_sync_pipe_reg_1__3_ ( .D(rptr[3]), .CK(wclk), .RB(n166), .Q(
        rptr_sync_pipe[7]) );
  QDFFRBS rptr_sync_pipe_reg_2__3_ ( .D(rptr_sync_pipe[7]), .CK(wclk), .RB(
        n166), .Q(rptr_sync_pipe[3]) );
  QDFFRBS u_read_controll_rptr_reg_2_ ( .D(n273), .CK(rclk), .RB(n168), .Q(
        rptr[2]) );
  QDFFRBS rptr_sync_pipe_reg_1__2_ ( .D(rptr[2]), .CK(wclk), .RB(n166), .Q(
        rptr_sync_pipe[6]) );
  QDFFRBS rptr_sync_pipe_reg_2__2_ ( .D(rptr_sync_pipe[6]), .CK(wclk), .RB(
        n166), .Q(rptr_sync_pipe[2]) );
  QDFFRBS u_read_controll_rptr_reg_0_ ( .D(n271), .CK(rclk), .RB(n168), .Q(
        rptr[0]) );
  QDFFRBS rptr_sync_pipe_reg_1__0_ ( .D(rptr[0]), .CK(wclk), .RB(n166), .Q(
        rptr_sync_pipe[4]) );
  QDFFRBS rptr_sync_pipe_reg_2__0_ ( .D(rptr_sync_pipe[4]), .CK(wclk), .RB(
        n166), .Q(rptr_sync_pipe[0]) );
  QDFFRBS u_write_controll_wbin_reg_0_ ( .D(u_write_controll_wbin_nxt_0_), 
        .CK(wclk), .RB(n166), .Q(waddr[0]) );
  QDFFRBS u_write_controll_wbin_reg_1_ ( .D(n267), .CK(wclk), .RB(n166), .Q(
        waddr[1]) );
  QDFFRBS u_write_controll_wptr_reg_0_ ( .D(n274), .CK(wclk), .RB(n166), .Q(
        wptr[0]) );
  QDFFRBS wptr_sync_pipe_reg_1__0_ ( .D(wptr[0]), .CK(rclk), .RB(n168), .Q(
        wptr_sync_pipe[4]) );
  QDFFRBS wptr_sync_pipe_reg_2__0_ ( .D(wptr_sync_pipe[4]), .CK(rclk), .RB(
        n168), .Q(wptr_sync_pipe[0]) );
  QDFFRBS u_write_controll_wbin_reg_2_ ( .D(n269), .CK(wclk), .RB(n166), .Q(
        waddr[2]) );
  QDFFRBS u_write_controll_wptr_reg_3_ ( .D(n268), .CK(wclk), .RB(n166), .Q(
        wptr[3]) );
  QDFFRBS wptr_sync_pipe_reg_1__3_ ( .D(wptr[3]), .CK(rclk), .RB(n168), .Q(
        wptr_sync_pipe[7]) );
  QDFFRBS wptr_sync_pipe_reg_2__3_ ( .D(wptr_sync_pipe[7]), .CK(rclk), .RB(
        n168), .Q(wptr_sync_pipe[3]) );
  QDFFRBS u_write_controll_wptr_reg_1_ ( .D(n275), .CK(wclk), .RB(n166), .Q(
        wptr[1]) );
  QDFFRBS wptr_sync_pipe_reg_1__1_ ( .D(wptr[1]), .CK(rclk), .RB(n168), .Q(
        wptr_sync_pipe[5]) );
  QDFFRBS wptr_sync_pipe_reg_2__1_ ( .D(wptr_sync_pipe[5]), .CK(rclk), .RB(
        n168), .Q(wptr_sync_pipe[1]) );
  QDFFRBS u_write_controll_wptr_reg_2_ ( .D(n276), .CK(wclk), .RB(n166), .Q(
        wptr[2]) );
  QDFFRBS wptr_sync_pipe_reg_1__2_ ( .D(wptr[2]), .CK(rclk), .RB(n168), .Q(
        wptr_sync_pipe[6]) );
  QDFFRBS wptr_sync_pipe_reg_2__2_ ( .D(wptr_sync_pipe[6]), .CK(rclk), .RB(
        n168), .Q(wptr_sync_pipe[2]) );
  DFFSBN u_read_controll_rempty_reg ( .D(eq_x_7_n25), .CK(rclk), .SB(n168), 
        .Q(rempty) );
  QDFFS u_fifo_mem_mem_reg_7__0_ ( .D(n164), .CK(wclk), .Q(u_fifo_mem_mem[0])
         );
  QDFFS u_fifo_mem_mem_reg_7__7_ ( .D(n163), .CK(wclk), .Q(u_fifo_mem_mem[7])
         );
  QDFFS u_fifo_mem_mem_reg_7__6_ ( .D(n162), .CK(wclk), .Q(u_fifo_mem_mem[6])
         );
  QDFFS u_fifo_mem_mem_reg_7__5_ ( .D(n161), .CK(wclk), .Q(u_fifo_mem_mem[5])
         );
  QDFFS u_fifo_mem_mem_reg_7__4_ ( .D(n160), .CK(wclk), .Q(u_fifo_mem_mem[4])
         );
  QDFFS u_fifo_mem_mem_reg_7__3_ ( .D(n159), .CK(wclk), .Q(u_fifo_mem_mem[3])
         );
  QDFFS u_fifo_mem_mem_reg_7__2_ ( .D(n158), .CK(wclk), .Q(u_fifo_mem_mem[2])
         );
  QDFFS u_fifo_mem_mem_reg_7__1_ ( .D(n157), .CK(wclk), .Q(u_fifo_mem_mem[1])
         );
  QDFFS u_fifo_mem_mem_reg_5__0_ ( .D(n148), .CK(wclk), .Q(u_fifo_mem_mem[16])
         );
  QDFFS u_fifo_mem_mem_reg_5__7_ ( .D(n147), .CK(wclk), .Q(u_fifo_mem_mem[23])
         );
  QDFFS u_fifo_mem_mem_reg_5__6_ ( .D(n146), .CK(wclk), .Q(u_fifo_mem_mem[22])
         );
  QDFFS u_fifo_mem_mem_reg_5__5_ ( .D(n145), .CK(wclk), .Q(u_fifo_mem_mem[21])
         );
  QDFFS u_fifo_mem_mem_reg_5__4_ ( .D(n144), .CK(wclk), .Q(u_fifo_mem_mem[20])
         );
  QDFFS u_fifo_mem_mem_reg_5__3_ ( .D(n143), .CK(wclk), .Q(u_fifo_mem_mem[19])
         );
  QDFFS u_fifo_mem_mem_reg_5__2_ ( .D(n142), .CK(wclk), .Q(u_fifo_mem_mem[18])
         );
  QDFFS u_fifo_mem_mem_reg_5__1_ ( .D(n141), .CK(wclk), .Q(u_fifo_mem_mem[17])
         );
  QDFFS u_fifo_mem_mem_reg_3__0_ ( .D(n132), .CK(wclk), .Q(u_fifo_mem_mem[32])
         );
  QDFFS u_fifo_mem_mem_reg_3__7_ ( .D(n131), .CK(wclk), .Q(u_fifo_mem_mem[39])
         );
  QDFFS u_fifo_mem_mem_reg_3__6_ ( .D(n130), .CK(wclk), .Q(u_fifo_mem_mem[38])
         );
  QDFFS u_fifo_mem_mem_reg_3__5_ ( .D(n129), .CK(wclk), .Q(u_fifo_mem_mem[37])
         );
  QDFFS u_fifo_mem_mem_reg_3__4_ ( .D(n128), .CK(wclk), .Q(u_fifo_mem_mem[36])
         );
  QDFFS u_fifo_mem_mem_reg_3__3_ ( .D(n127), .CK(wclk), .Q(u_fifo_mem_mem[35])
         );
  QDFFS u_fifo_mem_mem_reg_3__2_ ( .D(n126), .CK(wclk), .Q(u_fifo_mem_mem[34])
         );
  QDFFS u_fifo_mem_mem_reg_3__1_ ( .D(n125), .CK(wclk), .Q(u_fifo_mem_mem[33])
         );
  QDFFS u_fifo_mem_mem_reg_1__0_ ( .D(n116), .CK(wclk), .Q(u_fifo_mem_mem[48])
         );
  QDFFS u_fifo_mem_mem_reg_1__7_ ( .D(n115), .CK(wclk), .Q(u_fifo_mem_mem[55])
         );
  QDFFS u_fifo_mem_mem_reg_1__6_ ( .D(n114), .CK(wclk), .Q(u_fifo_mem_mem[54])
         );
  QDFFS u_fifo_mem_mem_reg_1__5_ ( .D(n113), .CK(wclk), .Q(u_fifo_mem_mem[53])
         );
  QDFFS u_fifo_mem_mem_reg_1__4_ ( .D(n112), .CK(wclk), .Q(u_fifo_mem_mem[52])
         );
  QDFFS u_fifo_mem_mem_reg_1__3_ ( .D(n111), .CK(wclk), .Q(u_fifo_mem_mem[51])
         );
  QDFFS u_fifo_mem_mem_reg_1__2_ ( .D(n110), .CK(wclk), .Q(u_fifo_mem_mem[50])
         );
  QDFFS u_fifo_mem_mem_reg_1__1_ ( .D(n109), .CK(wclk), .Q(u_fifo_mem_mem[49])
         );
  QDFFS u_fifo_mem_mem_reg_6__0_ ( .D(n156), .CK(wclk), .Q(u_fifo_mem_mem[8])
         );
  QDFFS u_fifo_mem_mem_reg_6__7_ ( .D(n155), .CK(wclk), .Q(u_fifo_mem_mem[15])
         );
  QDFFS u_fifo_mem_mem_reg_6__6_ ( .D(n154), .CK(wclk), .Q(u_fifo_mem_mem[14])
         );
  QDFFS u_fifo_mem_mem_reg_6__5_ ( .D(n153), .CK(wclk), .Q(u_fifo_mem_mem[13])
         );
  QDFFS u_fifo_mem_mem_reg_6__4_ ( .D(n152), .CK(wclk), .Q(u_fifo_mem_mem[12])
         );
  QDFFS u_fifo_mem_mem_reg_6__3_ ( .D(n151), .CK(wclk), .Q(u_fifo_mem_mem[11])
         );
  QDFFS u_fifo_mem_mem_reg_6__2_ ( .D(n150), .CK(wclk), .Q(u_fifo_mem_mem[10])
         );
  QDFFS u_fifo_mem_mem_reg_6__1_ ( .D(n149), .CK(wclk), .Q(u_fifo_mem_mem[9])
         );
  QDFFS u_fifo_mem_mem_reg_4__0_ ( .D(n140), .CK(wclk), .Q(u_fifo_mem_mem[24])
         );
  QDFFS u_fifo_mem_mem_reg_4__7_ ( .D(n139), .CK(wclk), .Q(u_fifo_mem_mem[31])
         );
  QDFFS u_fifo_mem_mem_reg_4__6_ ( .D(n138), .CK(wclk), .Q(u_fifo_mem_mem[30])
         );
  QDFFS u_fifo_mem_mem_reg_4__5_ ( .D(n137), .CK(wclk), .Q(u_fifo_mem_mem[29])
         );
  QDFFS u_fifo_mem_mem_reg_4__4_ ( .D(n136), .CK(wclk), .Q(u_fifo_mem_mem[28])
         );
  QDFFS u_fifo_mem_mem_reg_4__3_ ( .D(n135), .CK(wclk), .Q(u_fifo_mem_mem[27])
         );
  QDFFS u_fifo_mem_mem_reg_4__2_ ( .D(n134), .CK(wclk), .Q(u_fifo_mem_mem[26])
         );
  QDFFS u_fifo_mem_mem_reg_4__1_ ( .D(n133), .CK(wclk), .Q(u_fifo_mem_mem[25])
         );
  QDFFS u_fifo_mem_mem_reg_2__0_ ( .D(n124), .CK(wclk), .Q(u_fifo_mem_mem[40])
         );
  QDFFS u_fifo_mem_mem_reg_2__7_ ( .D(n123), .CK(wclk), .Q(u_fifo_mem_mem[47])
         );
  QDFFS u_fifo_mem_mem_reg_2__6_ ( .D(n122), .CK(wclk), .Q(u_fifo_mem_mem[46])
         );
  QDFFS u_fifo_mem_mem_reg_2__5_ ( .D(n121), .CK(wclk), .Q(u_fifo_mem_mem[45])
         );
  QDFFS u_fifo_mem_mem_reg_2__4_ ( .D(n120), .CK(wclk), .Q(u_fifo_mem_mem[44])
         );
  QDFFS u_fifo_mem_mem_reg_2__3_ ( .D(n119), .CK(wclk), .Q(u_fifo_mem_mem[43])
         );
  QDFFS u_fifo_mem_mem_reg_2__2_ ( .D(n118), .CK(wclk), .Q(u_fifo_mem_mem[42])
         );
  QDFFS u_fifo_mem_mem_reg_2__1_ ( .D(n117), .CK(wclk), .Q(u_fifo_mem_mem[41])
         );
  QDFFS u_fifo_mem_mem_reg_0__0_ ( .D(n108), .CK(wclk), .Q(u_fifo_mem_mem[56])
         );
  QDFFS u_fifo_mem_mem_reg_0__7_ ( .D(n107), .CK(wclk), .Q(u_fifo_mem_mem[63])
         );
  QDFFS u_fifo_mem_mem_reg_0__6_ ( .D(n106), .CK(wclk), .Q(u_fifo_mem_mem[62])
         );
  QDFFS u_fifo_mem_mem_reg_0__5_ ( .D(n105), .CK(wclk), .Q(u_fifo_mem_mem[61])
         );
  QDFFS u_fifo_mem_mem_reg_0__4_ ( .D(n104), .CK(wclk), .Q(u_fifo_mem_mem[60])
         );
  QDFFS u_fifo_mem_mem_reg_0__3_ ( .D(n103), .CK(wclk), .Q(u_fifo_mem_mem[59])
         );
  QDFFS u_fifo_mem_mem_reg_0__2_ ( .D(n102), .CK(wclk), .Q(u_fifo_mem_mem[58])
         );
  QDFFS u_fifo_mem_mem_reg_0__1_ ( .D(n101), .CK(wclk), .Q(u_fifo_mem_mem[57])
         );
  QDFFRBS u_read_controll_rbin_reg_2_ ( .D(n270), .CK(rclk), .RB(n168), .Q(
        raddr[2]) );
  QDFFRBS u_write_controll_wfull_reg ( .D(eq_x_4_n25), .CK(wclk), .RB(n166), 
        .Q(wfull) );
  ND2S U191 ( .I1(waddr[0]), .I2(n178), .O(n176) );
  ND3S U192 ( .I1(waddr[1]), .I2(n249), .I3(n254), .O(n181) );
  ND3S U193 ( .I1(waddr[2]), .I2(n249), .I3(n251), .O(n179) );
  ND2S U194 ( .I1(n255), .I2(n254), .O(n264) );
  ND3S U195 ( .I1(n252), .I2(waddr[2]), .I3(n251), .O(n253) );
  ND2S U196 ( .I1(n255), .I2(waddr[2]), .O(n248) );
  NR2P U197 ( .I1(raddr[0]), .I2(raddr[1]), .O(n230) );
  INV1S U198 ( .I(wrst_n), .O(n165) );
  INV1S U199 ( .I(n165), .O(n166) );
  INV1S U200 ( .I(rrst_n), .O(n167) );
  INV1S U201 ( .I(n167), .O(n168) );
  NR2P U202 ( .I1(raddr[0]), .I2(n175), .O(n231) );
  ND3S U203 ( .I1(n249), .I2(n251), .I3(n254), .O(n182) );
  ND3S U204 ( .I1(n252), .I2(n251), .I3(n254), .O(n180) );
  OR2B1S U205 ( .I1(rempty), .B1(rpop), .O(n172) );
  ND2S U206 ( .I1(raddr[0]), .I2(raddr[1]), .O(n183) );
  NR2 U207 ( .I1(n172), .I2(n183), .O(n169) );
  ND2S U208 ( .I1(n169), .I2(raddr[2]), .O(n173) );
  OA12S U209 ( .B1(n169), .B2(raddr[2]), .A1(n173), .O(n270) );
  INV1S U210 ( .I(n172), .O(n171) );
  AN2 U211 ( .I1(raddr[0]), .I2(n175), .O(n228) );
  ND2S U212 ( .I1(n171), .I2(raddr[0]), .O(n170) );
  AOI22S U213 ( .A1(n171), .A2(n228), .B1(raddr[1]), .B2(n170), .O(n241) );
  MOAI1S U214 ( .A1(n270), .A2(n241), .B1(n270), .B2(n241), .O(n272) );
  MOAI1S U215 ( .A1(raddr[0]), .A2(n172), .B1(raddr[0]), .B2(n172), .O(n266)
         );
  MOAI1S U216 ( .A1(rptr[3]), .A2(n173), .B1(rptr[3]), .B2(n173), .O(n265) );
  INV1S U217 ( .I(n265), .O(n236) );
  INV1S U218 ( .I(rptr[3]), .O(n174) );
  MOAI1S U219 ( .A1(n270), .A2(n236), .B1(n270), .B2(n174), .O(n273) );
  INV1S U220 ( .I(raddr[1]), .O(n175) );
  MOAI1S U221 ( .A1(n266), .A2(n241), .B1(n266), .B2(n175), .O(n271) );
  INV1S U222 ( .I(waddr[1]), .O(n251) );
  AN2B1S U223 ( .I1(wpush), .B1(wfull), .O(n178) );
  INV1S U224 ( .I(n176), .O(n252) );
  MOAI1S U225 ( .A1(n251), .A2(n252), .B1(n251), .B2(n252), .O(n267) );
  OAI12HS U226 ( .B1(waddr[0]), .B2(n178), .A1(n176), .O(n247) );
  MOAI1S U227 ( .A1(n247), .A2(waddr[1]), .B1(n247), .B2(n267), .O(n274) );
  INV1S U228 ( .I(waddr[2]), .O(n254) );
  NR2 U229 ( .I1(n251), .I2(n176), .O(n255) );
  MOAI1S U230 ( .A1(n254), .A2(n255), .B1(n254), .B2(n255), .O(n269) );
  MOAI1S U231 ( .A1(wptr[3]), .A2(n248), .B1(wptr[3]), .B2(n248), .O(n268) );
  INV1S U232 ( .I(n269), .O(n177) );
  MOAI1S U233 ( .A1(n267), .A2(n177), .B1(n267), .B2(n254), .O(n275) );
  INV1S U234 ( .I(n268), .O(n242) );
  OAI22S U235 ( .A1(n177), .A2(wptr[3]), .B1(n269), .B2(n242), .O(n276) );
  AN2B1S U236 ( .I1(n178), .B1(waddr[0]), .O(n249) );
  INV1S U237 ( .I(wdata[0]), .O(n256) );
  MOAI1S U238 ( .A1(n179), .A2(n256), .B1(n179), .B2(u_fifo_mem_mem[24]), .O(
        n140) );
  INV1S U239 ( .I(wdata[1]), .O(n263) );
  MOAI1S U240 ( .A1(n179), .A2(n263), .B1(n179), .B2(u_fifo_mem_mem[25]), .O(
        n133) );
  INV1S U241 ( .I(wdata[6]), .O(n258) );
  MOAI1S U242 ( .A1(n179), .A2(n258), .B1(n179), .B2(u_fifo_mem_mem[30]), .O(
        n138) );
  INV1S U243 ( .I(wdata[5]), .O(n259) );
  MOAI1S U244 ( .A1(n179), .A2(n259), .B1(n179), .B2(u_fifo_mem_mem[29]), .O(
        n137) );
  INV1S U245 ( .I(wdata[4]), .O(n260) );
  MOAI1S U246 ( .A1(n179), .A2(n260), .B1(n179), .B2(u_fifo_mem_mem[28]), .O(
        n136) );
  INV1S U247 ( .I(wdata[3]), .O(n261) );
  MOAI1S U248 ( .A1(n179), .A2(n261), .B1(n179), .B2(u_fifo_mem_mem[27]), .O(
        n135) );
  INV1S U249 ( .I(wdata[7]), .O(n257) );
  MOAI1S U250 ( .A1(n179), .A2(n257), .B1(n179), .B2(u_fifo_mem_mem[31]), .O(
        n139) );
  INV1S U251 ( .I(wdata[2]), .O(n262) );
  MOAI1S U252 ( .A1(n179), .A2(n262), .B1(n179), .B2(u_fifo_mem_mem[26]), .O(
        n134) );
  MOAI1S U253 ( .A1(n180), .A2(n261), .B1(n180), .B2(u_fifo_mem_mem[51]), .O(
        n111) );
  MOAI1S U254 ( .A1(n180), .A2(n262), .B1(n180), .B2(u_fifo_mem_mem[50]), .O(
        n110) );
  MOAI1S U255 ( .A1(n180), .A2(n259), .B1(n180), .B2(u_fifo_mem_mem[53]), .O(
        n113) );
  MOAI1S U256 ( .A1(n180), .A2(n260), .B1(n180), .B2(u_fifo_mem_mem[52]), .O(
        n112) );
  MOAI1S U257 ( .A1(n180), .A2(n263), .B1(n180), .B2(u_fifo_mem_mem[49]), .O(
        n109) );
  MOAI1S U258 ( .A1(n181), .A2(n256), .B1(n181), .B2(u_fifo_mem_mem[40]), .O(
        n124) );
  MOAI1S U259 ( .A1(n180), .A2(n256), .B1(n180), .B2(u_fifo_mem_mem[48]), .O(
        n116) );
  MOAI1S U260 ( .A1(n181), .A2(n258), .B1(n181), .B2(u_fifo_mem_mem[46]), .O(
        n122) );
  MOAI1S U261 ( .A1(n181), .A2(n259), .B1(n181), .B2(u_fifo_mem_mem[45]), .O(
        n121) );
  MOAI1S U262 ( .A1(n180), .A2(n258), .B1(n180), .B2(u_fifo_mem_mem[54]), .O(
        n114) );
  MOAI1S U263 ( .A1(n180), .A2(n257), .B1(n180), .B2(u_fifo_mem_mem[55]), .O(
        n115) );
  MOAI1S U264 ( .A1(n181), .A2(n261), .B1(n181), .B2(u_fifo_mem_mem[43]), .O(
        n119) );
  MOAI1S U265 ( .A1(n181), .A2(n260), .B1(n181), .B2(u_fifo_mem_mem[44]), .O(
        n120) );
  MOAI1S U266 ( .A1(n181), .A2(n263), .B1(n181), .B2(u_fifo_mem_mem[41]), .O(
        n117) );
  MOAI1S U267 ( .A1(n181), .A2(n257), .B1(n181), .B2(u_fifo_mem_mem[47]), .O(
        n123) );
  MOAI1S U268 ( .A1(n181), .A2(n262), .B1(n181), .B2(u_fifo_mem_mem[42]), .O(
        n118) );
  MOAI1S U269 ( .A1(n182), .A2(n260), .B1(n182), .B2(u_fifo_mem_mem[60]), .O(
        n104) );
  MOAI1S U270 ( .A1(n182), .A2(n257), .B1(n182), .B2(u_fifo_mem_mem[63]), .O(
        n107) );
  MOAI1S U271 ( .A1(n182), .A2(n256), .B1(n182), .B2(u_fifo_mem_mem[56]), .O(
        n108) );
  MOAI1S U272 ( .A1(n182), .A2(n262), .B1(n182), .B2(u_fifo_mem_mem[58]), .O(
        n102) );
  MOAI1S U273 ( .A1(n182), .A2(n261), .B1(n182), .B2(u_fifo_mem_mem[59]), .O(
        n103) );
  MOAI1S U274 ( .A1(n182), .A2(n263), .B1(n182), .B2(u_fifo_mem_mem[57]), .O(
        n101) );
  MOAI1S U275 ( .A1(n182), .A2(n258), .B1(n182), .B2(u_fifo_mem_mem[62]), .O(
        n106) );
  MOAI1S U276 ( .A1(n182), .A2(n259), .B1(n182), .B2(u_fifo_mem_mem[61]), .O(
        n105) );
  INV1S U277 ( .I(n183), .O(n229) );
  AOI22S U278 ( .A1(n229), .A2(u_fifo_mem_mem[39]), .B1(n228), .B2(
        u_fifo_mem_mem[55]), .O(n185) );
  AOI22S U279 ( .A1(n231), .A2(u_fifo_mem_mem[47]), .B1(n230), .B2(
        u_fifo_mem_mem[63]), .O(n184) );
  ND2S U280 ( .I1(n185), .I2(n184), .O(n189) );
  AOI22S U281 ( .A1(n229), .A2(u_fifo_mem_mem[7]), .B1(n228), .B2(
        u_fifo_mem_mem[23]), .O(n187) );
  AOI22S U282 ( .A1(u_fifo_mem_mem[15]), .A2(n231), .B1(u_fifo_mem_mem[31]), 
        .B2(n230), .O(n186) );
  ND2S U283 ( .I1(n187), .I2(n186), .O(n188) );
  MUX2S U284 ( .A(n189), .B(n188), .S(raddr[2]), .O(rdata[7]) );
  AOI22S U285 ( .A1(n229), .A2(u_fifo_mem_mem[38]), .B1(n228), .B2(
        u_fifo_mem_mem[54]), .O(n191) );
  AOI22S U286 ( .A1(n231), .A2(u_fifo_mem_mem[46]), .B1(n230), .B2(
        u_fifo_mem_mem[62]), .O(n190) );
  ND2S U287 ( .I1(n191), .I2(n190), .O(n195) );
  AOI22S U288 ( .A1(n229), .A2(u_fifo_mem_mem[6]), .B1(n228), .B2(
        u_fifo_mem_mem[22]), .O(n193) );
  AOI22S U289 ( .A1(n231), .A2(u_fifo_mem_mem[14]), .B1(n230), .B2(
        u_fifo_mem_mem[30]), .O(n192) );
  ND2S U290 ( .I1(n193), .I2(n192), .O(n194) );
  MUX2S U291 ( .A(n195), .B(n194), .S(raddr[2]), .O(rdata[6]) );
  AOI22S U292 ( .A1(n229), .A2(u_fifo_mem_mem[37]), .B1(n228), .B2(
        u_fifo_mem_mem[53]), .O(n197) );
  AOI22S U293 ( .A1(n231), .A2(u_fifo_mem_mem[45]), .B1(n230), .B2(
        u_fifo_mem_mem[61]), .O(n196) );
  ND2S U294 ( .I1(n197), .I2(n196), .O(n201) );
  AOI22S U295 ( .A1(n229), .A2(u_fifo_mem_mem[5]), .B1(n228), .B2(
        u_fifo_mem_mem[21]), .O(n199) );
  AOI22S U296 ( .A1(n231), .A2(u_fifo_mem_mem[13]), .B1(n230), .B2(
        u_fifo_mem_mem[29]), .O(n198) );
  ND2S U297 ( .I1(n199), .I2(n198), .O(n200) );
  MUX2S U298 ( .A(n201), .B(n200), .S(raddr[2]), .O(rdata[5]) );
  AOI22S U299 ( .A1(n229), .A2(u_fifo_mem_mem[36]), .B1(n228), .B2(
        u_fifo_mem_mem[52]), .O(n203) );
  AOI22S U300 ( .A1(n231), .A2(u_fifo_mem_mem[44]), .B1(n230), .B2(
        u_fifo_mem_mem[60]), .O(n202) );
  ND2S U301 ( .I1(n203), .I2(n202), .O(n207) );
  AOI22S U302 ( .A1(n229), .A2(u_fifo_mem_mem[4]), .B1(n228), .B2(
        u_fifo_mem_mem[20]), .O(n205) );
  AOI22S U303 ( .A1(n231), .A2(u_fifo_mem_mem[12]), .B1(n230), .B2(
        u_fifo_mem_mem[28]), .O(n204) );
  ND2S U304 ( .I1(n205), .I2(n204), .O(n206) );
  MUX2S U305 ( .A(n207), .B(n206), .S(raddr[2]), .O(rdata[4]) );
  AOI22S U306 ( .A1(n229), .A2(u_fifo_mem_mem[35]), .B1(n228), .B2(
        u_fifo_mem_mem[51]), .O(n209) );
  AOI22S U307 ( .A1(n231), .A2(u_fifo_mem_mem[43]), .B1(n230), .B2(
        u_fifo_mem_mem[59]), .O(n208) );
  ND2S U308 ( .I1(n209), .I2(n208), .O(n213) );
  AOI22S U309 ( .A1(n229), .A2(u_fifo_mem_mem[3]), .B1(n228), .B2(
        u_fifo_mem_mem[19]), .O(n211) );
  AOI22S U310 ( .A1(n231), .A2(u_fifo_mem_mem[11]), .B1(n230), .B2(
        u_fifo_mem_mem[27]), .O(n210) );
  ND2S U311 ( .I1(n211), .I2(n210), .O(n212) );
  MUX2S U312 ( .A(n213), .B(n212), .S(raddr[2]), .O(rdata[3]) );
  AOI22S U313 ( .A1(n229), .A2(u_fifo_mem_mem[34]), .B1(n228), .B2(
        u_fifo_mem_mem[50]), .O(n215) );
  AOI22S U314 ( .A1(n231), .A2(u_fifo_mem_mem[42]), .B1(n230), .B2(
        u_fifo_mem_mem[58]), .O(n214) );
  ND2S U315 ( .I1(n215), .I2(n214), .O(n219) );
  AOI22S U316 ( .A1(n229), .A2(u_fifo_mem_mem[2]), .B1(n228), .B2(
        u_fifo_mem_mem[18]), .O(n217) );
  AOI22S U317 ( .A1(n231), .A2(u_fifo_mem_mem[10]), .B1(n230), .B2(
        u_fifo_mem_mem[26]), .O(n216) );
  ND2S U318 ( .I1(n217), .I2(n216), .O(n218) );
  MUX2S U319 ( .A(n219), .B(n218), .S(raddr[2]), .O(rdata[2]) );
  AOI22S U320 ( .A1(n229), .A2(u_fifo_mem_mem[33]), .B1(n228), .B2(
        u_fifo_mem_mem[49]), .O(n221) );
  AOI22S U321 ( .A1(n231), .A2(u_fifo_mem_mem[41]), .B1(n230), .B2(
        u_fifo_mem_mem[57]), .O(n220) );
  ND2S U322 ( .I1(n221), .I2(n220), .O(n225) );
  AOI22S U323 ( .A1(n229), .A2(u_fifo_mem_mem[1]), .B1(n228), .B2(
        u_fifo_mem_mem[17]), .O(n223) );
  AOI22S U324 ( .A1(n231), .A2(u_fifo_mem_mem[9]), .B1(n230), .B2(
        u_fifo_mem_mem[25]), .O(n222) );
  ND2S U325 ( .I1(n223), .I2(n222), .O(n224) );
  MUX2S U326 ( .A(n225), .B(n224), .S(raddr[2]), .O(rdata[1]) );
  AOI22S U327 ( .A1(n229), .A2(u_fifo_mem_mem[32]), .B1(n228), .B2(
        u_fifo_mem_mem[48]), .O(n227) );
  AOI22S U328 ( .A1(n231), .A2(u_fifo_mem_mem[40]), .B1(n230), .B2(
        u_fifo_mem_mem[56]), .O(n226) );
  ND2S U329 ( .I1(n227), .I2(n226), .O(n235) );
  AOI22S U330 ( .A1(n229), .A2(u_fifo_mem_mem[0]), .B1(n228), .B2(
        u_fifo_mem_mem[16]), .O(n233) );
  AOI22S U331 ( .A1(n231), .A2(u_fifo_mem_mem[8]), .B1(n230), .B2(
        u_fifo_mem_mem[24]), .O(n232) );
  ND2S U332 ( .I1(n233), .I2(n232), .O(n234) );
  MUX2S U333 ( .A(n235), .B(n234), .S(raddr[2]), .O(rdata[0]) );
  MOAI1S U334 ( .A1(wptr_sync_pipe[0]), .A2(n271), .B1(wptr_sync_pipe[0]), 
        .B2(n271), .O(n240) );
  MOAI1S U335 ( .A1(wptr_sync_pipe[1]), .A2(n272), .B1(wptr_sync_pipe[1]), 
        .B2(n272), .O(n239) );
  MOAI1S U336 ( .A1(n273), .A2(wptr_sync_pipe[2]), .B1(n273), .B2(
        wptr_sync_pipe[2]), .O(n238) );
  MOAI1S U337 ( .A1(wptr_sync_pipe[3]), .A2(n236), .B1(wptr_sync_pipe[3]), 
        .B2(n236), .O(n237) );
  AN4B1S U338 ( .I1(n240), .I2(n239), .I3(n238), .B1(n237), .O(eq_x_7_n25) );
  INV1S U339 ( .I(n241), .O(u_read_controll_rbin_nxt_1_) );
  MOAI1S U340 ( .A1(rptr_sync_pipe[3]), .A2(n242), .B1(rptr_sync_pipe[3]), 
        .B2(n242), .O(n246) );
  MOAI1S U341 ( .A1(n274), .A2(rptr_sync_pipe[0]), .B1(n274), .B2(
        rptr_sync_pipe[0]), .O(n245) );
  MOAI1S U342 ( .A1(n275), .A2(rptr_sync_pipe[1]), .B1(n275), .B2(
        rptr_sync_pipe[1]), .O(n244) );
  MOAI1S U343 ( .A1(n276), .A2(rptr_sync_pipe[2]), .B1(n276), .B2(
        rptr_sync_pipe[2]), .O(n243) );
  AN4B1S U344 ( .I1(n246), .I2(n245), .I3(n244), .B1(n243), .O(eq_x_4_n25) );
  INV1S U345 ( .I(n247), .O(u_write_controll_wbin_nxt_0_) );
  MOAI1S U346 ( .A1(n248), .A2(n256), .B1(n248), .B2(u_fifo_mem_mem[0]), .O(
        n164) );
  MOAI1S U347 ( .A1(n248), .A2(n257), .B1(n248), .B2(u_fifo_mem_mem[7]), .O(
        n163) );
  MOAI1S U348 ( .A1(n248), .A2(n258), .B1(n248), .B2(u_fifo_mem_mem[6]), .O(
        n162) );
  MOAI1S U349 ( .A1(n248), .A2(n259), .B1(n248), .B2(u_fifo_mem_mem[5]), .O(
        n161) );
  MOAI1S U350 ( .A1(n248), .A2(n260), .B1(n248), .B2(u_fifo_mem_mem[4]), .O(
        n160) );
  MOAI1S U351 ( .A1(n248), .A2(n261), .B1(n248), .B2(u_fifo_mem_mem[3]), .O(
        n159) );
  MOAI1S U352 ( .A1(n248), .A2(n262), .B1(n248), .B2(u_fifo_mem_mem[2]), .O(
        n158) );
  MOAI1S U353 ( .A1(n248), .A2(n263), .B1(n248), .B2(u_fifo_mem_mem[1]), .O(
        n157) );
  ND3S U354 ( .I1(waddr[1]), .I2(waddr[2]), .I3(n249), .O(n250) );
  MOAI1S U355 ( .A1(n250), .A2(n256), .B1(n250), .B2(u_fifo_mem_mem[8]), .O(
        n156) );
  MOAI1S U356 ( .A1(n250), .A2(n257), .B1(n250), .B2(u_fifo_mem_mem[15]), .O(
        n155) );
  MOAI1S U357 ( .A1(n250), .A2(n258), .B1(n250), .B2(u_fifo_mem_mem[14]), .O(
        n154) );
  MOAI1S U358 ( .A1(n250), .A2(n259), .B1(n250), .B2(u_fifo_mem_mem[13]), .O(
        n153) );
  MOAI1S U359 ( .A1(n250), .A2(n260), .B1(n250), .B2(u_fifo_mem_mem[12]), .O(
        n152) );
  MOAI1S U360 ( .A1(n250), .A2(n261), .B1(n250), .B2(u_fifo_mem_mem[11]), .O(
        n151) );
  MOAI1S U361 ( .A1(n250), .A2(n262), .B1(n250), .B2(u_fifo_mem_mem[10]), .O(
        n150) );
  MOAI1S U362 ( .A1(n250), .A2(n263), .B1(n250), .B2(u_fifo_mem_mem[9]), .O(
        n149) );
  MOAI1S U363 ( .A1(n253), .A2(n256), .B1(n253), .B2(u_fifo_mem_mem[16]), .O(
        n148) );
  MOAI1S U364 ( .A1(n253), .A2(n257), .B1(n253), .B2(u_fifo_mem_mem[23]), .O(
        n147) );
  MOAI1S U365 ( .A1(n253), .A2(n258), .B1(n253), .B2(u_fifo_mem_mem[22]), .O(
        n146) );
  MOAI1S U366 ( .A1(n253), .A2(n259), .B1(n253), .B2(u_fifo_mem_mem[21]), .O(
        n145) );
  MOAI1S U367 ( .A1(n253), .A2(n260), .B1(n253), .B2(u_fifo_mem_mem[20]), .O(
        n144) );
  MOAI1S U368 ( .A1(n253), .A2(n261), .B1(n253), .B2(u_fifo_mem_mem[19]), .O(
        n143) );
  MOAI1S U369 ( .A1(n253), .A2(n262), .B1(n253), .B2(u_fifo_mem_mem[18]), .O(
        n142) );
  MOAI1S U370 ( .A1(n253), .A2(n263), .B1(n253), .B2(u_fifo_mem_mem[17]), .O(
        n141) );
  MOAI1S U371 ( .A1(n264), .A2(n256), .B1(n264), .B2(u_fifo_mem_mem[32]), .O(
        n132) );
  MOAI1S U372 ( .A1(n264), .A2(n257), .B1(n264), .B2(u_fifo_mem_mem[39]), .O(
        n131) );
  MOAI1S U373 ( .A1(n264), .A2(n258), .B1(n264), .B2(u_fifo_mem_mem[38]), .O(
        n130) );
  MOAI1S U374 ( .A1(n264), .A2(n259), .B1(n264), .B2(u_fifo_mem_mem[37]), .O(
        n129) );
  MOAI1S U375 ( .A1(n264), .A2(n260), .B1(n264), .B2(u_fifo_mem_mem[36]), .O(
        n128) );
  MOAI1S U376 ( .A1(n264), .A2(n261), .B1(n264), .B2(u_fifo_mem_mem[35]), .O(
        n127) );
  MOAI1S U377 ( .A1(n264), .A2(n262), .B1(n264), .B2(u_fifo_mem_mem[34]), .O(
        n126) );
  MOAI1S U378 ( .A1(n264), .A2(n263), .B1(n264), .B2(u_fifo_mem_mem[33]), .O(
        n125) );
endmodule

