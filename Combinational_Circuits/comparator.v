module magnitude_comparator(A_gt_B,A_lt_B,A_eq_B,A,B);
input  [3:0]A,B;   // 4-bit inputs 

output  A_gt_B,A_lt_B, A_eq_B;  // comparison outputs 

assign A_gt_B = (A>B);
assign A_eq_B = (A==B);
assign  A_lt_B = (A<B); 

endmodule 


read_lef /mnt/c/Users/ritiz/Downloads/OpenROAD-master/OpenROAD-master/src/odb/test/data/sky130hd/sky130hd_multi_patterned.tlef
read_lef /mnt/c/Users/ritiz/Downloads/OpenROAD-master/OpenROAD-master/test/sky130hd/sky130_fd_sc_hd.lef
read_liberty /mnt/c/Users/ritiz/Downloads/OpenROAD-master/OpenROAD-master/test/sky130hd/sky130_fd_sc_hd__tt_025C_1v80.lib
read_verilog netlist_sky_comparator.v
link_design magnitude_comparator

initialize_floorplan -die_area "0 0 1000 1000" \
                     -core_area "10 10 990 990" \
                     -site unithd

make_tracks li1  -x_offset 0.23 -x_pitch 0.46 -y_offset 0.17 -y_pitch 0.34
make_tracks met1 -x_offset 0.17 -x_pitch 0.34 -y_offset 0.17 -y_pitch 0.34
make_tracks met2 -x_offset 0.23 -x_pitch 0.46 -y_offset 0.23 -y_pitch 0.46
make_tracks met3 -x_offset 0.34 -x_pitch 0.68 -y_offset 0.34 -y_pitch 0.68
make_tracks met4 -x_offset 0.46 -x_pitch 0.92 -y_offset 0.46 -y_pitch 0.92
make_tracks met5 -x_offset 1.70 -x_pitch 3.40 -y_offset 1.70 -y_pitch 3.40

place_pins -hor_layers {met1} -ver_layers {met2}
global_placement
detailed_placement
global_route
detailed_route

write_def comparator.def
write_verilog comparator_pnr_netlist.v


