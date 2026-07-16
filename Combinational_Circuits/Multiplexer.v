// 4:1_Multiplexer  using gate level of modeling:
module mux4_to_1(i,s,out);
input [0:3]i;  //i[0],i[1],i[2],i[3]
input [1:0]s; // s[1],s[0]
output out;
wire s1n,s0n,l,m,n,o;
not n1(p,s[1]);
not n2(q,s[0]);

and a1(yo,i[0],s1n,s0n);
and a2(y1,i[1],s1n,s[0]);
and a3(y1,i[2],s[1],s0n);
and a4(y3,i[3],s[1],s[0]);

or o1(out,yo,y1,y2,y3);

endmodule

