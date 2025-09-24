`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/22
// Design Name: SPI + Data Process + 7-Segment Display
// Module Name: top_module
// Description: SPI采集 + 数据处理 + 数码管显示
//////////////////////////////////////////////////////////////////////////////////
module top_module(
    input           Clk,        // 系统时钟 50MHz
    input           Reset_n,    // 低有效复位
    input           SPI_MISO,   // SPI从机输出(DOUT)
    output          SPI_MOSI,   // SPI主机输出(DIN)
    output          SPI_SCLK,   // SPI时钟
    output          SPI_CS,     // SPI片选
    output   [7:0]  SEG,        // 数码管段选 5个数码管
    output   [4:0]  SEL         // 数码管位选
);


    wire [11:0]  spi_data;
    wire         spi_done;
    reg          conv_go;       // 启动转换
    reg  [2:0]   addr;          // 模拟输入通道地址

    parameter CLOCK_FREQ = 50_000_000;  // 系统时钟频率(Hz)
    parameter TURN_FREQ  = 1000_000;        // (1us)
    parameter MCNT       = CLOCK_FREQ / TURN_FREQ - 1;  // 分频计数最大值
    parameter CNT        = 5000 - 1; //5 ms
    reg [29:0] div_cnt;
    reg [29:0]  cnt;
    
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

    always @(posedge Clk or negedge Reset_n) begin
        if (!Reset_n) begin
            cnt <= 0;
        end
        else if (cnt == CNT && div_cnt == MCNT)  begin
            cnt <= 0;
        end
        else if (div_cnt == MCNT) begin 
            cnt <= cnt + 1'd1;
        end
        case (cnt)
            0: conv_go <= 1;
            1: conv_go <= 0;
            default: conv_go <= 0;
        endcase        
    end
    

    // 地址固定为0通道
    always @(posedge Clk or negedge Reset_n) begin
        if(!Reset_n)
            addr <= 3'd0;
        else
            addr <= 3'd0;
    end

    // SPI驱动实例化
    spi_driver u_spi_driver (
        .Clk       (Clk),
        .Reset_n   (Reset_n),
        .DOUT      (SPI_MISO),   // 外部ADC/MISO
        .Addr      (addr),
        .Conv_Go   (conv_go),
        .Data      (spi_data),
        .Conv_Done (spi_done),
        .SClk      (SPI_SCLK),
        .CS        (SPI_CS),
        .DIN       (SPI_MOSI)
    );

    // 数据处理
    wire [16:0] data_proc_out;

    data_process u_data_process (
        .Clk       (Clk),
        .Reset_n   (Reset_n),
        .Conv_done (spi_done),   // SPI采样完成触发处理
        .Data      (spi_data),
        .DOUT      (data_proc_out)
    );

    // 数码管显示
    wire [19:0] disp_data = {3'd0, data_proc_out};

    display_driver u_display_driver (
        .Clk       (Clk),
        .Reset_n   (Reset_n),
        .Disp_Data (disp_data),
        .SEL       (SEL),
        .SEG       (SEG)
    );

endmodule
