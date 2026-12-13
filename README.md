# EGO1 Lab 3：二位數 BCD 加法器與 6-bit Binary 轉 BCD 顯示（Part d / e）

本專案為 **EGO1（Xilinx Artix-7 `xc7a35tcsg324-1`）** FPGA 開發板之組合邏輯進階實作，於 **Vivado 2019.1** 中全程使用純 `XUP_LIB` 基礎邏輯閘 IP 元件（無 `if-else`、無 `case`、無比較器 IP）完成兩個子題（Part d、Part e），並附上完整 Block Design、Tcl 自動腳本、腳位約束檔、Testbench 與預編譯 `.bit` 燒錄檔。

## 實作內容總覽

| 子題 | Block Design | 核心架構與功能 | 預編譯燒錄檔 |
| :--- | :--- | :--- | :--- |
| **Part d** | `part_d` | **二位數 BCD 加法器（`00+00`～`99+99`）**：串接兩組推測式「+6 校正」1-Digit BCD 加法器，百位進位以 LED 顯示，十位與個位顯示於七段顯示器 | `part_d.bit` |
| **Part e** | `part_e` | **6-bit Binary（`0`～`63`）轉二位數 BCD（`00`～`63`）**：三級 Double Dabble（Shift-and-Add-3）純邏輯閘架構，同步輸出至七段顯示器與 8-bit BCD LED | `part_e.bit` |

---

## 檔案清單

- `lab3.xpr` / `lab3.srcs/`：Vivado 2019.1 專案與兩組 Block Design 設計檔。
- `create_all.tcl` / `create_part_d.tcl` / `create_part_e.tcl`：自動重建 Part d / Part e Block Design 之 Tcl 腳本。
- `use_part_d.tcl` / `use_part_e.tcl`：快速切換 Top Module 與對應 `.xdc` 約束檔之 Tcl 腳本。
- `build_all_bits.tcl`：自動建置兩組子題 Bitstream 之腳本。
- `part_d.xdc`、`part_e.xdc`：EGO1 腳位約束檔。
- `part_d_tb.v`、`part_e_tb.v`：驗證用 Testbench。
- `part_d.bit`、`part_e.bit`：可直接燒錄至 EGO1 之 Bitstream。

---

## EGO1 實體操作對照

### Part d（二位數 BCD 加法器：`00+00`～`99+99`）
| 訊號 | 硬體位置 / 腳位 | 說明 |
| :--- | :--- | :--- |
| 第 1 組 BCD 個位 (`sw0`～`sw3`) | `R1`, `N4`, `M4`, `R2` | 數值 `0`～`9` |
| 第 1 組 BCD 十位 (`sw4`～`sw7`) | `P2`, `P3`, `P4`, `P5` | 數值 `0`～`9` |
| 第 2 組 BCD 個位 (`sw8`～`sw11`) | `T5`, `T3`, `R3`, `V4`（`dip_sw[0..3]`） | 數值 `0`～`9` |
| 第 2 組 BCD 十位 (`sw12`～`sw15`) | `V5`, `V2`, `U2`, `U3`（`dip_sw[4..7]`） | 數值 `0`～`9` |
| 結果十位 / 個位 | `HEX1`（位選 `H1`） / `HEX0`（位選 `G6`） | 顯示 `00`～`99` |
| 結果百位 (`led_hundred`) | `LD1_0`（`K3`） | 結果 ≥ 100 時亮起 |

### Part e（6-bit Binary `0`～`63` 轉二位數 BCD）
| 訊號 | 硬體位置 / 腳位 | 說明 |
| :--- | :--- | :--- |
| 6-bit Binary 輸入 (`sw0`～`sw5`) | `R1`, `N4`, `M4`, `R2`, `P2`, `P3` | `sw0` 為 LSB、`sw5` 為 MSB（`0`～`63`） |
| 十進位顯示 | `HEX1`（十位 `0`～`6`，位選 `H1`） / `HEX0`（個位 `0`～`9`，位選 `G6`） | 七段顯示器輸出 |
| 個位 BCD LED (`bcd_o0`～`bcd_o3`) | `LD1_0`～`LD1_3`（`K3`, `M1`, `L1`, `K6`） | 個位 4-bit BCD 碼（`0000`～`1001`） |
| 十位 BCD LED (`bcd_t0`～`bcd_t3`) | `LD1_4`～`LD1_7`（`J5`, `H5`, `H6`, `K1`） | 十位 4-bit BCD 碼（`0000`～`0110`） |

---

## 在 Vivado 2019.1 切換與燒錄

1. 開啟 `lab3.xpr`（建議放置於純英文路徑，並確認 `XUP_LIB` IP Repository 路徑正確）。
2. 在 Vivado **Tcl Console** 切換子題：
   ```tcl
   source "use_part_d.tcl"   # 切換至 Part d（二位數 BCD 加法器）
   source "use_part_e.tcl"   # 切換至 Part e（6-bit Binary 轉 BCD）
   ```
3. 直接燒錄時，開啟 **Hardware Manager → Auto Connect → Program Device**，選取 `part_d.bit` 或 `part_e.bit` 即可上板測試。
