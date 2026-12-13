//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
//Date        : Tue Nov 24 16:24:26 2026
//Host        : JIM-LENOVO running 64-bit major release  (build 9200)
//Command     : generate_target part_d.bd
//Design      : part_d
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module bcd_adder_ones_imp_15P7CNG
   (a0,
    a1,
    a2,
    a3,
    b0,
    b1,
    b2,
    b3,
    cin,
    const0,
    const1,
    cout,
    s0,
    s1,
    s2,
    s3);
  input a0;
  input a1;
  input a2;
  input a3;
  input b0;
  input b1;
  input b2;
  input b3;
  input cin;
  input const0;
  input const1;
  output cout;
  output s0;
  output s1;
  output s2;
  output s3;

  wire a0_1;
  wire a1_1;
  wire a2_1;
  wire a3_1;
  wire b0_1;
  wire b1_1;
  wire b2_1;
  wire b3_1;
  wire cin_1;
  wire const0_1;
  wire const1_1;
  wire inv_cout_y;
  wire mux0_and0_y;
  wire mux0_and1_y;
  wire mux0_or_y;
  wire mux1_and0_y;
  wire mux1_and1_y;
  wire mux1_or_y;
  wire mux2_and0_y;
  wire mux2_and1_y;
  wire mux2_or_y;
  wire mux3_and0_y;
  wire mux3_and1_y;
  wire mux3_or_y;
  wire or2_cout_y;
  wire rca_add_cout;
  wire rca_add_s0;
  wire rca_add_s1;
  wire rca_add_s2;
  wire rca_add_s3;
  wire rca_plus6_cout;
  wire rca_plus6_s0;
  wire rca_plus6_s1;
  wire rca_plus6_s2;
  wire rca_plus6_s3;

  assign a0_1 = a0;
  assign a1_1 = a1;
  assign a2_1 = a2;
  assign a3_1 = a3;
  assign b0_1 = b0;
  assign b1_1 = b1;
  assign b2_1 = b2;
  assign b3_1 = b3;
  assign cin_1 = cin;
  assign const0_1 = const0;
  assign const1_1 = const1;
  assign cout = or2_cout_y;
  assign s0 = mux0_or_y;
  assign s1 = mux1_or_y;
  assign s2 = mux2_or_y;
  assign s3 = mux3_or_y;
  part_d_inv_cout_0 inv_cout
       (.a(or2_cout_y),
        .y(inv_cout_y));
  part_d_mux0_and0_0 mux0_and0
       (.a(inv_cout_y),
        .b(rca_add_s0),
        .y(mux0_and0_y));
  part_d_mux0_and1_0 mux0_and1
       (.a(or2_cout_y),
        .b(rca_plus6_s0),
        .y(mux0_and1_y));
  part_d_mux0_or_0 mux0_or
       (.a(mux0_and0_y),
        .b(mux0_and1_y),
        .y(mux0_or_y));
  part_d_mux1_and0_0 mux1_and0
       (.a(inv_cout_y),
        .b(rca_add_s1),
        .y(mux1_and0_y));
  part_d_mux1_and1_0 mux1_and1
       (.a(or2_cout_y),
        .b(rca_plus6_s1),
        .y(mux1_and1_y));
  part_d_mux1_or_0 mux1_or
       (.a(mux1_and0_y),
        .b(mux1_and1_y),
        .y(mux1_or_y));
  part_d_mux2_and0_0 mux2_and0
       (.a(inv_cout_y),
        .b(rca_add_s2),
        .y(mux2_and0_y));
  part_d_mux2_and1_0 mux2_and1
       (.a(or2_cout_y),
        .b(rca_plus6_s2),
        .y(mux2_and1_y));
  part_d_mux2_or_0 mux2_or
       (.a(mux2_and0_y),
        .b(mux2_and1_y),
        .y(mux2_or_y));
  part_d_mux3_and0_0 mux3_and0
       (.a(inv_cout_y),
        .b(rca_add_s3),
        .y(mux3_and0_y));
  part_d_mux3_and1_0 mux3_and1
       (.a(or2_cout_y),
        .b(rca_plus6_s3),
        .y(mux3_and1_y));
  part_d_mux3_or_0 mux3_or
       (.a(mux3_and0_y),
        .b(mux3_and1_y),
        .y(mux3_or_y));
  part_d_or2_cout_0 or2_cout
       (.a(rca_add_cout),
        .b(rca_plus6_cout),
        .y(or2_cout_y));
  rca_add_imp_FS5ZZY rca_add
       (.a0(a0_1),
        .a1(a1_1),
        .a2(a2_1),
        .a3(a3_1),
        .b0(b0_1),
        .b1(b1_1),
        .b2(b2_1),
        .b3(b3_1),
        .cin(cin_1),
        .cout(rca_add_cout),
        .s0(rca_add_s0),
        .s1(rca_add_s1),
        .s2(rca_add_s2),
        .s3(rca_add_s3));
  rca_plus6_imp_1C4I3PC rca_plus6
       (.a0(rca_add_s0),
        .a1(rca_add_s1),
        .a2(rca_add_s2),
        .a3(rca_add_s3),
        .b0(const0_1),
        .b1(const1_1),
        .b2(const1_1),
        .b3(const0_1),
        .cin(const0_1),
        .cout(rca_plus6_cout),
        .s0(rca_plus6_s0),
        .s1(rca_plus6_s1),
        .s2(rca_plus6_s2),
        .s3(rca_plus6_s3));
endmodule

module bcd_adder_tens_imp_15ON0WO
   (a0,
    a1,
    a2,
    a3,
    b0,
    b1,
    b2,
    b3,
    cin,
    const0,
    const1,
    cout,
    s0,
    s1,
    s2,
    s3);
  input a0;
  input a1;
  input a2;
  input a3;
  input b0;
  input b1;
  input b2;
  input b3;
  input cin;
  input const0;
  input const1;
  output cout;
  output s0;
  output s1;
  output s2;
  output s3;

  wire a0_1;
  wire a1_1;
  wire a2_1;
  wire a3_1;
  wire b0_1;
  wire b1_1;
  wire b2_1;
  wire b3_1;
  wire cin_1;
  wire const0_1;
  wire const1_1;
  wire inv_cout_y;
  wire mux0_and0_y;
  wire mux0_and1_y;
  wire mux0_or_y;
  wire mux1_and0_y;
  wire mux1_and1_y;
  wire mux1_or_y;
  wire mux2_and0_y;
  wire mux2_and1_y;
  wire mux2_or_y;
  wire mux3_and0_y;
  wire mux3_and1_y;
  wire mux3_or_y;
  wire or2_cout_y;
  wire rca_add_cout;
  wire rca_add_s0;
  wire rca_add_s1;
  wire rca_add_s2;
  wire rca_add_s3;
  wire rca_plus6_cout;
  wire rca_plus6_s0;
  wire rca_plus6_s1;
  wire rca_plus6_s2;
  wire rca_plus6_s3;

  assign a0_1 = a0;
  assign a1_1 = a1;
  assign a2_1 = a2;
  assign a3_1 = a3;
  assign b0_1 = b0;
  assign b1_1 = b1;
  assign b2_1 = b2;
  assign b3_1 = b3;
  assign cin_1 = cin;
  assign const0_1 = const0;
  assign const1_1 = const1;
  assign cout = or2_cout_y;
  assign s0 = mux0_or_y;
  assign s1 = mux1_or_y;
  assign s2 = mux2_or_y;
  assign s3 = mux3_or_y;
  part_d_inv_cout_1 inv_cout
       (.a(or2_cout_y),
        .y(inv_cout_y));
  part_d_mux0_and0_1 mux0_and0
       (.a(inv_cout_y),
        .b(rca_add_s0),
        .y(mux0_and0_y));
  part_d_mux0_and1_1 mux0_and1
       (.a(or2_cout_y),
        .b(rca_plus6_s0),
        .y(mux0_and1_y));
  part_d_mux0_or_1 mux0_or
       (.a(mux0_and0_y),
        .b(mux0_and1_y),
        .y(mux0_or_y));
  part_d_mux1_and0_1 mux1_and0
       (.a(inv_cout_y),
        .b(rca_add_s1),
        .y(mux1_and0_y));
  part_d_mux1_and1_1 mux1_and1
       (.a(or2_cout_y),
        .b(rca_plus6_s1),
        .y(mux1_and1_y));
  part_d_mux1_or_1 mux1_or
       (.a(mux1_and0_y),
        .b(mux1_and1_y),
        .y(mux1_or_y));
  part_d_mux2_and0_1 mux2_and0
       (.a(inv_cout_y),
        .b(rca_add_s2),
        .y(mux2_and0_y));
  part_d_mux2_and1_1 mux2_and1
       (.a(or2_cout_y),
        .b(rca_plus6_s2),
        .y(mux2_and1_y));
  part_d_mux2_or_1 mux2_or
       (.a(mux2_and0_y),
        .b(mux2_and1_y),
        .y(mux2_or_y));
  part_d_mux3_and0_1 mux3_and0
       (.a(inv_cout_y),
        .b(rca_add_s3),
        .y(mux3_and0_y));
  part_d_mux3_and1_1 mux3_and1
       (.a(or2_cout_y),
        .b(rca_plus6_s3),
        .y(mux3_and1_y));
  part_d_mux3_or_1 mux3_or
       (.a(mux3_and0_y),
        .b(mux3_and1_y),
        .y(mux3_or_y));
  part_d_or2_cout_1 or2_cout
       (.a(rca_add_cout),
        .b(rca_plus6_cout),
        .y(or2_cout_y));
  rca_add_imp_1BMAI7 rca_add
       (.a0(a0_1),
        .a1(a1_1),
        .a2(a2_1),
        .a3(a3_1),
        .b0(b0_1),
        .b1(b1_1),
        .b2(b2_1),
        .b3(b3_1),
        .cin(cin_1),
        .cout(rca_add_cout),
        .s0(rca_add_s0),
        .s1(rca_add_s1),
        .s2(rca_add_s2),
        .s3(rca_add_s3));
  rca_plus6_imp_BCK8DB rca_plus6
       (.a0(rca_add_s0),
        .a1(rca_add_s1),
        .a2(rca_add_s2),
        .a3(rca_add_s3),
        .b0(const0_1),
        .b1(const1_1),
        .b2(const1_1),
        .b3(const0_1),
        .cin(const0_1),
        .cout(rca_plus6_cout),
        .s0(rca_plus6_s0),
        .s1(rca_plus6_s1),
        .s2(rca_plus6_s2),
        .s3(rca_plus6_s3));
endmodule

module const_gen_imp_U3WLMM
   (const0,
    const1,
    in_ref);
  output const0;
  output const1;
  input in_ref;

  wire and2_const0_y;
  wire in_ref_1;
  wire inv_ref_y;
  wire or2_const1_y;

  assign const0 = and2_const0_y;
  assign const1 = or2_const1_y;
  assign in_ref_1 = in_ref;
  part_d_and2_const0_0 and2_const0
       (.a(in_ref_1),
        .b(inv_ref_y),
        .y(and2_const0_y));
  part_d_inv_ref_0 inv_ref
       (.a(in_ref_1),
        .y(inv_ref_y));
  part_d_or2_const1_0 or2_const1
       (.a(in_ref_1),
        .b(inv_ref_y),
        .y(or2_const1_y));
endmodule

(* CORE_GENERATION_INFO = "part_d,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=part_d,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=172,numReposBlks=163,numNonXlnxBlks=0,numHierBlks=9,maxHierDepth=2,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=Global}" *) (* HW_HANDOFF = "part_d.hwdef" *) 
module part_d
   (d0_0,
    d0_1,
    d0_2,
    d0_3,
    d0_4,
    d0_5,
    d0_6,
    d1_0,
    d1_1,
    d1_2,
    d1_3,
    d1_4,
    d1_5,
    d1_6,
    led_hundred,
    seg_d0,
    seg_d1,
    sw0,
    sw1,
    sw10,
    sw11,
    sw12,
    sw13,
    sw14,
    sw15,
    sw2,
    sw3,
    sw4,
    sw5,
    sw6,
    sw7,
    sw8,
    sw9);
  output d0_0;
  output d0_1;
  output d0_2;
  output d0_3;
  output d0_4;
  output d0_5;
  output d0_6;
  output d1_0;
  output d1_1;
  output d1_2;
  output d1_3;
  output d1_4;
  output d1_5;
  output d1_6;
  output led_hundred;
  output seg_d0;
  output seg_d1;
  input sw0;
  input sw1;
  input sw10;
  input sw11;
  input sw12;
  input sw13;
  input sw14;
  input sw15;
  input sw2;
  input sw3;
  input sw4;
  input sw5;
  input sw6;
  input sw7;
  input sw8;
  input sw9;

  wire bcd_adder_ones_cout;
  wire bcd_adder_ones_s0;
  wire bcd_adder_ones_s1;
  wire bcd_adder_ones_s2;
  wire bcd_adder_ones_s3;
  wire bcd_adder_tens_cout;
  wire bcd_adder_tens_s0;
  wire bcd_adder_tens_s1;
  wire bcd_adder_tens_s2;
  wire bcd_adder_tens_s3;
  wire const_gen_const0;
  wire const_gen_const1;
  wire seg7_dec_ones_seg0;
  wire seg7_dec_ones_seg1;
  wire seg7_dec_ones_seg2;
  wire seg7_dec_ones_seg3;
  wire seg7_dec_ones_seg4;
  wire seg7_dec_ones_seg5;
  wire seg7_dec_ones_seg6;
  wire seg7_dec_tens_seg0;
  wire seg7_dec_tens_seg1;
  wire seg7_dec_tens_seg2;
  wire seg7_dec_tens_seg3;
  wire seg7_dec_tens_seg4;
  wire seg7_dec_tens_seg5;
  wire seg7_dec_tens_seg6;
  wire sw0_1;
  wire sw10_1;
  wire sw11_1;
  wire sw12_1;
  wire sw13_1;
  wire sw14_1;
  wire sw15_1;
  wire sw1_1;
  wire sw2_1;
  wire sw3_1;
  wire sw4_1;
  wire sw5_1;
  wire sw6_1;
  wire sw7_1;
  wire sw8_1;
  wire sw9_1;

  assign d0_0 = seg7_dec_ones_seg0;
  assign d0_1 = seg7_dec_ones_seg1;
  assign d0_2 = seg7_dec_ones_seg2;
  assign d0_3 = seg7_dec_ones_seg3;
  assign d0_4 = seg7_dec_ones_seg4;
  assign d0_5 = seg7_dec_ones_seg5;
  assign d0_6 = seg7_dec_ones_seg6;
  assign d1_0 = seg7_dec_tens_seg0;
  assign d1_1 = seg7_dec_tens_seg1;
  assign d1_2 = seg7_dec_tens_seg2;
  assign d1_3 = seg7_dec_tens_seg3;
  assign d1_4 = seg7_dec_tens_seg4;
  assign d1_5 = seg7_dec_tens_seg5;
  assign d1_6 = seg7_dec_tens_seg6;
  assign led_hundred = bcd_adder_tens_cout;
  assign seg_d0 = const_gen_const1;
  assign seg_d1 = const_gen_const1;
  assign sw0_1 = sw0;
  assign sw10_1 = sw10;
  assign sw11_1 = sw11;
  assign sw12_1 = sw12;
  assign sw13_1 = sw13;
  assign sw14_1 = sw14;
  assign sw15_1 = sw15;
  assign sw1_1 = sw1;
  assign sw2_1 = sw2;
  assign sw3_1 = sw3;
  assign sw4_1 = sw4;
  assign sw5_1 = sw5;
  assign sw6_1 = sw6;
  assign sw7_1 = sw7;
  assign sw8_1 = sw8;
  assign sw9_1 = sw9;
  bcd_adder_ones_imp_15P7CNG bcd_adder_ones
       (.a0(sw0_1),
        .a1(sw1_1),
        .a2(sw2_1),
        .a3(sw3_1),
        .b0(sw8_1),
        .b1(sw9_1),
        .b2(sw10_1),
        .b3(sw11_1),
        .cin(const_gen_const0),
        .const0(const_gen_const0),
        .const1(const_gen_const1),
        .cout(bcd_adder_ones_cout),
        .s0(bcd_adder_ones_s0),
        .s1(bcd_adder_ones_s1),
        .s2(bcd_adder_ones_s2),
        .s3(bcd_adder_ones_s3));
  bcd_adder_tens_imp_15ON0WO bcd_adder_tens
       (.a0(sw4_1),
        .a1(sw5_1),
        .a2(sw6_1),
        .a3(sw7_1),
        .b0(sw12_1),
        .b1(sw13_1),
        .b2(sw14_1),
        .b3(sw15_1),
        .cin(bcd_adder_ones_cout),
        .const0(const_gen_const0),
        .const1(const_gen_const1),
        .cout(bcd_adder_tens_cout),
        .s0(bcd_adder_tens_s0),
        .s1(bcd_adder_tens_s1),
        .s2(bcd_adder_tens_s2),
        .s3(bcd_adder_tens_s3));
  const_gen_imp_U3WLMM const_gen
       (.const0(const_gen_const0),
        .const1(const_gen_const1),
        .in_ref(sw0_1));
  seg7_dec_ones_imp_1GI65OP seg7_dec_ones
       (.m0(bcd_adder_ones_s0),
        .m1(bcd_adder_ones_s1),
        .m2(bcd_adder_ones_s2),
        .m3(bcd_adder_ones_s3),
        .seg0(seg7_dec_ones_seg0),
        .seg1(seg7_dec_ones_seg1),
        .seg2(seg7_dec_ones_seg2),
        .seg3(seg7_dec_ones_seg3),
        .seg4(seg7_dec_ones_seg4),
        .seg5(seg7_dec_ones_seg5),
        .seg6(seg7_dec_ones_seg6));
  seg7_dec_tens_imp_1GISLB1 seg7_dec_tens
       (.m0(bcd_adder_tens_s0),
        .m1(bcd_adder_tens_s1),
        .m2(bcd_adder_tens_s2),
        .m3(bcd_adder_tens_s3),
        .seg0(seg7_dec_tens_seg0),
        .seg1(seg7_dec_tens_seg1),
        .seg2(seg7_dec_tens_seg2),
        .seg3(seg7_dec_tens_seg3),
        .seg4(seg7_dec_tens_seg4),
        .seg5(seg7_dec_tens_seg5),
        .seg6(seg7_dec_tens_seg6));
endmodule

module rca_add_imp_1BMAI7
   (a0,
    a1,
    a2,
    a3,
    b0,
    b1,
    b2,
    b3,
    cin,
    cout,
    s0,
    s1,
    s2,
    s3);
  input a0;
  input a1;
  input a2;
  input a3;
  input b0;
  input b1;
  input b2;
  input b3;
  input cin;
  output cout;
  output s0;
  output s1;
  output s2;
  output s3;

  wire a0_1;
  wire a1_1;
  wire a2_1;
  wire a3_1;
  wire b0_1;
  wire b1_1;
  wire b2_1;
  wire b3_1;
  wire cin_1;
  wire fa0_and1_y;
  wire fa0_and2_y;
  wire fa0_or_y;
  wire fa0_xor1_y;
  wire fa0_xor2_y;
  wire fa1_and1_y;
  wire fa1_and2_y;
  wire fa1_or_y;
  wire fa1_xor1_y;
  wire fa1_xor2_y;
  wire fa2_and1_y;
  wire fa2_and2_y;
  wire fa2_or_y;
  wire fa2_xor1_y;
  wire fa2_xor2_y;
  wire fa3_and1_y;
  wire fa3_and2_y;
  wire fa3_or_y;
  wire fa3_xor1_y;
  wire fa3_xor2_y;

  assign a0_1 = a0;
  assign a1_1 = a1;
  assign a2_1 = a2;
  assign a3_1 = a3;
  assign b0_1 = b0;
  assign b1_1 = b1;
  assign b2_1 = b2;
  assign b3_1 = b3;
  assign cin_1 = cin;
  assign cout = fa3_or_y;
  assign s0 = fa0_xor2_y;
  assign s1 = fa1_xor2_y;
  assign s2 = fa2_xor2_y;
  assign s3 = fa3_xor2_y;
  part_d_fa0_and1_2 fa0_and1
       (.a(a0_1),
        .b(b0_1),
        .y(fa0_and1_y));
  part_d_fa0_and2_2 fa0_and2
       (.a(fa0_xor1_y),
        .b(cin_1),
        .y(fa0_and2_y));
  part_d_fa0_or_2 fa0_or
       (.a(fa0_and1_y),
        .b(fa0_and2_y),
        .y(fa0_or_y));
  part_d_fa0_xor1_2 fa0_xor1
       (.a(a0_1),
        .b(b0_1),
        .y(fa0_xor1_y));
  part_d_fa0_xor2_2 fa0_xor2
       (.a(fa0_xor1_y),
        .b(cin_1),
        .y(fa0_xor2_y));
  part_d_fa1_and1_2 fa1_and1
       (.a(a1_1),
        .b(b1_1),
        .y(fa1_and1_y));
  part_d_fa1_and2_2 fa1_and2
       (.a(fa1_xor1_y),
        .b(fa0_or_y),
        .y(fa1_and2_y));
  part_d_fa1_or_2 fa1_or
       (.a(fa1_and1_y),
        .b(fa1_and2_y),
        .y(fa1_or_y));
  part_d_fa1_xor1_2 fa1_xor1
       (.a(a1_1),
        .b(b1_1),
        .y(fa1_xor1_y));
  part_d_fa1_xor2_2 fa1_xor2
       (.a(fa1_xor1_y),
        .b(fa0_or_y),
        .y(fa1_xor2_y));
  part_d_fa2_and1_2 fa2_and1
       (.a(a2_1),
        .b(b2_1),
        .y(fa2_and1_y));
  part_d_fa2_and2_2 fa2_and2
       (.a(fa2_xor1_y),
        .b(fa1_or_y),
        .y(fa2_and2_y));
  part_d_fa2_or_2 fa2_or
       (.a(fa2_and1_y),
        .b(fa2_and2_y),
        .y(fa2_or_y));
  part_d_fa2_xor1_2 fa2_xor1
       (.a(a2_1),
        .b(b2_1),
        .y(fa2_xor1_y));
  part_d_fa2_xor2_2 fa2_xor2
       (.a(fa2_xor1_y),
        .b(fa1_or_y),
        .y(fa2_xor2_y));
  part_d_fa3_and1_2 fa3_and1
       (.a(a3_1),
        .b(b3_1),
        .y(fa3_and1_y));
  part_d_fa3_and2_2 fa3_and2
       (.a(fa3_xor1_y),
        .b(fa2_or_y),
        .y(fa3_and2_y));
  part_d_fa3_or_2 fa3_or
       (.a(fa3_and1_y),
        .b(fa3_and2_y),
        .y(fa3_or_y));
  part_d_fa3_xor1_2 fa3_xor1
       (.a(a3_1),
        .b(b3_1),
        .y(fa3_xor1_y));
  part_d_fa3_xor2_2 fa3_xor2
       (.a(fa3_xor1_y),
        .b(fa2_or_y),
        .y(fa3_xor2_y));
endmodule

module rca_add_imp_FS5ZZY
   (a0,
    a1,
    a2,
    a3,
    b0,
    b1,
    b2,
    b3,
    cin,
    cout,
    s0,
    s1,
    s2,
    s3);
  input a0;
  input a1;
  input a2;
  input a3;
  input b0;
  input b1;
  input b2;
  input b3;
  input cin;
  output cout;
  output s0;
  output s1;
  output s2;
  output s3;

  wire a0_1;
  wire a1_1;
  wire a2_1;
  wire a3_1;
  wire b0_1;
  wire b1_1;
  wire b2_1;
  wire b3_1;
  wire cin_1;
  wire fa0_and1_y;
  wire fa0_and2_y;
  wire fa0_or_y;
  wire fa0_xor1_y;
  wire fa0_xor2_y;
  wire fa1_and1_y;
  wire fa1_and2_y;
  wire fa1_or_y;
  wire fa1_xor1_y;
  wire fa1_xor2_y;
  wire fa2_and1_y;
  wire fa2_and2_y;
  wire fa2_or_y;
  wire fa2_xor1_y;
  wire fa2_xor2_y;
  wire fa3_and1_y;
  wire fa3_and2_y;
  wire fa3_or_y;
  wire fa3_xor1_y;
  wire fa3_xor2_y;

  assign a0_1 = a0;
  assign a1_1 = a1;
  assign a2_1 = a2;
  assign a3_1 = a3;
  assign b0_1 = b0;
  assign b1_1 = b1;
  assign b2_1 = b2;
  assign b3_1 = b3;
  assign cin_1 = cin;
  assign cout = fa3_or_y;
  assign s0 = fa0_xor2_y;
  assign s1 = fa1_xor2_y;
  assign s2 = fa2_xor2_y;
  assign s3 = fa3_xor2_y;
  part_d_fa0_and1_0 fa0_and1
       (.a(a0_1),
        .b(b0_1),
        .y(fa0_and1_y));
  part_d_fa0_and2_0 fa0_and2
       (.a(fa0_xor1_y),
        .b(cin_1),
        .y(fa0_and2_y));
  part_d_fa0_or_0 fa0_or
       (.a(fa0_and1_y),
        .b(fa0_and2_y),
        .y(fa0_or_y));
  part_d_fa0_xor1_0 fa0_xor1
       (.a(a0_1),
        .b(b0_1),
        .y(fa0_xor1_y));
  part_d_fa0_xor2_0 fa0_xor2
       (.a(fa0_xor1_y),
        .b(cin_1),
        .y(fa0_xor2_y));
  part_d_fa1_and1_0 fa1_and1
       (.a(a1_1),
        .b(b1_1),
        .y(fa1_and1_y));
  part_d_fa1_and2_0 fa1_and2
       (.a(fa1_xor1_y),
        .b(fa0_or_y),
        .y(fa1_and2_y));
  part_d_fa1_or_0 fa1_or
       (.a(fa1_and1_y),
        .b(fa1_and2_y),
        .y(fa1_or_y));
  part_d_fa1_xor1_0 fa1_xor1
       (.a(a1_1),
        .b(b1_1),
        .y(fa1_xor1_y));
  part_d_fa1_xor2_0 fa1_xor2
       (.a(fa1_xor1_y),
        .b(fa0_or_y),
        .y(fa1_xor2_y));
  part_d_fa2_and1_0 fa2_and1
       (.a(a2_1),
        .b(b2_1),
        .y(fa2_and1_y));
  part_d_fa2_and2_0 fa2_and2
       (.a(fa2_xor1_y),
        .b(fa1_or_y),
        .y(fa2_and2_y));
  part_d_fa2_or_0 fa2_or
       (.a(fa2_and1_y),
        .b(fa2_and2_y),
        .y(fa2_or_y));
  part_d_fa2_xor1_0 fa2_xor1
       (.a(a2_1),
        .b(b2_1),
        .y(fa2_xor1_y));
  part_d_fa2_xor2_0 fa2_xor2
       (.a(fa2_xor1_y),
        .b(fa1_or_y),
        .y(fa2_xor2_y));
  part_d_fa3_and1_0 fa3_and1
       (.a(a3_1),
        .b(b3_1),
        .y(fa3_and1_y));
  part_d_fa3_and2_0 fa3_and2
       (.a(fa3_xor1_y),
        .b(fa2_or_y),
        .y(fa3_and2_y));
  part_d_fa3_or_0 fa3_or
       (.a(fa3_and1_y),
        .b(fa3_and2_y),
        .y(fa3_or_y));
  part_d_fa3_xor1_0 fa3_xor1
       (.a(a3_1),
        .b(b3_1),
        .y(fa3_xor1_y));
  part_d_fa3_xor2_0 fa3_xor2
       (.a(fa3_xor1_y),
        .b(fa2_or_y),
        .y(fa3_xor2_y));
endmodule

module rca_plus6_imp_1C4I3PC
   (a0,
    a1,
    a2,
    a3,
    b0,
    b1,
    b2,
    b3,
    cin,
    cout,
    s0,
    s1,
    s2,
    s3);
  input a0;
  input a1;
  input a2;
  input a3;
  input b0;
  input b1;
  input b2;
  input b3;
  input cin;
  output cout;
  output s0;
  output s1;
  output s2;
  output s3;

  wire a0_1;
  wire a1_1;
  wire a2_1;
  wire a3_1;
  wire b0_1;
  wire b1_1;
  wire b2_1;
  wire b3_1;
  wire cin_1;
  wire fa0_and1_y;
  wire fa0_and2_y;
  wire fa0_or_y;
  wire fa0_xor1_y;
  wire fa0_xor2_y;
  wire fa1_and1_y;
  wire fa1_and2_y;
  wire fa1_or_y;
  wire fa1_xor1_y;
  wire fa1_xor2_y;
  wire fa2_and1_y;
  wire fa2_and2_y;
  wire fa2_or_y;
  wire fa2_xor1_y;
  wire fa2_xor2_y;
  wire fa3_and1_y;
  wire fa3_and2_y;
  wire fa3_or_y;
  wire fa3_xor1_y;
  wire fa3_xor2_y;

  assign a0_1 = a0;
  assign a1_1 = a1;
  assign a2_1 = a2;
  assign a3_1 = a3;
  assign b0_1 = b0;
  assign b1_1 = b1;
  assign b2_1 = b2;
  assign b3_1 = b3;
  assign cin_1 = cin;
  assign cout = fa3_or_y;
  assign s0 = fa0_xor2_y;
  assign s1 = fa1_xor2_y;
  assign s2 = fa2_xor2_y;
  assign s3 = fa3_xor2_y;
  part_d_fa0_and1_1 fa0_and1
       (.a(a0_1),
        .b(b0_1),
        .y(fa0_and1_y));
  part_d_fa0_and2_1 fa0_and2
       (.a(fa0_xor1_y),
        .b(cin_1),
        .y(fa0_and2_y));
  part_d_fa0_or_1 fa0_or
       (.a(fa0_and1_y),
        .b(fa0_and2_y),
        .y(fa0_or_y));
  part_d_fa0_xor1_1 fa0_xor1
       (.a(a0_1),
        .b(b0_1),
        .y(fa0_xor1_y));
  part_d_fa0_xor2_1 fa0_xor2
       (.a(fa0_xor1_y),
        .b(cin_1),
        .y(fa0_xor2_y));
  part_d_fa1_and1_1 fa1_and1
       (.a(a1_1),
        .b(b1_1),
        .y(fa1_and1_y));
  part_d_fa1_and2_1 fa1_and2
       (.a(fa1_xor1_y),
        .b(fa0_or_y),
        .y(fa1_and2_y));
  part_d_fa1_or_1 fa1_or
       (.a(fa1_and1_y),
        .b(fa1_and2_y),
        .y(fa1_or_y));
  part_d_fa1_xor1_1 fa1_xor1
       (.a(a1_1),
        .b(b1_1),
        .y(fa1_xor1_y));
  part_d_fa1_xor2_1 fa1_xor2
       (.a(fa1_xor1_y),
        .b(fa0_or_y),
        .y(fa1_xor2_y));
  part_d_fa2_and1_1 fa2_and1
       (.a(a2_1),
        .b(b2_1),
        .y(fa2_and1_y));
  part_d_fa2_and2_1 fa2_and2
       (.a(fa2_xor1_y),
        .b(fa1_or_y),
        .y(fa2_and2_y));
  part_d_fa2_or_1 fa2_or
       (.a(fa2_and1_y),
        .b(fa2_and2_y),
        .y(fa2_or_y));
  part_d_fa2_xor1_1 fa2_xor1
       (.a(a2_1),
        .b(b2_1),
        .y(fa2_xor1_y));
  part_d_fa2_xor2_1 fa2_xor2
       (.a(fa2_xor1_y),
        .b(fa1_or_y),
        .y(fa2_xor2_y));
  part_d_fa3_and1_1 fa3_and1
       (.a(a3_1),
        .b(b3_1),
        .y(fa3_and1_y));
  part_d_fa3_and2_1 fa3_and2
       (.a(fa3_xor1_y),
        .b(fa2_or_y),
        .y(fa3_and2_y));
  part_d_fa3_or_1 fa3_or
       (.a(fa3_and1_y),
        .b(fa3_and2_y),
        .y(fa3_or_y));
  part_d_fa3_xor1_1 fa3_xor1
       (.a(a3_1),
        .b(b3_1),
        .y(fa3_xor1_y));
  part_d_fa3_xor2_1 fa3_xor2
       (.a(fa3_xor1_y),
        .b(fa2_or_y),
        .y(fa3_xor2_y));
endmodule

module rca_plus6_imp_BCK8DB
   (a0,
    a1,
    a2,
    a3,
    b0,
    b1,
    b2,
    b3,
    cin,
    cout,
    s0,
    s1,
    s2,
    s3);
  input a0;
  input a1;
  input a2;
  input a3;
  input b0;
  input b1;
  input b2;
  input b3;
  input cin;
  output cout;
  output s0;
  output s1;
  output s2;
  output s3;

  wire a0_1;
  wire a1_1;
  wire a2_1;
  wire a3_1;
  wire b0_1;
  wire b1_1;
  wire b2_1;
  wire b3_1;
  wire cin_1;
  wire fa0_and1_y;
  wire fa0_and2_y;
  wire fa0_or_y;
  wire fa0_xor1_y;
  wire fa0_xor2_y;
  wire fa1_and1_y;
  wire fa1_and2_y;
  wire fa1_or_y;
  wire fa1_xor1_y;
  wire fa1_xor2_y;
  wire fa2_and1_y;
  wire fa2_and2_y;
  wire fa2_or_y;
  wire fa2_xor1_y;
  wire fa2_xor2_y;
  wire fa3_and1_y;
  wire fa3_and2_y;
  wire fa3_or_y;
  wire fa3_xor1_y;
  wire fa3_xor2_y;

  assign a0_1 = a0;
  assign a1_1 = a1;
  assign a2_1 = a2;
  assign a3_1 = a3;
  assign b0_1 = b0;
  assign b1_1 = b1;
  assign b2_1 = b2;
  assign b3_1 = b3;
  assign cin_1 = cin;
  assign cout = fa3_or_y;
  assign s0 = fa0_xor2_y;
  assign s1 = fa1_xor2_y;
  assign s2 = fa2_xor2_y;
  assign s3 = fa3_xor2_y;
  part_d_fa0_and1_3 fa0_and1
       (.a(a0_1),
        .b(b0_1),
        .y(fa0_and1_y));
  part_d_fa0_and2_3 fa0_and2
       (.a(fa0_xor1_y),
        .b(cin_1),
        .y(fa0_and2_y));
  part_d_fa0_or_3 fa0_or
       (.a(fa0_and1_y),
        .b(fa0_and2_y),
        .y(fa0_or_y));
  part_d_fa0_xor1_3 fa0_xor1
       (.a(a0_1),
        .b(b0_1),
        .y(fa0_xor1_y));
  part_d_fa0_xor2_3 fa0_xor2
       (.a(fa0_xor1_y),
        .b(cin_1),
        .y(fa0_xor2_y));
  part_d_fa1_and1_3 fa1_and1
       (.a(a1_1),
        .b(b1_1),
        .y(fa1_and1_y));
  part_d_fa1_and2_3 fa1_and2
       (.a(fa1_xor1_y),
        .b(fa0_or_y),
        .y(fa1_and2_y));
  part_d_fa1_or_3 fa1_or
       (.a(fa1_and1_y),
        .b(fa1_and2_y),
        .y(fa1_or_y));
  part_d_fa1_xor1_3 fa1_xor1
       (.a(a1_1),
        .b(b1_1),
        .y(fa1_xor1_y));
  part_d_fa1_xor2_3 fa1_xor2
       (.a(fa1_xor1_y),
        .b(fa0_or_y),
        .y(fa1_xor2_y));
  part_d_fa2_and1_3 fa2_and1
       (.a(a2_1),
        .b(b2_1),
        .y(fa2_and1_y));
  part_d_fa2_and2_3 fa2_and2
       (.a(fa2_xor1_y),
        .b(fa1_or_y),
        .y(fa2_and2_y));
  part_d_fa2_or_3 fa2_or
       (.a(fa2_and1_y),
        .b(fa2_and2_y),
        .y(fa2_or_y));
  part_d_fa2_xor1_3 fa2_xor1
       (.a(a2_1),
        .b(b2_1),
        .y(fa2_xor1_y));
  part_d_fa2_xor2_3 fa2_xor2
       (.a(fa2_xor1_y),
        .b(fa1_or_y),
        .y(fa2_xor2_y));
  part_d_fa3_and1_3 fa3_and1
       (.a(a3_1),
        .b(b3_1),
        .y(fa3_and1_y));
  part_d_fa3_and2_3 fa3_and2
       (.a(fa3_xor1_y),
        .b(fa2_or_y),
        .y(fa3_and2_y));
  part_d_fa3_or_3 fa3_or
       (.a(fa3_and1_y),
        .b(fa3_and2_y),
        .y(fa3_or_y));
  part_d_fa3_xor1_3 fa3_xor1
       (.a(a3_1),
        .b(b3_1),
        .y(fa3_xor1_y));
  part_d_fa3_xor2_3 fa3_xor2
       (.a(fa3_xor1_y),
        .b(fa2_or_y),
        .y(fa3_xor2_y));
endmodule

module seg7_dec_ones_imp_1GI65OP
   (m0,
    m1,
    m2,
    m3,
    seg0,
    seg1,
    seg2,
    seg3,
    seg4,
    seg5,
    seg6);
  input m0;
  input m1;
  input m2;
  input m3;
  output seg0;
  output seg1;
  output seg2;
  output seg3;
  output seg4;
  output seg5;
  output seg6;

  wire and2_0_y;
  wire and2_10_y;
  wire and2_11_y;
  wire and2_12_y;
  wire and2_13_y;
  wire and2_14_y;
  wire and2_1_y;
  wire and2_2_y;
  wire and2_3_y;
  wire and2_4_y;
  wire and2_5_y;
  wire and2_6_y;
  wire and2_7_y;
  wire and2_8_y;
  wire and2_9_y;
  wire and3_0_y;
  wire inv_m0_y;
  wire inv_m1_y;
  wire inv_m2_y;
  wire m0_1;
  wire m1_1;
  wire m2_1;
  wire m3_1;
  wire or2_0_y;
  wire or3_0_y;
  wire or3_1_y;
  wire or4_0_y;
  wire or4_1_y;
  wire or4_2_y;
  wire or5_0_y;

  assign m0_1 = m0;
  assign m1_1 = m1;
  assign m2_1 = m2;
  assign m3_1 = m3;
  assign seg0 = or4_0_y;
  assign seg1 = or3_0_y;
  assign seg2 = or3_1_y;
  assign seg3 = or5_0_y;
  assign seg4 = or2_0_y;
  assign seg5 = or4_1_y;
  assign seg6 = or4_2_y;
  part_d_and2_0_0 and2_0
       (.a(m2_1),
        .b(m0_1),
        .y(and2_0_y));
  part_d_and2_1_0 and2_1
       (.a(inv_m2_y),
        .b(inv_m0_y),
        .y(and2_1_y));
  part_d_and2_10_0 and2_10
       (.a(m2_1),
        .b(inv_m1_y),
        .y(and2_10_y));
  part_d_and2_11_0 and2_11
       (.a(m2_1),
        .b(inv_m0_y),
        .y(and2_11_y));
  part_d_and2_12_0 and2_12
       (.a(inv_m2_y),
        .b(m1_1),
        .y(and2_12_y));
  part_d_and2_13_0 and2_13
       (.a(m2_1),
        .b(inv_m1_y),
        .y(and2_13_y));
  part_d_and2_14_0 and2_14
       (.a(m1_1),
        .b(inv_m0_y),
        .y(and2_14_y));
  part_d_and2_2_0 and2_2
       (.a(inv_m1_y),
        .b(inv_m0_y),
        .y(and2_2_y));
  part_d_and2_3_0 and2_3
       (.a(m1_1),
        .b(m0_1),
        .y(and2_3_y));
  part_d_and2_4_0 and2_4
       (.a(inv_m2_y),
        .b(inv_m0_y),
        .y(and2_4_y));
  part_d_and2_5_0 and2_5
       (.a(inv_m2_y),
        .b(m1_1),
        .y(and2_5_y));
  part_d_and2_6_0 and2_6
       (.a(m1_1),
        .b(inv_m0_y),
        .y(and2_6_y));
  part_d_and2_7_0 and2_7
       (.a(inv_m2_y),
        .b(inv_m0_y),
        .y(and2_7_y));
  part_d_and2_8_0 and2_8
       (.a(m1_1),
        .b(inv_m0_y),
        .y(and2_8_y));
  part_d_and2_9_0 and2_9
       (.a(inv_m1_y),
        .b(inv_m0_y),
        .y(and2_9_y));
  part_d_and3_0_0 and3_0
       (.a(m2_1),
        .b(inv_m1_y),
        .c(m0_1),
        .y(and3_0_y));
  part_d_inv_m0_0 inv_m0
       (.a(m0_1),
        .y(inv_m0_y));
  part_d_inv_m1_0 inv_m1
       (.a(m1_1),
        .y(inv_m1_y));
  part_d_inv_m2_0 inv_m2
       (.a(m2_1),
        .y(inv_m2_y));
  part_d_or2_0_0 or2_0
       (.a(and2_7_y),
        .b(and2_8_y),
        .y(or2_0_y));
  part_d_or3_0_0 or3_0
       (.a(inv_m2_y),
        .b(and2_2_y),
        .c(and2_3_y),
        .y(or3_0_y));
  part_d_or3_1_0 or3_1
       (.a(m2_1),
        .b(inv_m1_y),
        .c(m0_1),
        .y(or3_1_y));
  part_d_or4_0_0 or4_0
       (.a(m3_1),
        .b(m1_1),
        .c(and2_0_y),
        .d(and2_1_y),
        .y(or4_0_y));
  part_d_or4_1_0 or4_1
       (.a(m3_1),
        .b(and2_9_y),
        .c(and2_10_y),
        .d(and2_11_y),
        .y(or4_1_y));
  part_d_or4_2_0 or4_2
       (.a(m3_1),
        .b(and2_12_y),
        .c(and2_13_y),
        .d(and2_14_y),
        .y(or4_2_y));
  part_d_or5_0_0 or5_0
       (.a(m3_1),
        .b(and2_4_y),
        .c(and2_5_y),
        .d(and2_6_y),
        .e(and3_0_y),
        .y(or5_0_y));
endmodule

module seg7_dec_tens_imp_1GISLB1
   (m0,
    m1,
    m2,
    m3,
    seg0,
    seg1,
    seg2,
    seg3,
    seg4,
    seg5,
    seg6);
  input m0;
  input m1;
  input m2;
  input m3;
  output seg0;
  output seg1;
  output seg2;
  output seg3;
  output seg4;
  output seg5;
  output seg6;

  wire and2_0_y;
  wire and2_10_y;
  wire and2_11_y;
  wire and2_12_y;
  wire and2_13_y;
  wire and2_14_y;
  wire and2_1_y;
  wire and2_2_y;
  wire and2_3_y;
  wire and2_4_y;
  wire and2_5_y;
  wire and2_6_y;
  wire and2_7_y;
  wire and2_8_y;
  wire and2_9_y;
  wire and3_0_y;
  wire inv_m0_y;
  wire inv_m1_y;
  wire inv_m2_y;
  wire m0_1;
  wire m1_1;
  wire m2_1;
  wire m3_1;
  wire or2_0_y;
  wire or3_0_y;
  wire or3_1_y;
  wire or4_0_y;
  wire or4_1_y;
  wire or4_2_y;
  wire or5_0_y;

  assign m0_1 = m0;
  assign m1_1 = m1;
  assign m2_1 = m2;
  assign m3_1 = m3;
  assign seg0 = or4_0_y;
  assign seg1 = or3_0_y;
  assign seg2 = or3_1_y;
  assign seg3 = or5_0_y;
  assign seg4 = or2_0_y;
  assign seg5 = or4_1_y;
  assign seg6 = or4_2_y;
  part_d_and2_0_1 and2_0
       (.a(m2_1),
        .b(m0_1),
        .y(and2_0_y));
  part_d_and2_1_1 and2_1
       (.a(inv_m2_y),
        .b(inv_m0_y),
        .y(and2_1_y));
  part_d_and2_10_1 and2_10
       (.a(m2_1),
        .b(inv_m1_y),
        .y(and2_10_y));
  part_d_and2_11_1 and2_11
       (.a(m2_1),
        .b(inv_m0_y),
        .y(and2_11_y));
  part_d_and2_12_1 and2_12
       (.a(inv_m2_y),
        .b(m1_1),
        .y(and2_12_y));
  part_d_and2_13_1 and2_13
       (.a(m2_1),
        .b(inv_m1_y),
        .y(and2_13_y));
  part_d_and2_14_1 and2_14
       (.a(m1_1),
        .b(inv_m0_y),
        .y(and2_14_y));
  part_d_and2_2_1 and2_2
       (.a(inv_m1_y),
        .b(inv_m0_y),
        .y(and2_2_y));
  part_d_and2_3_1 and2_3
       (.a(m1_1),
        .b(m0_1),
        .y(and2_3_y));
  part_d_and2_4_1 and2_4
       (.a(inv_m2_y),
        .b(inv_m0_y),
        .y(and2_4_y));
  part_d_and2_5_1 and2_5
       (.a(inv_m2_y),
        .b(m1_1),
        .y(and2_5_y));
  part_d_and2_6_1 and2_6
       (.a(m1_1),
        .b(inv_m0_y),
        .y(and2_6_y));
  part_d_and2_7_1 and2_7
       (.a(inv_m2_y),
        .b(inv_m0_y),
        .y(and2_7_y));
  part_d_and2_8_1 and2_8
       (.a(m1_1),
        .b(inv_m0_y),
        .y(and2_8_y));
  part_d_and2_9_1 and2_9
       (.a(inv_m1_y),
        .b(inv_m0_y),
        .y(and2_9_y));
  part_d_and3_0_1 and3_0
       (.a(m2_1),
        .b(inv_m1_y),
        .c(m0_1),
        .y(and3_0_y));
  part_d_inv_m0_1 inv_m0
       (.a(m0_1),
        .y(inv_m0_y));
  part_d_inv_m1_1 inv_m1
       (.a(m1_1),
        .y(inv_m1_y));
  part_d_inv_m2_1 inv_m2
       (.a(m2_1),
        .y(inv_m2_y));
  part_d_or2_0_1 or2_0
       (.a(and2_7_y),
        .b(and2_8_y),
        .y(or2_0_y));
  part_d_or3_0_1 or3_0
       (.a(inv_m2_y),
        .b(and2_2_y),
        .c(and2_3_y),
        .y(or3_0_y));
  part_d_or3_1_1 or3_1
       (.a(m2_1),
        .b(inv_m1_y),
        .c(m0_1),
        .y(or3_1_y));
  part_d_or4_0_1 or4_0
       (.a(m3_1),
        .b(m1_1),
        .c(and2_0_y),
        .d(and2_1_y),
        .y(or4_0_y));
  part_d_or4_1_1 or4_1
       (.a(m3_1),
        .b(and2_9_y),
        .c(and2_10_y),
        .d(and2_11_y),
        .y(or4_1_y));
  part_d_or4_2_1 or4_2
       (.a(m3_1),
        .b(and2_12_y),
        .c(and2_13_y),
        .d(and2_14_y),
        .y(or4_2_y));
  part_d_or5_0_1 or5_0
       (.a(m3_1),
        .b(and2_4_y),
        .c(and2_5_y),
        .d(and2_6_y),
        .e(and3_0_y),
        .y(or5_0_y));
endmodule
