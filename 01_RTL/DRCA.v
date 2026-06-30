module DRCA (
    input  [3:0]  drc_sel,
    input  [18:0] shape0,  shape1,  shape2,  shape3,
    input  [18:0] shape4,  shape5,  shape6,  shape7,
    input  [18:0] shape8,  shape9,  shape10, shape11,
    input  [18:0] shape12, shape13, shape14, shape15,
    output [4:0]  drc_out
);

parameter [2:0] WIDTH_0 = 3'd2, WIDTH_1 = 3'd3, WIDTH_2 = 3'd2, WIDTH_3 = 3'd3, WIDTH_4 = 3'd4, WIDTH_5 = 3'd4, WIDTH_6 = 3'd5;
parameter [2:0] SPACE_0 = 3'd2, SPACE_1 = 3'd2, SPACE_2 = 3'd2, SPACE_3 = 3'd2, SPACE_4 = 3'd3, SPACE_5 = 3'd3, SPACE_6 = 3'd4;

wire [18:0] s [0:15];
assign s[0]=shape0;   assign s[1]=shape1;   assign s[2]=shape2;   assign s[3]=shape3;
assign s[4]=shape4;   assign s[5]=shape5;   assign s[6]=shape6;   assign s[7]=shape7;
assign s[8]=shape8;   assign s[9]=shape9;   assign s[10]=shape10; assign s[11]=shape11;
assign s[12]=shape12; assign s[13]=shape13; assign s[14]=shape14; assign s[15]=shape15;

reg [2:0]  t_layer;
reg [2:0]  rule_val; 
reg        is_width;
reg        target_val; 

reg [14:0] x_mask [0:15];
reg [14:0] y_mask [0:15];
reg        layer_match [0:15];
reg [14:0] layer_x_active [0:15]; 
reg [14:0] bmp [0:14]; 

reg [19:0] row_curr [0:14];
reg [19:0] row_prev [0:14];
reg [19:0] col_curr [0:14];
reg [19:0] col_prev [0:14];
reg        mapped_pad;

reg [14:0] err_h [0:14];
reg [14:0] err_v [0:14];

reg [7:0]  total_h, total_v, final_total; 

reg [4:0] x, y, k;
reg L1, L2, L3, L4;
reg match_diff;

always @(*) begin
    is_width   = ~drc_sel[0]; 
    target_val = is_width ? 1'b1 : 1'b0; 
    mapped_pad = is_width ? 1'b0 : 1'b1; 

    case(drc_sel[3:1])
        3'b000: begin t_layer = 3'd1; rule_val = is_width ? WIDTH_0 : SPACE_0; end 
        3'b001: begin t_layer = 3'd2; rule_val = is_width ? WIDTH_1 : SPACE_1; end 
        3'b010: begin t_layer = 3'd3; rule_val = is_width ? WIDTH_2 : SPACE_2; end 
        3'b011: begin t_layer = 3'd4; rule_val = is_width ? WIDTH_3 : SPACE_3; end 
        3'b100: begin t_layer = 3'd5; rule_val = is_width ? WIDTH_4 : SPACE_4; end 
        3'b101: begin t_layer = 3'd6; rule_val = is_width ? WIDTH_5 : SPACE_5; end 
        3'b110: begin t_layer = 3'd7; rule_val = is_width ? WIDTH_6 : SPACE_6; end 
        default:begin t_layer = 3'd0; rule_val = 3'd0; end
    endcase

    for (k = 0; k < 16; k = k + 1) begin
        layer_match[k] = (s[k][18:16] == t_layer);
        for (x = 0; x < 15; x = x + 1) begin
            x_mask[k][x] = (x >= s[k][15:12]) && (x < s[k][7:4]);
            layer_x_active[k][x] = layer_match[k] & x_mask[k][x]; 
        end
        for (y = 0; y < 15; y = y + 1) begin
            y_mask[k][y] = (y >= s[k][11:8])  && (y < s[k][3:0]);
        end
    end

    for (y = 0; y < 15; y = y + 1) begin
        for (x = 0; x < 15; x = x + 1) begin
            bmp[y][x] = 1'b0;
            for (k = 0; k < 16; k = k + 1) begin
                if (layer_x_active[k][x] & y_mask[k][y]) bmp[y][x] = 1'b1;
            end
        end
    end

    for (y = 0; y < 15; y = y + 1) begin
        for (x = 0; x < 15; x = x + 1) begin
            row_curr[y][x+1] = (bmp[y][x] == target_val);
            col_curr[x][y+1] = (bmp[y][x] == target_val);
        end
        row_curr[y][0] = mapped_pad; 
        row_curr[y][19:16] = {4{mapped_pad}}; 
        
        col_curr[y][0] = mapped_pad; 
        col_curr[y][19:16] = {4{mapped_pad}}; 
        
        row_prev[y] = (y == 0) ? {20{mapped_pad}} : row_curr[y-1];
        col_prev[y] = (y == 0) ? {20{mapped_pad}} : col_curr[y-1]; 
    end

    for (y = 0; y < 15; y = y + 1) begin
        for (x = 1; x <= 15; x = x + 1) begin
            err_h[y][x-1] = 1'b0;
            
            L1 = (row_curr[y][x-1] == 1'b0) && (row_curr[y][x]   == 1'b1) && (row_curr[y][x+1] == 1'b0);
            L2 = (row_curr[y][x-1] == 1'b0) && (row_curr[y][x] == 1'b1) && (row_curr[y][x+1] == 1'b1) && (row_curr[y][x+2] == 1'b0);
            L3 = (row_curr[y][x-1] == 1'b0) && (row_curr[y][x] == 1'b1) && (row_curr[y][x+1] == 1'b1) && (row_curr[y][x+2] == 1'b1) && (row_curr[y][x+3] == 1'b0);
            L4 = (row_curr[y][x-1] == 1'b0) && (row_curr[y][x] == 1'b1) && (row_curr[y][x+1] == 1'b1) && (row_curr[y][x+2] == 1'b1) && (row_curr[y][x+3] == 1'b1) && (row_curr[y][x+4] == 1'b0);
            
            if (rule_val > 1 && L1)      match_diff = (row_curr[y][x-1] != row_prev[y][x-1]) || (row_curr[y][x] != row_prev[y][x]) || (row_curr[y][x+1] != row_prev[y][x+1]);
            else if (rule_val > 2 && L2) match_diff = (row_curr[y][x-1] != row_prev[y][x-1]) || (row_curr[y][x] != row_prev[y][x]) || (row_curr[y][x+1] != row_prev[y][x+1]) || (row_curr[y][x+2] != row_prev[y][x+2]);
            else if (rule_val > 3 && L3) match_diff = (row_curr[y][x-1] != row_prev[y][x-1]) || (row_curr[y][x] != row_prev[y][x]) || (row_curr[y][x+1] != row_prev[y][x+1]) || (row_curr[y][x+2] != row_prev[y][x+2]) || (row_curr[y][x+3] != row_prev[y][x+3]);
            else if (rule_val > 4 && L4) match_diff = (row_curr[y][x-1] != row_prev[y][x-1]) || (row_curr[y][x] != row_prev[y][x]) || (row_curr[y][x+1] != row_prev[y][x+1]) || (row_curr[y][x+2] != row_prev[y][x+2]) || (row_curr[y][x+3] != row_prev[y][x+3]) || (row_curr[y][x+4] != row_prev[y][x+4]);
            else match_diff = 1'b0;

            if (match_diff) err_h[y][x-1] = 1'b1;
        end
    end

    for (x = 0; x < 15; x = x + 1) begin
        for (y = 1; y <= 15; y = y + 1) begin
            err_v[x][y-1] = 1'b0;
            
            L1 = (col_curr[x][y-1] == 1'b0) && (col_curr[x][y]   == 1'b1) && (col_curr[x][y+1] == 1'b0);
            L2 = (col_curr[x][y-1] == 1'b0) && (col_curr[x][y] == 1'b1) && (col_curr[x][y+1] == 1'b1) && (col_curr[x][y+2] == 1'b0);
            L3 = (col_curr[x][y-1] == 1'b0) && (col_curr[x][y] == 1'b1) && (col_curr[x][y+1] == 1'b1) && (col_curr[x][y+2] == 1'b1) && (col_curr[x][y+3] == 1'b0);
            L4 = (col_curr[x][y-1] == 1'b0) && (col_curr[x][y] == 1'b1) && (col_curr[x][y+1] == 1'b1) && (col_curr[x][y+2] == 1'b1) && (col_curr[x][y+3] == 1'b1) && (col_curr[x][y+4] == 1'b0);
            
            if (rule_val > 1 && L1)      match_diff = (col_curr[x][y-1] != col_prev[x][y-1]) || (col_curr[x][y] != col_prev[x][y]) || (col_curr[x][y+1] != col_prev[x][y+1]);
            else if (rule_val > 2 && L2) match_diff = (col_curr[x][y-1] != col_prev[x][y-1]) || (col_curr[x][y] != col_prev[x][y]) || (col_curr[x][y+1] != col_prev[x][y+1]) || (col_curr[x][y+2] != col_prev[x][y+2]);
            else if (rule_val > 3 && L3) match_diff = (col_curr[x][y-1] != col_prev[x][y-1]) || (col_curr[x][y] != col_prev[x][y]) || (col_curr[x][y+1] != col_prev[x][y+1]) || (col_curr[x][y+2] != col_prev[x][y+2]) || (col_curr[x][y+3] != col_prev[x][y+3]);
            else if (rule_val > 4 && L4) match_diff = (col_curr[x][y-1] != col_prev[x][y-1]) || (col_curr[x][y] != col_prev[x][y]) || (col_curr[x][y+1] != col_prev[x][y+1]) || (col_curr[x][y+2] != col_prev[x][y+2]) || (col_curr[x][y+3] != col_prev[x][y+3]) || (col_curr[x][y+4] != col_prev[x][y+4]);
            else match_diff = 1'b0;

            if (match_diff) err_v[x][y-1] = 1'b1;
        end
    end

    total_h = err_h[0][0] + err_h[0][1] + err_h[0][2] + err_h[0][3] + err_h[0][4] + err_h[0][5] + err_h[0][6] + err_h[0][7] + err_h[0][8] + err_h[0][9] + err_h[0][10] + err_h[0][11] + err_h[0][12] + err_h[0][13] + err_h[0][14] + 
          err_h[1][0] + err_h[1][1] + err_h[1][2] + err_h[1][3] + err_h[1][4] + err_h[1][5] + err_h[1][6] + err_h[1][7] + err_h[1][8] + err_h[1][9] + err_h[1][10] + err_h[1][11] + err_h[1][12] + err_h[1][13] + err_h[1][14] + 
          err_h[2][0] + err_h[2][1] + err_h[2][2] + err_h[2][3] + err_h[2][4] + err_h[2][5] + err_h[2][6] + err_h[2][7] + err_h[2][8] + err_h[2][9] + err_h[2][10] + err_h[2][11] + err_h[2][12] + err_h[2][13] + err_h[2][14] + 
          err_h[3][0] + err_h[3][1] + err_h[3][2] + err_h[3][3] + err_h[3][4] + err_h[3][5] + err_h[3][6] + err_h[3][7] + err_h[3][8] + err_h[3][9] + err_h[3][10] + err_h[3][11] + err_h[3][12] + err_h[3][13] + err_h[3][14] + 
          err_h[4][0] + err_h[4][1] + err_h[4][2] + err_h[4][3] + err_h[4][4] + err_h[4][5] + err_h[4][6] + err_h[4][7] + err_h[4][8] + err_h[4][9] + err_h[4][10] + err_h[4][11] + err_h[4][12] + err_h[4][13] + err_h[4][14] + 
          err_h[5][0] + err_h[5][1] + err_h[5][2] + err_h[5][3] + err_h[5][4] + err_h[5][5] + err_h[5][6] + err_h[5][7] + err_h[5][8] + err_h[5][9] + err_h[5][10] + err_h[5][11] + err_h[5][12] + err_h[5][13] + err_h[5][14] + 
          err_h[6][0] + err_h[6][1] + err_h[6][2] + err_h[6][3] + err_h[6][4] + err_h[6][5] + err_h[6][6] + err_h[6][7] + err_h[6][8] + err_h[6][9] + err_h[6][10] + err_h[6][11] + err_h[6][12] + err_h[6][13] + err_h[6][14] + 
          err_h[7][0] + err_h[7][1] + err_h[7][2] + err_h[7][3] + err_h[7][4] + err_h[7][5] + err_h[7][6] + err_h[7][7] + err_h[7][8] + err_h[7][9] + err_h[7][10] + err_h[7][11] + err_h[7][12] + err_h[7][13] + err_h[7][14] + 
          err_h[8][0] + err_h[8][1] + err_h[8][2] + err_h[8][3] + err_h[8][4] + err_h[8][5] + err_h[8][6] + err_h[8][7] + err_h[8][8] + err_h[8][9] + err_h[8][10] + err_h[8][11] + err_h[8][12] + err_h[8][13] + err_h[8][14] + 
          err_h[9][0] + err_h[9][1] + err_h[9][2] + err_h[9][3] + err_h[9][4] + err_h[9][5] + err_h[9][6] + err_h[9][7] + err_h[9][8] + err_h[9][9] + err_h[9][10] + err_h[9][11] + err_h[9][12] + err_h[9][13] + err_h[9][14] + 
          err_h[10][0] + err_h[10][1] + err_h[10][2] + err_h[10][3] + err_h[10][4] + err_h[10][5] + err_h[10][6] + err_h[10][7] + err_h[10][8] + err_h[10][9] + err_h[10][10] + err_h[10][11] + err_h[10][12] + err_h[10][13] + err_h[10][14] + 
          err_h[11][0] + err_h[11][1] + err_h[11][2] + err_h[11][3] + err_h[11][4] + err_h[11][5] + err_h[11][6] + err_h[11][7] + err_h[11][8] + err_h[11][9] + err_h[11][10] + err_h[11][11] + err_h[11][12] + err_h[11][13] + err_h[11][14] + 
          err_h[12][0] + err_h[12][1] + err_h[12][2] + err_h[12][3] + err_h[12][4] + err_h[12][5] + err_h[12][6] + err_h[12][7] + err_h[12][8] + err_h[12][9] + err_h[12][10] + err_h[12][11] + err_h[12][12] + err_h[12][13] + err_h[12][14] + 
          err_h[13][0] + err_h[13][1] + err_h[13][2] + err_h[13][3] + err_h[13][4] + err_h[13][5] + err_h[13][6] + err_h[13][7] + err_h[13][8] + err_h[13][9] + err_h[13][10] + err_h[13][11] + err_h[13][12] + err_h[13][13] + err_h[13][14] + 
          err_h[14][0] + err_h[14][1] + err_h[14][2] + err_h[14][3] + err_h[14][4] + err_h[14][5] + err_h[14][6] + err_h[14][7] + err_h[14][8] + err_h[14][9] + err_h[14][10] + err_h[14][11] + err_h[14][12] + err_h[14][13] + err_h[14][14];
              
    total_v = err_v[0][0] + err_v[0][1] + err_v[0][2] + err_v[0][3] + err_v[0][4] + err_v[0][5] + err_v[0][6] + err_v[0][7] + err_v[0][8] + err_v[0][9] + err_v[0][10] + err_v[0][11] + err_v[0][12] + err_v[0][13] + err_v[0][14] + 
          err_v[1][0] + err_v[1][1] + err_v[1][2] + err_v[1][3] + err_v[1][4] + err_v[1][5] + err_v[1][6] + err_v[1][7] + err_v[1][8] + err_v[1][9] + err_v[1][10] + err_v[1][11] + err_v[1][12] + err_v[1][13] + err_v[1][14] + 
          err_v[2][0] + err_v[2][1] + err_v[2][2] + err_v[2][3] + err_v[2][4] + err_v[2][5] + err_v[2][6] + err_v[2][7] + err_v[2][8] + err_v[2][9] + err_v[2][10] + err_v[2][11] + err_v[2][12] + err_v[2][13] + err_v[2][14] + 
          err_v[3][0] + err_v[3][1] + err_v[3][2] + err_v[3][3] + err_v[3][4] + err_v[3][5] + err_v[3][6] + err_v[3][7] + err_v[3][8] + err_v[3][9] + err_v[3][10] + err_v[3][11] + err_v[3][12] + err_v[3][13] + err_v[3][14] + 
          err_v[4][0] + err_v[4][1] + err_v[4][2] + err_v[4][3] + err_v[4][4] + err_v[4][5] + err_v[4][6] + err_v[4][7] + err_v[4][8] + err_v[4][9] + err_v[4][10] + err_v[4][11] + err_v[4][12] + err_v[4][13] + err_v[4][14] + 
          err_v[5][0] + err_v[5][1] + err_v[5][2] + err_v[5][3] + err_v[5][4] + err_v[5][5] + err_v[5][6] + err_v[5][7] + err_v[5][8] + err_v[5][9] + err_v[5][10] + err_v[5][11] + err_v[5][12] + err_v[5][13] + err_v[5][14] + 
          err_v[6][0] + err_v[6][1] + err_v[6][2] + err_v[6][3] + err_v[6][4] + err_v[6][5] + err_v[6][6] + err_v[6][7] + err_v[6][8] + err_v[6][9] + err_v[6][10] + err_v[6][11] + err_v[6][12] + err_v[6][13] + err_v[6][14] + 
          err_v[7][0] + err_v[7][1] + err_v[7][2] + err_v[7][3] + err_v[7][4] + err_v[7][5] + err_v[7][6] + err_v[7][7] + err_v[7][8] + err_v[7][9] + err_v[7][10] + err_v[7][11] + err_v[7][12] + err_v[7][13] + err_v[7][14] + 
          err_v[8][0] + err_v[8][1] + err_v[8][2] + err_v[8][3] + err_v[8][4] + err_v[8][5] + err_v[8][6] + err_v[8][7] + err_v[8][8] + err_v[8][9] + err_v[8][10] + err_v[8][11] + err_v[8][12] + err_v[8][13] + err_v[8][14] + 
          err_v[9][0] + err_v[9][1] + err_v[9][2] + err_v[9][3] + err_v[9][4] + err_v[9][5] + err_v[9][6] + err_v[9][7] + err_v[9][8] + err_v[9][9] + err_v[9][10] + err_v[9][11] + err_v[9][12] + err_v[9][13] + err_v[9][14] + 
          err_v[10][0] + err_v[10][1] + err_v[10][2] + err_v[10][3] + err_v[10][4] + err_v[10][5] + err_v[10][6] + err_v[10][7] + err_v[10][8] + err_v[10][9] + err_v[10][10] + err_v[10][11] + err_v[10][12] + err_v[10][13] + err_v[10][14] + 
          err_v[11][0] + err_v[11][1] + err_v[11][2] + err_v[11][3] + err_v[11][4] + err_v[11][5] + err_v[11][6] + err_v[11][7] + err_v[11][8] + err_v[11][9] + err_v[11][10] + err_v[11][11] + err_v[11][12] + err_v[11][13] + err_v[11][14] + 
          err_v[12][0] + err_v[12][1] + err_v[12][2] + err_v[12][3] + err_v[12][4] + err_v[12][5] + err_v[12][6] + err_v[12][7] + err_v[12][8] + err_v[12][9] + err_v[12][10] + err_v[12][11] + err_v[12][12] + err_v[12][13] + err_v[12][14] + 
          err_v[13][0] + err_v[13][1] + err_v[13][2] + err_v[13][3] + err_v[13][4] + err_v[13][5] + err_v[13][6] + err_v[13][7] + err_v[13][8] + err_v[13][9] + err_v[13][10] + err_v[13][11] + err_v[13][12] + err_v[13][13] + err_v[13][14] + 
          err_v[14][0] + err_v[14][1] + err_v[14][2] + err_v[14][3] + err_v[14][4] + err_v[14][5] + err_v[14][6] + err_v[14][7] + err_v[14][8] + err_v[14][9] + err_v[14][10] + err_v[14][11] + err_v[14][12] + err_v[14][13] + err_v[14][14];
              
    final_total = total_h + total_v;
end

assign drc_out = final_total[4:0];

endmodule