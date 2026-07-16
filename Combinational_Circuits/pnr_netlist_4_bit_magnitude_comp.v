module magnitude_comparator (y,
    a,
    b);
 output y;
 input a;
 input b;

 wire _2_;

 sky130_fd_sc_hd__and2_0 _3_ (.A(b),
    .B(a),
    .X(_2_));
 assign y = _2_;
endmodule
