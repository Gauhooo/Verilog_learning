`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/20 10:32:48
// Design Name: SPI驱动模块
// Module Name: spi_driver
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 按照12bit进行数据传输，上升沿采集
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

//learn
module spi_driver (
    input               Clk,            // 系统时钟
    input               Reset_n,        // 复位信号，低有效
    input               DOUT,           // SPI数据输出 
    input        [2:0]  Addr,           // 地址
    input               Conv_Go,        // 转换开始信号
    output reg  [11:0]  Data,          // 接收的数据
    output reg          Conv_Done,       // 转换完成信号
    output reg          SClk,           // SPI时钟
    output reg          CS,             // 片选信号，低有效
    output reg          DIN            // SPI数据输入
);    

    // 内部寄存器定义
    reg [11:0] Data_r;              // 数据接收寄存器
    reg [2:0]  r_Addr;              // 地址寄存器
    reg        Conv_En;             // 转换使能信号
    
    // 时钟分频参数定义
    parameter CLOCK_FREQ  = 50_000_000;  // 系统时钟频率
    parameter SCLK_FREQ   = 12_500_000;  // SPI时钟频率
    parameter MCNT_DIV_CNT = CLOCK_FREQ / (SCLK_FREQ * 2) - 1;  // 分频计数
    
    // 计数器定义
    reg [7:0] DIV_CNT;              // 分频计数器
    reg [5:0] LSM_CNT;              // 序列计数器
    
    // 地址锁存
    always @(posedge Clk) begin
        if (Conv_Go) begin
            r_Addr <= Addr;
        end
        else begin
            r_Addr <= r_Addr;
        end
    end
    
    // 转换使能控制
    always @(posedge Clk or negedge Reset_n) begin
        if (!Reset_n) begin
            Conv_En <= 1'd0;
        end
        else if (Conv_Go) begin
            Conv_En <= 1'd1;
        end
        else if ((LSM_CNT == 6'd34) && (DIV_CNT == MCNT_DIV_CNT)) begin
            Conv_En <= 1'd0;
        end
        else begin
            Conv_En <= Conv_En;
        end
    end
    
    // 分频计数器
    always @(posedge Clk or negedge Reset_n) begin
        if (!Reset_n) begin
            DIV_CNT <= 0;
        end
        else if (Conv_En) begin
            if (DIV_CNT == MCNT_DIV_CNT) begin
                DIV_CNT <= 0;
            end
            else begin
                DIV_CNT <= DIV_CNT + 1'd1;
            end
        end
        else begin
            DIV_CNT <= 0;
        end
    end
    
    // 序列计数器
    always @(posedge Clk or negedge Reset_n) begin
        if (!Reset_n) begin
            LSM_CNT <= 6'd0;
        end
        else if (DIV_CNT == MCNT_DIV_CNT) begin
            if (LSM_CNT == 6'd34) begin
                LSM_CNT <= 6'd0;
            end
            else begin
                LSM_CNT <= LSM_CNT + 6'd1;
            end
        end
    end
    
    // SPI时序控制
    always @(posedge Clk or negedge Reset_n) begin
        if (!Reset_n) begin
            CS    <= 1'd1;
            SClk  <= 1'd1;
            DIN   <= 1'd0;
            Data_r <= 12'd0;
        end
        else if (DIV_CNT == MCNT_DIV_CNT) begin
            case (LSM_CNT)
                0  : begin CS <= 1'd1; SClk <= 1'd1; end
                1  : begin CS <= 0'd0; end 
                2  : begin SClk <= 1'd0; end
                3  : begin SClk <= 1'd1; end
                4  : begin SClk <= 1'd0; end
                5  : begin SClk <= 1'd1; end
                6  : begin SClk <= 1'd0; DIN <= r_Addr[2]; end
                7  : begin SClk <= 1'd1; end
                8  : begin SClk <= 1'd0; DIN <= r_Addr[1]; end
                9  : begin SClk <= 1'd1; end
                10 : begin SClk <= 1'd0; DIN <= r_Addr[0]; end
                11 : begin SClk <= 1'd1; Data_r[11] <= DOUT; end
                12 : begin SClk <= 1'd0; end
                13 : begin SClk <= 1'd1; Data_r[10] <= DOUT; end
                14 : begin SClk <= 1'd0; end
                15 : begin SClk <= 1'd1; Data_r[9] <= DOUT; end
                16 : begin SClk <= 1'd0; end
                17 : begin SClk <= 1'd1; Data_r[8] <= DOUT; end
                18 : begin SClk <= 1'd0; end
                19 : begin SClk <= 1'd1; Data_r[7] <= DOUT; end
                20 : begin SClk <= 1'd0; end
                21 : begin SClk <= 1'd1; Data_r[6] <= DOUT; end            
                22 : begin SClk <= 1'd0; end
                23 : begin SClk <= 1'd1; Data_r[5] <= DOUT; end
                24 : begin SClk <= 1'd0; end
                25 : begin SClk <= 1'd1; Data_r[4] <= DOUT; end
                26 : begin SClk <= 1'd0; end
                27 : begin SClk <= 1'd1; Data_r[3] <= DOUT; end            
                28 : begin SClk <= 1'd0; end
                29 : begin SClk <= 1'd1; Data_r[2] <= DOUT; end
                30 : begin SClk <= 1'd0; end
                31 : begin SClk <= 1'd1; Data_r[1] <= DOUT; end
                32 : begin SClk <= 1'd0; end
                33 : begin SClk <= 1'd1; Data_r[0] <= DOUT; end
                34 : begin CS <= 1'd1; end
                default : CS <= 1'd1;
            endcase
        end
    end
    
    // 数据输出和完成信号控制
    always @(posedge Clk or negedge Reset_n) begin
        if (!Reset_n) begin
            Data <= 12'd0;
            Conv_Done <= 0;
        end
        else if ((LSM_CNT == 34) && (DIV_CNT == MCNT_DIV_CNT)) begin
            Conv_Done <= 1'd1;
            Data <= Data_r;
        end
        else begin
            Conv_Done <= 1'd0;
            Data <= Data;
        end
    end

endmodule