`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/21 20:41:49
// Design Name: 
// Module Name: spi_driver_tb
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


module top_module_tb(

    );
    reg Clk;
    reg Reset_n;

    wire SClk;
    wire CS;
    wire DIN;
    reg DOUT;
    wire [7:0]  SEG;      // 数码管段选
    wire [4:0]  SEL;       // 数码管位选
    
    top_module top(
        .Clk(Clk),
        .Reset_n(Reset_n),
        .SPI_SCLK(SClk),
        .SPI_CS(CS),
        .SPI_MOSI(DIN),
        .SPI_MISO(DOUT),
        .SEG(SEG),
        .SEL(SEL)
    );

    initial Clk = 1;
    always #10 Clk = ~Clk;
    
    initial begin
        Reset_n = 0;
        #201;
        Reset_n =1;

        wait(!CS);//0
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;            
        @(negedge SClk);
        DOUT = 0;//data(11)
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;       
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;                         
        wait(CS);
               
        wait(!CS); //1801=>9005
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;    
        @(negedge SClk);
        DOUT = 0;//data(11)
        @(negedge SClk);
        DOUT = 1;//data(10)
        @(negedge SClk);
        DOUT = 1;//data(9)
        @(negedge SClk);
        DOUT = 1;//data(8)
        @(negedge SClk);
        DOUT = 0;//data(7)
        @(negedge SClk);
        DOUT = 0;//data(6)
        @(negedge SClk);
        DOUT = 0;//data(5)
        @(negedge SClk);
        DOUT = 0;//data(4)
        @(negedge SClk);
        DOUT = 1;//data(3)
        @(negedge SClk);
        DOUT = 0;//data(2)
        @(negedge SClk);
        DOUT = 0;//data(1)
        @(negedge SClk);
        DOUT = 1;//data(0)
        wait(CS);
   
        wait(!CS); //-1800=>-9000
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;    
        @(negedge SClk);
        DOUT = 1;//data(11)
        @(negedge SClk);
        DOUT = 1;//data(10)
        @(negedge SClk);
        DOUT = 1;//data(9)
        @(negedge SClk);
        DOUT = 1;//data(8)
        @(negedge SClk);
        DOUT = 0;//data(7)
        @(negedge SClk);
        DOUT = 0;//data(6)
        @(negedge SClk);
        DOUT = 0;//data(5)
        @(negedge SClk);
        DOUT = 0;//data(4)
        @(negedge SClk);
        DOUT = 1;//data(3)
        @(negedge SClk);
        DOUT = 0;//data(2)
        @(negedge SClk);
        DOUT = 0;//data(1)
        @(negedge SClk);
        DOUT = 0;//data(0)
        wait(CS);
                
        wait(!CS);  //900=>4500
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;    
        @(negedge SClk);
        DOUT = 0;//data(11)
        @(negedge SClk);
        DOUT = 0;//data(10)
        @(negedge SClk);
        DOUT = 1;//data(9)
        @(negedge SClk);
        DOUT = 1;//data(8)
        @(negedge SClk);
        DOUT = 1;//data(7)
        @(negedge SClk);
        DOUT = 0;//data(6)
        @(negedge SClk);
        DOUT = 0;//data(5)
        @(negedge SClk);
        DOUT = 0;//data(4)
        @(negedge SClk);
        DOUT = 0;//data(3)
        @(negedge SClk);
        DOUT = 1;//data(2)
        @(negedge SClk);
        DOUT = 0;//data(1)
        @(negedge SClk);
        DOUT = 0;//data(0)
        wait(CS);
          
        wait(!CS);  //-900=>4500
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;
        @(negedge SClk);
        DOUT = 0;    
        @(negedge SClk);
        DOUT = 1;//data(11)
        @(negedge SClk);
        DOUT = 0;//data(10)
        @(negedge SClk);
        DOUT = 1;//data(9)
        @(negedge SClk);
        DOUT = 1;//data(8)
        @(negedge SClk);
        DOUT = 1;//data(7)
        @(negedge SClk);
        DOUT = 0;//data(6)
        @(negedge SClk);
        DOUT = 0;//data(5)
        @(negedge SClk);
        DOUT = 0;//data(4)
        @(negedge SClk);
        DOUT = 0;//data(3)
        @(negedge SClk);
        DOUT = 1;//data(2)
        @(negedge SClk);
        DOUT = 0;//data(1)
        @(negedge SClk);
        DOUT = 0;//data(0)
        wait(CS);
        
        #5_000_000
        $stop;
     end
     
endmodule