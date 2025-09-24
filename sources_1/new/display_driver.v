`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/19 17:28:26
// Design Name: 数码管显示驱动
// Module Name: display_driver
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 8位数码管动态扫描显示驱动，支持32位数据显示
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module display_driver (
    input               Clk,         // 系统时钟
    input               Reset_n,     // 复位信号，低有效
    input       [19:0]  Disp_Data,   // 待显示的数据（20位，对应5个4位数码）
    output reg  [4:0]   SEL,         // 数码管位选信号（低电平有效/高电平有效，取决于硬件）需要5个数码管
    output reg  [7:0]   SEG          // 数码管段选信号
);


    // 计数器与参数定义
    parameter CLOCK_FREQ = 50_000_000;  // 系统时钟频率(Hz)
    parameter TURN_FREQ  = 1000;        // 扫描频率(Hz)，决定每位数码管的刷新速度(1 ms)
    parameter MCNT       = CLOCK_FREQ / TURN_FREQ - 1;  // 分频计数最大值
    parameter SEL_CNT    = 5 - 1;//5个数码管
    reg [29:0] div_cnt;  // 分频计数器，用于产生扫描时钟
    reg [2:0]  cnt_sel;  // 位选计数器，用于选择当前扫描的数码管
    reg [3:0]  data_temp;// 当前待显示的4位数据
    
    // 1ms分频计数器
    always @(posedge Clk or negedge Reset_n) begin
        if (!Reset_n) begin
            div_cnt <= 0;
        end
        else if (div_cnt == MCNT) begin
            div_cnt <= 0;  // 计数到最大值时清零
        end
        else begin
            div_cnt <= div_cnt + 1'd1;  // 否则计数加1
        end
    end
    
    // 位选计数器（8位循环扫描）
    always @(posedge Clk or negedge Reset_n) begin
        if (!Reset_n) begin
            cnt_sel <= 0;
        end
        else if (cnt_sel == SEL_CNT && div_cnt == MCNT)  begin
            cnt_sel <= 0;
        end
        else if (div_cnt == MCNT) begin  // 每1ms切换一次数码管
            cnt_sel <= cnt_sel + 1'd1;
        end        
    end

    always @(posedge Clk or negedge Reset_n) begin
        if (!Reset_n) begin
            SEL <= 5'b0_0000;
            SEG <= 8'b1111_1111;
        end else begin
            case (cnt_sel)
                3'd0: data_temp = Disp_Data[3:0];
                3'd1: data_temp = Disp_Data[7:4];
                3'd2: data_temp = Disp_Data[11:8];
                3'd3: data_temp = Disp_Data[15:12];
                3'd4: data_temp = Disp_Data[19:16];
                default: data_temp = 4'b0000;
            endcase
    
            case (data_temp)       
                4'd0:  SEG <= 8'b0000_0000;
                4'd1:  SEG <= 8'b0000_0001;
                4'd2:  SEG <= 8'b0000_0010;
                4'd3:  SEG <= 8'b0000_0011;
                4'd4:  SEG <= 8'b0000_0100;
                4'd5:  SEG <= 8'b0000_0101;
                4'd6:  SEG <= 8'b0000_0110;
                4'd7:  SEG <= 8'b0000_0111;
                4'd8:  SEG <= 8'b0000_1000;
                4'd9:  SEG <= 8'b0000_1001;
                default: SEG <= 8'b1111_1111;
            endcase
 
            case (cnt_sel)
                3'd0: SEL <= 5'b0_0001;
                3'd1: SEL <= 5'b0_0010;
                3'd2: SEL <= 5'b0_0100;
                3'd3: SEL <= 5'b0_1000;
                3'd4: SEL <= 5'b1_0000;
                default: SEL <= 5'b0_0000;
            endcase
        end
    end

endmodule