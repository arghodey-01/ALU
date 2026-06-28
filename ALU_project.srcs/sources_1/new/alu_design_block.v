`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.06.2026 20:35:49
// Design Name: 
// Module Name: alu_design_block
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


module alu_design_block(
input [2:0]a,b,
input [2:0] sel,  
output reg [3:0]y,w,c,x,
output reg s,d,e,r,f
 );
 
always @(*) begin 
case ( sel ) 

3'b010 : w = a + b ;
3'b011 : c = a - b ;
3'b100 : y = a & b ;
3'b101 : y = a ^ b ;
3'b110 : y = ~a^ b ;
3'b111 : y = ~a | b ;
endcase 
end 

always @(*) begin 
if ( w > 3'b111 )// any carry is there or not  
s = 1 ; 
else 
s = 0; 
if ( c == 3'b000 ) //finding 0 
d = 1; 
else 
d = 0 ; 
if ( c[3] == 1'b1 )//negetive of a number 
e = 1 ; 
else 
e = 0 ; 

if ( a[2] == b[2] && w[2] != a[2] ) // for the addition comparing the msb 
r = 1; 
else 
r = 0 ; 

// for subtraction 
if (a[2] != b[2] && c[2] != a[2] ) 
f = 1; 
else 
f = 0; 

end 
endmodule
