`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.01.2026 02:14:13
// Design Name: 
// Module Name: seq_detect_11011_tb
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


module seq_detect_11011_tb();
reg in;
reg clk;
reg rst;
wire out;
seq_detect_11011 dut (
.in(in),
.clk(clk),
.rst(rst),
.out(out)
    );
always #5 clk = ~clk;
initial
begin
clk = 0;
in  = 0;
rst = 1;
#10 rst = 0;
#10 in = 1;
#10 in = 1;
#10 in = 0;
#10 in = 1;
#10 in = 1;
#10 in = 0;
#10 in = 1;
#10 in = 1;
#10 in = 0;
#10 in = 1;
#10 in = 1;
#10 in = 0;
#10 in = 1;
#10 in = 0;
#20 $stop;
end
endmodule
