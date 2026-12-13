# ==============================================================================
# Lab 3 - Part e: 6-bit Binary to 2-Digit BCD Pin Constraints (EGO1, from lab0.xdc)
# ==============================================================================

# 6-bit Binary Input (0~63): sw0 (LSB) ~ sw5 (MSB) (Right to Left)
set_property -dict {PACKAGE_PIN R1 IOSTANDARD LVCMOS33} [get_ports {sw0}]
set_property -dict {PACKAGE_PIN N4 IOSTANDARD LVCMOS33} [get_ports {sw1}]
set_property -dict {PACKAGE_PIN M4 IOSTANDARD LVCMOS33} [get_ports {sw2}]
set_property -dict {PACKAGE_PIN R2 IOSTANDARD LVCMOS33} [get_ports {sw3}]
set_property -dict {PACKAGE_PIN P2 IOSTANDARD LVCMOS33} [get_ports {sw4}]
set_property -dict {PACKAGE_PIN P3 IOSTANDARD LVCMOS33} [get_ports {sw5}]

# HEX1 Tens digit d1 (0~6, Left 7-seg group segment2[0..6]: a~g, Active High)
set_property -dict {PACKAGE_PIN B4 IOSTANDARD LVCMOS33} [get_ports {d1_0}]
set_property -dict {PACKAGE_PIN A4 IOSTANDARD LVCMOS33} [get_ports {d1_1}]
set_property -dict {PACKAGE_PIN A3 IOSTANDARD LVCMOS33} [get_ports {d1_2}]
set_property -dict {PACKAGE_PIN B1 IOSTANDARD LVCMOS33} [get_ports {d1_3}]
set_property -dict {PACKAGE_PIN A1 IOSTANDARD LVCMOS33} [get_ports {d1_4}]
set_property -dict {PACKAGE_PIN B3 IOSTANDARD LVCMOS33} [get_ports {d1_5}]
set_property -dict {PACKAGE_PIN B2 IOSTANDARD LVCMOS33} [get_ports {d1_6}]

# HEX0 Ones digit d0 (0~9, Right 7-seg group segment1[0..6]: a~g, Active High)
set_property -dict {PACKAGE_PIN D4 IOSTANDARD LVCMOS33} [get_ports {d0_0}]
set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33} [get_ports {d0_1}]
set_property -dict {PACKAGE_PIN D3 IOSTANDARD LVCMOS33} [get_ports {d0_2}]
set_property -dict {PACKAGE_PIN F4 IOSTANDARD LVCMOS33} [get_ports {d0_3}]
set_property -dict {PACKAGE_PIN F3 IOSTANDARD LVCMOS33} [get_ports {d0_4}]
set_property -dict {PACKAGE_PIN E2 IOSTANDARD LVCMOS33} [get_ports {d0_5}]
set_property -dict {PACKAGE_PIN D2 IOSTANDARD LVCMOS33} [get_ports {d0_6}]

# 7-seg Digit Enables (Active High: seg4 = H1 for HEX1, seg0 = G6 for HEX0)
set_property -dict {PACKAGE_PIN H1 IOSTANDARD LVCMOS33} [get_ports {seg_d1}]
set_property -dict {PACKAGE_PIN G6 IOSTANDARD LVCMOS33} [get_ports {seg_d0}]

# 2-Digit BCD LED Outputs (LD1_0 ~ LD1_7, Right to Left)
# Ones BCD digit (0000 ~ 1001): LD1_0 ~ LD1_3
set_property -dict {PACKAGE_PIN K3 IOSTANDARD LVCMOS33} [get_ports {bcd_o0}]
set_property -dict {PACKAGE_PIN M1 IOSTANDARD LVCMOS33} [get_ports {bcd_o1}]
set_property -dict {PACKAGE_PIN L1 IOSTANDARD LVCMOS33} [get_ports {bcd_o2}]
set_property -dict {PACKAGE_PIN K6 IOSTANDARD LVCMOS33} [get_ports {bcd_o3}]

# Tens BCD digit (0000 ~ 0110): LD1_4 ~ LD1_7
set_property -dict {PACKAGE_PIN J5 IOSTANDARD LVCMOS33} [get_ports {bcd_t0}]
set_property -dict {PACKAGE_PIN H5 IOSTANDARD LVCMOS33} [get_ports {bcd_t1}]
set_property -dict {PACKAGE_PIN H6 IOSTANDARD LVCMOS33} [get_ports {bcd_t2}]
set_property -dict {PACKAGE_PIN K1 IOSTANDARD LVCMOS33} [get_ports {bcd_t3}]
