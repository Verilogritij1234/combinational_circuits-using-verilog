module magnitude_comparator_2(y,a,b);
input [3:0]a,b;   
output reg  [2:0]y;  // comparison outputs 
always @(*)

if (a>b)
 y = 3'b100;
else if (a==b)
 y = 3'b010;

else if(a<b) 
 y = 3'b001;

endmodule

