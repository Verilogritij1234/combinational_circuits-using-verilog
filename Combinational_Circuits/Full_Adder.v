// 4-bit Full Adder 
module fulladd(sum,c_out,a,b,c_in);
input a,b;
input c_in;
output sum;
output  c_out;
wire s1,s2,c1;
and a1(c1,a,b); //   FIRST half adder 
xor x1(s1,a,b);  //  FIRST half adder 

xor x2(sum,s1,c_in);  //SECOND  half adder 
and a2(s2,s1,c_in);  // SECOND  half adder

or x3(c_out,s2,c1);

endmodule

