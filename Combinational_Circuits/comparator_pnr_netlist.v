module magnitude_comparator (A_eq_B,
    A_gt_B,
    A_lt_B,
    A,
    B);
 output A_eq_B;
 output A_gt_B;
 output A_lt_B;
 input [3:0] A;
 input [3:0] B;

 wire _19_;
 wire _20_;
 wire _21_;
 wire _26_;
 wire _27_;
 wire _28_;
 wire _29_;
 wire _30_;
 wire _31_;
 wire _32_;
 wire _33_;
 wire _34_;
 wire _35_;
 wire _36_;

 sky130_fd_sc_hd__clkinv_1 _37_ (.A(A[1]),
    .Y(_26_));
 sky130_fd_sc_hd__clkinv_1 _38_ (.A(B[0]),
    .Y(_27_));
 sky130_fd_sc_hd__nand2b_1 _39_ (.A_N(A[3]),
    .B(B[3]),
    .Y(_28_));
 sky130_fd_sc_hd__nand2b_1 _40_ (.A_N(B[3]),
    .B(A[3]),
    .Y(_29_));
 sky130_fd_sc_hd__xnor2_1 _41_ (.A(B[2]),
    .B(A[2]),
    .Y(_30_));
 sky130_fd_sc_hd__nand3_1 _42_ (.A(_28_),
    .B(_29_),
    .C(_30_),
    .Y(_31_));
 sky130_fd_sc_hd__o22ai_1 _43_ (.A1(B[1]),
    .A2(_26_),
    .B1(A[0]),
    .B2(_27_),
    .Y(_32_));
 sky130_fd_sc_hd__a211oi_1 _44_ (.A1(B[1]),
    .A2(_26_),
    .B1(_31_),
    .C1(_32_),
    .Y(_33_));
 sky130_fd_sc_hd__nand3b_1 _45_ (.A_N(B[2]),
    .B(A[2]),
    .C(_28_),
    .Y(_34_));
 sky130_fd_sc_hd__o311ai_0 _46_ (.A1(B[1]),
    .A2(_26_),
    .A3(_31_),
    .B1(_34_),
    .C1(_29_),
    .Y(_35_));
 sky130_fd_sc_hd__nor2_1 _47_ (.A(_33_),
    .B(_35_),
    .Y(_21_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _48_ (.A(A[0]),
    .SLEEP(B[0]),
    .X(_36_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _49_ (.A(_33_),
    .SLEEP(_36_),
    .X(_19_));
 sky130_fd_sc_hd__mux2_1 _50_ (.A0(_35_),
    .A1(_36_),
    .S(_33_),
    .X(_20_));
 assign A_eq_B = _19_;
 assign A_gt_B = _20_;
 assign A_lt_B = _21_;
endmodule
