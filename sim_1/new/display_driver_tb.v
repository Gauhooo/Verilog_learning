`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/19 23:17:51
// Design Name: 
// Module Name: display_driver_tb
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


module display_driver_tb();
    reg Clk;
    reg Reset_n;
    reg [19:0]Disp_Data;
    
    wire [4:0]SEL;
    wire [7:0]SEG;
    
    display_driver display_driver(
        .Clk(Clk),
        .Reset_n(Reset_n),
        .Disp_Data(Disp_Data),
        .SEL(SEL),
        .SEG(SEG)    
    );
    
    initial Clk = 1;
    always#10 Clk = ~Clk;
    
    initial begin
        Reset_n = 0;
        Disp_Data = 20'h15678;
        #201;
        Reset_n = 1;
        #20_000_000; 
        $stop;
     end
     
endmodule
