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


module spi_driver_tb(

    );
    reg Clk;
    reg Reset_n;
    
    reg [2:0]Addr;
    
    wire [11:0]Data;
    reg Conv_Go;
    wire Conv_Done;
    wire SClk;
    wire CS;
    wire DIN;
    reg DOUT;

    spi_driver spi_driver(
        .Clk(Clk),
        .Reset_n(Reset_n),
        .Addr(Addr),
        .SClk(SClk),
        .CS(CS),
        .DIN(DIN),
        .DOUT(DOUT),
        .Data(Data),
        .Conv_Go(Conv_Go),
        .Conv_Done(Conv_Done)
    );
    initial Clk = 1;
    always #10 Clk = ~Clk;
    
    initial begin
        Reset_n = 0;
        Addr = 0;
        #201;
        Reset_n =1;
        Addr = 3;
        Conv_Go =1;
        #50 Conv_Go =0;
        wait(!CS);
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
        DOUT = 1;
        @(negedge SClk);
        DOUT = 1;
        @(negedge SClk);
        DOUT = 1;
        @(negedge SClk);
        DOUT = 1;
        @(negedge SClk);
        DOUT = 1;
        @(negedge SClk);
        DOUT = 1;
        @(negedge SClk);
        DOUT = 1;
        @(negedge SClk);
        DOUT = 1;
        @(negedge SClk);
        DOUT = 1;       
        @(negedge SClk);
        DOUT = 1;
        @(negedge SClk);//data(0)
        DOUT = 1;                         
        wait(CS);
        Addr = 7;
        
         Conv_Go =1;
        #50 Conv_Go =0;
        
        wait(!CS); //1800=>9000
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
        DOUT = 0;//data(0)
        wait(CS);                 
        
        #20000      
        $stop;
     end
     
endmodule


