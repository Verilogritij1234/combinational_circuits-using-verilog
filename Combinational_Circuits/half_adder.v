// verilog code (half adder using XOR gate):

module half_adder(A,B,S,C);   // starting of the verilog code 
input A,B;  // declaration of the input ports
output S,C;  // declaration of the output ports
xor x1(S,A,B);  // xor gate labeled as x1
and a1(C,A,B);  // and gate labeled as a1
endmodule     // end of the module 