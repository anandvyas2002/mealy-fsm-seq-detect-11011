`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.01.2026 01:22:39
// Design Name: 
// Module Name: seq_detect_11011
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


module seq_detect_11011(
    input in,clk,rst,
    output reg out
    );
    parameter s0 = 3'b000, s1 = 3'b001, s2 = 3'b010, s3 = 3'b011, s4 = 3'b100;
    reg [2:0] cs,ns;
    always@(posedge clk)
    begin
    if (rst)
    begin
    cs=s0;
    ns=s0;
    end        
    else
    begin
    cs=ns;
    end
    case(cs)
    s0: if (in==0)
    begin
    out=0;
    ns=s0;
    end
    else
    begin
    out=0;
    ns=s1;
    end
    s1: if (in==0)
    begin
    out=0;
    ns=s0;
    end
    else
    begin
    out=0;
    ns=s2;
    end
    s2: if (in==0)
    begin
    out=0;
    ns=s3;
    end
    else
    begin
    out=0;
    ns=s2;
    end
    s3: if (in==0)
    begin
    out=0;
    ns=s0;
    end
    else
    begin
    out=0;
    ns=s4;
    end
    s4: if (in==0)
    begin
    out=0;
    ns=s0;
    end
    else
    begin
    out=1;
    ns=s2;
    end
    endcase
    end      
endmodule