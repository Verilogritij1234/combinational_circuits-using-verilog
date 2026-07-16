
module stimulus;
parameter CMP_WIDTH = 4;
reg [(CMP_WIDTH-1):0]a;
reg  [(CMP_WIDTH-1):0]b;
wire greater,equal,smaller;

nbit_comparator uut(greater,equal,smaller,a,b);

initial begin
    $dumpfile("dump_nbit_comparator.vcd");
$dumpvars(0, stimulus);

    $monitor($time,"greater = %b, equal = %b, smaller = %b ,  a= %b,   b =%b",greater,equal,smaller,a,b);
      a = 4'b1010; b = 4'b1001;    // greater
    #5  a = 4'b1110; b = 4'b1111;  // smaller
    #5  a = 4'b0000; b = 4'b0000;  // equal
    #5  a = 4'b1000; b = 4'b1100;   // smaller
    #5  a = 4'b0110; b = 4'b1110;  //  smaller
    #5  a = 4'b1110; b = 4'b1110;  //  equal
    #10 $finish;

end
endmodule 

// iverilog -o nbit_comparator_tb.out nbit_comparator.v nbit_comparator_tb.v
// vvp nbit_comparator_tb.out


