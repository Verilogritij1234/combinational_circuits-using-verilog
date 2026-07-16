// 2:1 Multiplexer using BEHAVIORAL MODELING 
module 2_to_1_mux(a,b,s,y);
input a,b,s;
output reg y;
always @(a,b,s)
begin
if(s)
y = a;
else
y = b;
end
endmodule

