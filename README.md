# 6×6 Unsigned Wallace Tree Multiplier
### Digital IC Design | Schematic Design, Physical Layout & Critical-Path Timing Analysis

<p align="center">
  <strong>EE5311 – Digital IC Design</strong><br>
  End-Semester Project | November 2026
</p>

---

## 📌 Project Overview

This project presents the design, schematic implementation, physical layout, and timing analysis of a **6×6 unsigned Wallace Tree Multiplier**.

The multiplier accepts two 6-bit unsigned binary operands and generates a 12-bit product. A Wallace Tree architecture is employed to efficiently reduce the 36 generated partial products using Full Adders (FAs), followed by a Carry-Bypass Adder (CBA) for final vector merging.

The design is evaluated through pre-layout and post-layout NGSPICE transient simulations to analyze critical-path propagation delay and the impact of parasitic RC effects.

## 🎯 Objectives

- Design a 6×6 unsigned Wallace Tree multiplier.
- Generate 36 partial products using 2-input NAND-based logic.
- Implement multi-stage partial product reduction using Full Adders.
- Integrate a 3-bit block Carry-Bypass Adder for final addition.
- Identify and analyze the sensitized critical propagation path.
- Perform pre-layout and post-layout NGSPICE simulations.
- Verify physical implementation using Design Rule Check (DRC) and Layout Versus Schematic (LVS).

## ⚙️ Design Specifications

| Parameter | Specification |
|---|---|
| Architecture | Wallace Tree Multiplier |
| Multiplier Type | Unsigned |
| Operand Width | 6 bits × 6 bits |
| Output Width | 12 bits |
| Partial Products | 36 |
| Reduction Elements | Full Adders |
| Final Adder | Carry-Bypass Adder |
| Supply Voltage | 1.8 V |
| Simulation Engine | NGSPICE |
| Physical Verification | DRC and LVS |

## 🏗️ Architecture

The multiplier consists of three major stages:

### 1. Partial Product Generation

For two 6-bit operands:

\[
A=\sum_{i=0}^{5}a_i2^i,\quad
B=\sum_{j=0}^{5}b_j2^j
\]

The partial products are generated as:

\[
p_{i,j}=a_i\cdot b_j
\]

A total of 36 partial products are generated and arranged according to their binary weights.

### 2. Wallace Tree Reduction

The partial product matrix is compressed through multiple stages using Full Adders.

- Each Full Adder compresses three input bits into a sum and carry.
- Two-bit columns are handled using Full Adders with one input tied to logic zero.
- The reduction continues until only two rows remain.

### 3. Final Vector-Merge Addition

The remaining two rows are added using a **3-bit block Carry-Bypass Adder (CBA)** to generate the final 12-bit product.

## 🔍 Critical-Path Analysis

The critical path was identified by analyzing the sensitized signal propagation through the multiplier.

**Input transition used:**

| Parameter | Initial | Final |
|---|---:|---:|
| Operand A | 45 (101101) | 47 (101111) |
| Operand B | 44 (101100) | 44 (101100) |
| Product | 1980 | 2068 |

Only input bit \(a_1\) toggles from 0 to 1, activating the critical propagation path.

**Identified critical path:**

\[
a_1 \rightarrow m_{11}
\]

The path propagates through partial product generation, Wallace Tree reduction stages, carry-bypass multiplexers, and the final adder.

## 🧪 Simulation and Timing Analysis

Pre-layout and post-layout extracted simulations were performed using NGSPICE at a supply voltage of 1.8 V.

The post-layout simulation incorporates extracted parasitic resistance and capacitance using the extracted SPICE netlist.

### Timing Results

| Parameter | Pre-Layout | Post-Layout |
|---|---:|---:|
| Rise Propagation Delay | 1.7996 ns | 2.6226 ns |
| Fall Propagation Delay | 1.9813 ns | 2.9709 ns |
| **Average Propagation Delay** | **1.8905 ns** | **2.7968 ns** |

### Performance Comparison

| Metric | Result |
|---|---:|
| Pre-layout Delay | 1.8905 ns |
| Post-layout Delay | 2.7968 ns |
| Additional Delay | 0.9063 ns |
| Parasitic Delay Overhead | 47.94% |
| **Layout Area** | **506.44 µm²** |

The post-layout simulation shows a 47.94% increase in propagation delay due to parasitic RC effects introduced by physical interconnects and routing.

## ✅ Physical Verification

The physical layout was verified through:

- **Design Rule Check (DRC):** Completed with zero errors.
- **Layout Versus Schematic (LVS):** Confirmed unique topological equivalence between the extracted layout netlist and the schematic.

## 🛠️ Tools and Technologies

- **Circuit Design:** Schematic-based digital IC design
- **Simulation:** NGSPICE
- **Physical Design:** GDS layout implementation
- **Verification:** DRC and LVS
- **Timing Analysis:** Critical-path tracing and transient delay measurement
- **Netlist Analysis:** SPICE netlist inspection

## 📂 Project Directory Structure

```text
6x6-Wallace-Tree-Multiplier/
│
├── p1/
│   └── project/
│       ├── fs.sch
│       ├── fs.gds
│       └── sim_final.sch
│
├── project/
│   └── sim_final.sch
│
├── REPORT_EE26M074.pdf
│
└── README.md
```

**Important files:**

| File | Description |
|---|---|
| `fs.sch` | Wallace Tree multiplier schematic |
| `fs.gds` | Physical layout in GDS format |
| `sim_final.sch` | Simulation testbench |
| `REPORT_EE26M074.pdf` | Detailed project report |

*Note: The directory structure above follows the project report. Update it if your actual GitHub repository has a different arrangement.*

## 📊 Key Results

- Successfully designed a 6×6 unsigned Wallace Tree multiplier.
- Verified maximum multiplication functionality: \(63\times63=3969\).
- Achieved a pre-layout propagation delay of **1.8905 ns**.
- Measured a post-layout propagation delay of **2.7968 ns**.
- Obtained a physical layout area of **506.44 µm²**.
- Achieved zero DRC errors and successful LVS verification.

## 👨‍💻 Author

**Sajal Kumar Singh**

B.Tech – Electronics and Communication Engineering

Malaviya National Institute of Technology Jaipur

**Course:** EE5311 – Digital IC Design

**Project:** End-Semester Project | November 2026

---

*This project demonstrates the complete digital IC design flow, from architectural design and schematic implementation to physical layout, parasitic extraction, timing analysis, and physical verification.*
