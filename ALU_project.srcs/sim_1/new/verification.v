`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.06.2026 22:19:53
// Design Name: 
// Module Name: verification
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


module verification;
reg [2:0] a,b,sel;
wire [2:0] y,w,c,x; 
wire s,d,e,r;

alu_design_block uut ( 
.a(a), 
.b(b),
.sel(sel), 
.y(y), 
.w(w), 
.x(x),
.c(c), 
.s(s), 
.d(d), 
.e(e), 
.f(f),
.r(r)
); 

initial begin  

$monitor( "$time , a = %b  b = %b   y = %b  w = %b  c = %b  x = %b  s = %b d = %b e = %b r = %b sel = %b f =%b " , a,b,y,w,c,x,s,d,r,e,f,sel );
a = 3'b000; b = 3'b000; sel = 3'b010; #10 
a = 3'b001; b = 3'b000; sel = 3'b010; #10 
a = 3'b011; b = 3'b001; sel = 3'b010; #10 
a = 3'b111; b = 3'b010; sel = 3'b010; #10 
a = 3'b111; b = 3'b000; sel = 3'b010; #10
a = 3'b000; b = 3'b111; sel = 3'b010; #10 

$finish ; 
end 

endmodule
