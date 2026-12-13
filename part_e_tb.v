`timescale 1ns / 1ps

module part_e_tb();
    reg sw0, sw1, sw2, sw3, sw4, sw5;

    wire d1_0, d1_1, d1_2, d1_3, d1_4, d1_5, d1_6;
    wire d0_0, d0_1, d0_2, d0_3, d0_4, d0_5, d0_6;
    wire seg_d1, seg_d0;
    wire bcd_o0, bcd_o1, bcd_o2, bcd_o3;
    wire bcd_t0, bcd_t1, bcd_t2, bcd_t3;

    integer n, exp_tens, exp_ones, errors;
    reg [6:0] obs_d1, obs_d0;
    reg [3:0] obs_t, obs_o;
    reg [6:0] seg_lut [0:9];

    part_e_wrapper UUT (
        .sw0(sw0), .sw1(sw1), .sw2(sw2), .sw3(sw3), .sw4(sw4), .sw5(sw5),
        .d1_0(d1_0), .d1_1(d1_1), .d1_2(d1_2), .d1_3(d1_3), .d1_4(d1_4), .d1_5(d1_5), .d1_6(d1_6),
        .d0_0(d0_0), .d0_1(d0_1), .d0_2(d0_2), .d0_3(d0_3), .d0_4(d0_4), .d0_5(d0_5), .d0_6(d0_6),
        .seg_d1(seg_d1), .seg_d0(seg_d0),
        .bcd_o0(bcd_o0), .bcd_o1(bcd_o1), .bcd_o2(bcd_o2), .bcd_o3(bcd_o3),
        .bcd_t0(bcd_t0), .bcd_t1(bcd_t1), .bcd_t2(bcd_t2), .bcd_t3(bcd_t3)
    );

    initial begin
        // Active-high {g, f, e, d, c, b, a}
        seg_lut[0] = 7'b0111111;
        seg_lut[1] = 7'b0000110;
        seg_lut[2] = 7'b1011011;
        seg_lut[3] = 7'b1001111;
        seg_lut[4] = 7'b1100110;
        seg_lut[5] = 7'b1101101;
        seg_lut[6] = 7'b1111101;
        seg_lut[7] = 7'b0000111;
        seg_lut[8] = 7'b1111111;
        seg_lut[9] = 7'b1101111;

        errors = 0;
        n = 0;
        while (n < 64) begin
            {sw5, sw4, sw3, sw2, sw1, sw0} = n[5:0];
            #100;
            exp_tens = n / 10;
            exp_ones = n % 10;
            obs_d1   = {d1_6, d1_5, d1_4, d1_3, d1_2, d1_1, d1_0};
            obs_d0   = {d0_6, d0_5, d0_4, d0_3, d0_2, d0_1, d0_0};
            obs_t    = {bcd_t3, bcd_t2, bcd_t1, bcd_t0};
            obs_o    = {bcd_o3, bcd_o2, bcd_o1, bcd_o0};
            if (seg_d1 !== 1'b1 || seg_d0 !== 1'b1 ||
                obs_t !== exp_tens[3:0] || obs_o !== exp_ones[3:0] ||
                obs_d1 !== seg_lut[exp_tens] || obs_d0 !== seg_lut[exp_ones]) begin
                $display("FAIL n=%0d (exp %0d%0d) | obs_bcd=%b_%b d1=%b d0=%b",
                         n, exp_tens, exp_ones, obs_t, obs_o, obs_d1, obs_d0);
                errors = errors + 1;
            end
            n = n + 1;
        end

        if (errors == 0)
            $display("PASS: Part e all 64 binary combinations (0~63 -> 00~63) verified cleanly!");
        else
            $display("FAIL: Part e %0d errors found!", errors);
        $stop;
    end
endmodule
