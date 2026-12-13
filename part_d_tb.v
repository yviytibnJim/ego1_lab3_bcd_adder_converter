`timescale 1ns / 1ps

module part_d_tb();
    reg sw0, sw1, sw2, sw3;
    reg sw4, sw5, sw6, sw7;
    reg sw8, sw9, sw10, sw11;
    reg sw12, sw13, sw14, sw15;

    wire d1_0, d1_1, d1_2, d1_3, d1_4, d1_5, d1_6;
    wire d0_0, d0_1, d0_2, d0_3, d0_4, d0_5, d0_6;
    wire seg_d1, seg_d0;
    wire led_hundred;

    integer idx, a1, a0, b1, b0;
    integer total, exp_hund, exp_tens, exp_ones, errors;
    reg [6:0] obs_d1, obs_d0;
    reg [6:0] seg_lut [0:9];

    part_d_wrapper UUT (
        .sw0(sw0), .sw1(sw1), .sw2(sw2), .sw3(sw3),
        .sw4(sw4), .sw5(sw5), .sw6(sw6), .sw7(sw7),
        .sw8(sw8), .sw9(sw9), .sw10(sw10), .sw11(sw11),
        .sw12(sw12), .sw13(sw13), .sw14(sw14), .sw15(sw15),
        .d1_0(d1_0), .d1_1(d1_1), .d1_2(d1_2), .d1_3(d1_3), .d1_4(d1_4), .d1_5(d1_5), .d1_6(d1_6),
        .d0_0(d0_0), .d0_1(d0_1), .d0_2(d0_2), .d0_3(d0_3), .d0_4(d0_4), .d0_5(d0_5), .d0_6(d0_6),
        .seg_d1(seg_d1), .seg_d0(seg_d0),
        .led_hundred(led_hundred)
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
        idx = 0;
        while (idx < 10000) begin
            a1 = (idx / 1000) % 10;
            a0 = (idx / 100)  % 10;
            b1 = (idx / 10)   % 10;
            b0 = idx % 10;

            {sw3, sw2, sw1, sw0}     = a0[3:0];
            {sw7, sw6, sw5, sw4}     = a1[3:0];
            {sw11, sw10, sw9, sw8}   = b0[3:0];
            {sw15, sw14, sw13, sw12} = b1[3:0];
            #200;

            total    = (a1 * 10 + a0) + (b1 * 10 + b0);
            exp_hund = total / 100;
            exp_tens = (total / 10) % 10;
            exp_ones = total % 10;
            obs_d1   = {d1_6, d1_5, d1_4, d1_3, d1_2, d1_1, d1_0};
            obs_d0   = {d0_6, d0_5, d0_4, d0_3, d0_2, d0_1, d0_0};

            if (seg_d1 !== 1'b1 || seg_d0 !== 1'b1 ||
                led_hundred !== exp_hund[0] ||
                obs_d1 !== seg_lut[exp_tens] || obs_d0 !== seg_lut[exp_ones]) begin
                if (errors < 20) begin
                    $display("FAIL %0d%0d + %0d%0d = %03d | obs hund=%b d1=%b d0=%b",
                             a1, a0, b1, b0, total, led_hundred, obs_d1, obs_d0);
                end
                errors = errors + 1;
            end
            idx = idx + 1;
        end

        if (errors == 0)
            $display("PASS: Part d all 10000 BCD combinations (00+00 ~ 99+99) verified cleanly!");
        else
            $display("FAIL: Part d %0d errors found!", errors);
        $stop;
    end
endmodule
