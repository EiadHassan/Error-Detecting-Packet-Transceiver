# ASIC Implementation Report (Parts III & IV) — `wrapper`

**Project:** RTL-to-GDSII Implementation of an Error-Detecting Packet Transceiver — Hamming (15,11)  
**Technology:** Nangate 45 nm Open Cell Library (`FreePDK45`, 10-metal stack)  
**Target Clock:** `250 MHz` (`4.0 ns` period)  
**Tools:** Synopsys Design Compiler, Formality, IC Compiler, PrimeTime, ModelSim

---

## 1. Timing Constraints (`constraint.sdc` & `cons_pnr.tcl`)

| Parameter | Synthesis (`constraint.sdc`) | PnR Pre-CTS (`cons_pnr.tcl`) | Post-CTS / Route / PrimeTime |
|---|---|---|---|
| Clock (`clk`) | `4.0 ns` (`250 MHz`), `{0 2}` | `4.0 ns` (`250 MHz`), `{0 2}` | `4.0 ns` (propagated) |
| Input / Output Delay (`-max`) | `0.0 ns` / `0.0 ns` | `2.0 ns` / `2.0 ns` | `2.0 ns` / `2.0 ns` |
| Setup Uncertainty | `0.35 ns` | `0.35 ns` | `0.35 ns` |
| Hold Uncertainty | `0.35 ns` | `0.35 ns` | **`0.05 ns`** *(reduced post-CTS)* |

```tcl
# Synthesis — scripts/constraint.sdc
create_clock -name clk -period 4 -waveform {0 2} [get_ports clk]
set_input_delay -max 0 -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay -max 0 -clock [get_clocks clk] [all_outputs]
set_clock_uncertainty 0.35 [get_clocks]
```

```tcl
# PnR — scripts/cons_pnr.tcl
create_clock -name clk -period 4 -waveform {0 2} [get_ports clk]
set_input_delay  -max 2 -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay -max 2 -clock [get_clocks clk] [all_outputs]
set_clock_uncertainty -setup 0.35 [get_clocks clk]
set_clock_uncertainty -hold  0.35 [get_clocks clk]
# Post-CTS (04_cts.tcl) & PrimeTime (pt_pnr.tcl):
set_clock_uncertainty -hold  0.05 [get_clocks clk]
```

---

## 2. Part III — Synthesis Results

### 2.1 Multi-Corner Timing & Power
| Corner | Library | Setup Slack | Hold Slack (Pre-CTS*) | Dynamic Power | Leakage Power | Total Power |
|---|---|---:|---:|---:|---:|---:|
| **SS (`worst_low`)** | `ss0p95vn40c` (`0.95 V, -40 °C`) | **`+2.98 ns` (MET)** | — | `46.59 µW` | `1.28 µW` | **`47.87 µW`** |
| **TT (`typical`)** | `tt1p1v25c` (`1.10 V, 25 °C`) | **`+2.92 ns` (MET)** | `-0.25 ns`\* | `64.74 µW` | `5.67 µW` | **`70.41 µW`** |
| **FF (`fast`)** | `ff1p25v0c` (`1.25 V, 0 °C`) | — | `-0.28 ns`\* | `86.71 µW` | `19.08 µW` | **`105.79 µW`** |

- **Maximum Clock Frequency (Pre-Layout, SS):** `T_min = 4.00 - 2.98 = 1.02 ns` → **`F_max = 980 MHz`** (with `0 ns` I/O delay).
- **Minimum Total Power Achieved:** **`47.87 µW`** (SS) / **`70.41 µW`** (TT typical).
- **\*Pre-CTS Hold Note:** Synthesis hold violations (`-0.25` / `-0.28 ns`) occur because `0.35 ns` uncertainty is applied to an ideal clock; hold closure is performed post-CTS in PnR.

### 2.2 Formal Verification (Formality)
- **Status:** **PASSED** (`Verification SUCCEEDED`) — **`56 / 56`** compare points equivalent (`29` ports + `27` DFFs), `0` failing, `0` unmatched.

### 2.3 Synthesized Schematic & GLS Waveforms *(Add Screenshots Here)*
- **Synthesized Schematic:** `![Synthesized Schematic](heatmaps/synthesized_schematic.png)`
- **GLS Waveforms (with SDF delays):** Existing files in `docs/waveforms/gls/` (`no_delay.png`, `with_sdf_delay.png`, `delay_overview.png`) — add final waveforms here.

---

## 3. Part IV — Placement & Routing Results

### 3.1 Area, Cell Count & Utilization (Before vs. After PnR)
| Metric | Pre-Layout (Synthesis) | Post-Layout (PnR) | Delta |
|---|---:|---:|---:|
| **Standard Cell Area** | `271.32 µm²` | `290.47 µm²` | `+19.15 µm²` (`+7.1%`) |
| **Leaf Cells (Logical)** | `160` (`133` comb + `27` seq) | `171` (`144` comb + `27` seq) | `+11` (`+4` CTS, `+6` spare, `+1` hold `BUF_X1`) |
| **Physical Cells (TAP + Filler)** | `0` | `230` (`17` TAP + `213` fillers) | `+230` |
| **Core Area / Die Area** | — | `394.74 µm²` (`20.14 × 19.60 µm`) / `732.71 µm²` (`27.34 × 26.80 µm`) | `3.6 µm` IO-to-core margin |
| **Core Utilization** | `66.0%` (target) | **`68.73%`** (place) → **`69.74%`** (CTS) → **`73.58%`** (final) | `+4.85%` over placement |

### 3.2 CTS & Post-CTS Hold Uncertainty Reduction (`0.35 ns → 0.05 ns`)
- **CTS Results:** `27` sinks, `4` clock buffers (`3.99 µm²`), max global skew = **`2.2 ps`**, insertion delay = **`33.6 ps`**, `0` clock DRCs.
- **Hold Uncertainty Reduction:** Hold is a same-edge check (no PLL jitter), and once CTS propagates the actual clock tree (`2.2 ps` skew), keeping `0.35 ns` hold uncertainty causes artificial hold violations on all `27 / 27` FFs (`-0.28 ns`). Reducing hold uncertainty to **`0.05 ns`** right after `clock_opt -only_cts` (and in PrimeTime) with dual-corner `bc_wc` (`SS`/`FF`) left only `1` marginal FF endpoint (`rx_inst/rx_error_reg/D`), closed cleanly in routing with **only `1× BUF_X1`**.

### 3.3 Wire Length & Physical Verification
- **Signal Wire Length:** `1542.26 µm` (post-placement) → `1467.48 µm` (post-CTS; clock net `119 µm`) → **`1900.13 µm`** final detail-routed entirely on `metal1–metal5` (`0 µm` on `metal6–metal10`).
- **PDN Wire Length:** `621.59 µm` (rings `metal7`/`metal8`, straps `metal6`/`metal7`, `metal1` rails).
- **DRC / LVS / PG / Legality:** **`0` DRC**, **`0` open nets**, **`0` LVS errors**, **`0` PG errors**, **`0` legality violations**.
- **IR Drop (`1.1 V`, `0.2 mW`):** Max **`0.385 mV`** (`VDD`), **`0.435 mV`** (`VSS`), worst instance **`0.790 mV`** (target `< 22 mV`).
- **RC Extraction (SPEF):** `wrapper.spef.max` & `wrapper.spef.min` (`207` nets annotated, `0` errors).

### 3.4 Post-Layout Multi-Corner STA (PrimeTime)
| Corner | Library + SPEF | Setup Slack | Hold Slack | Status |
|---|---|---:|---:|---|
| **SS (`worst_low`)** | `ss0p95vn40c` + `wrapper.spef.max` | **`+1.19 ns`** | **`+0.04 ns`** | **MET** |
| **FF (`fast`)** | `ff1p25v0c` + `wrapper.spef.min` | **`+1.35 ns`** | **`+0.01 ns`** | **MET** |

- **Maximum Clock Frequency (Post-Layout, SS):** `T_min = 4.00 - 1.19 = 2.81 ns` → **`F_max = 355.9 MHz`** (including `2.0 ns` external input delay).

---

## 4. Original `pnr.tcl` vs. Updated PnR Flow — Key Physical Design Changes

| Area | Original `pnr.tcl` Template | Updated PnR Flow | Impact |
|---|---|---|---|
| **Timing Corners** | SS library only (`ss0p95vn40c.db`) | SS + FF linked (`set_min_library`, `bc_wc`) | ICC fixes hold at the real FF corner, matching PrimeTime (`+0.01 ns`). |
| **Clock & Hold Uncertainty** | `set_propagated_clock` set pre-CTS; flat `0.35 ns` hold uncertainty | Ideal clock pre-CTS; hold reduced to `0.05 ns` post-CTS & in PT | Closed FF hold with `1× BUF_X1` instead of padding all 27 FFs. |
| **Floorplan & Margin** | `core_utilization = 0.25`, `io2core = 12.4 µm` | `core_utilization = 0.66` (`73.58%` final), `io2core = 3.6 µm` | Compact `27.34 × 26.80 µm` die with `0` legality/DRC violations. |
| **PDN & PNA** | `5 µm` PNS rings, `20–128` straps (`M6–M10`), `500 mW` budget, pads at `~408 µm`, placement after PNA | `0.8 µm` `M7`/`M8` rings + `0.4 µm` straps (2V `M6`, 1H `M7`), `0.2 mW`, placement before PNA, pads on rings | Fixed `PNA-099` failure & floating M1 rail deletion; max IR drop `0.385 / 0.435 mV`; `M1–M5` free for routing. |
| **Spare Cells** | `20` each of `NOR2_X4` & `NAND2_X4` (`40` cells ≈ `90 µm²`) | `3` each (`6` spare cells total) | Prevented utilization spiking to `~95%` and routing congestion. |
| **GDSII Stream-Out** | `write_stream -cells $design` | `write_stream -cells ${design}_7_signoff_final` | Ensures fillers, ECO routes, and redundant vias are in `wrapper.gds`. |

---

## 5. Final Pre-Layout vs. Post-Layout PPA Summary

| Metric | Pre-Layout (Synthesis) | Post-Layout (PnR + PrimeTime) |
|---|---|---|
| **Performance — Target Clock** | `250 MHz` (`4.00 ns`) | `250 MHz` (`4.00 ns`) |
| **Performance — SS Setup Slack** | `+2.98 ns` (`0 ns` I/O delay) | `+1.19 ns` (`2.0 ns` I/O delay) |
| **Performance — Max Frequency (`F_max`)** | `980 MHz` (`T_min = 1.02 ns`) | `355.9 MHz` (`T_min = 2.81 ns`, incl. `2 ns` I/O delay) |
| **Performance — FF Hold Slack** | `-0.28 ns` (pre-CTS ideal clock) | **`+0.01 ns` (MET)** |
| **Power (SS / TT / FF)** | `47.87 µW` / `70.41 µW` / `105.79 µW` | PDN IR drop `0.385 mV` (VDD) / `0.435 mV` (VSS) @ `0.2 mW` budget |
| **Area — Standard Cells** | `271.32 µm²` (`160` cells) | `290.47 µm²` (`171` logical cells) |
| **Area — Core / Die & Utilization** | — | `394.74 µm²` core / `732.71 µm²` die (**`73.58%`** util) |
| **Physical Signoff** | Formality `56 / 56` PASS | `0` DRC, `0` LVS, `0` PG errors, `0` legality errors |

---

## 6. Waveforms, Heatmaps & Final Layout *(Add Screenshots Here)*

- **GLS Waveforms (with SDF delays):** `docs/waveforms/gls/`
- **Wiring Congestion Heatmap:** `docs/heatmaps/wiring_congestion.png`
- **Placement Congestion / Density Heatmap:** `docs/heatmaps/placement_density.png`
- **IR-Drop Heatmaps (VDD & VSS):** `docs/heatmaps/ir_drop_vdd.png`, `docs/heatmaps/ir_drop_vss.png`
- **Final Routed Layout / GDSII:** `docs/heatmaps/final_layout_gds.png`
