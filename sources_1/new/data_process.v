`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/22 09:39:21
// Design Name: 数据处理，各位提取
// Module Name: data_process
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module data_process(
    input               Clk,
    input               Reset_n,
    input               Conv_done,
    input        [11:0] Data,
    output reg  [16:0]  DOUT
    );
    
    reg [11:0] Data_r;
    reg [14:0] Data_c;
    
    reg Conv_En;
    always @(posedge Clk or negedge Reset_n) begin
        if (!Reset_n) begin
            DOUT <= 17'd0;
            Data_r <= 12'd0;
            Conv_En <= 0;
        end
        else if (Conv_done == 1)begin
            Data_r <= Data;
            Conv_En <= 1;
        end
        else begin
            Data_r <= Data_r;
        end
    end
        
    reg [30:0] shift_reg; // [30:15] 4x4 BCD + [14:0] Data_c
    integer i ;
    
    always @(*) begin
         Data_c = Data_r[10:0] * 5;
        // 初始化：BCD全0，二进制放在最低位
        shift_reg = {16'd0, Data_c};
        
        // 依次移入15位
        for (i = 0; i < 15; i = i + 1) begin
            // 对每个BCD位检查是否≥5，加3
            if (shift_reg[30:27] >= 5) shift_reg[30:27] = shift_reg[30:27] + 3; // 千
            if (shift_reg[26:23] >= 5) shift_reg[26:23] = shift_reg[26:23] + 3; // 百
            if (shift_reg[22:19] >= 5) shift_reg[22:19] = shift_reg[22:19] + 3; // 十
            if (shift_reg[18:15] >= 5) shift_reg[18:15] = shift_reg[18:15] + 3; // 个

            // 整体左移一位
            shift_reg = shift_reg << 1;
        end
        DOUT[16]    = Data_r[11];
        DOUT[15:12] = shift_reg[30:27];
        DOUT[11:8]  = shift_reg[26:23];
        DOUT[7:4]   = shift_reg[22:19];
        DOUT[3:0]   = shift_reg[18:15];

    end
               
endmodule
