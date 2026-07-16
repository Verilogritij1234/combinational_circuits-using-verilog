
module stimulus;
reg a,b;
wire y;
magnitude_comparator uut(.a(a),.b(b),.y(y));
initial begin
    $monitor($time,"a = %b,b=%b,y=%b",a,b,y);
    #5 a = 1'b0; b = 1'b0;
    #5 a = 1'b0; b = 1'b1;
    #5  a = 1'b1; b = 1'b0;
    #5  a = 1'b1; b = 1'b1;
    #5  $finish;
end
endmodule 

// iverilog -o 4_bit_magnitude_comp_tb.out 4_bit_magnitude_comp.v 4_bit_magnitude_comp_tb.v
// vvp 4_bit_magnitude_comp_tb.out

