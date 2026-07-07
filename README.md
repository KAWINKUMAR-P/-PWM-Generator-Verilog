# PWM Generator with Selectable Duty Cycle — Verilog HDL / Nexys A7

A 50 Hz PWM generator implemented in Verilog on the **Digilent Nexys A7-100T FPGA**, with four duty cycle levels selectable via onboard slide switches.

---

## Block Diagram

```
100 MHz Clock
      │
      ▼
+──────────────+
│  21-bit      │
│  Counter     │  0 → 1,999,999  (20 ms period)
+──────+───────+
       │
       ▼
+──────────────+
│ Duty Decoder │  ← SW[1:0]
+──────+───────+
       │
       ▼
+──────────────+
│  Comparator  │  Counter < Duty → PWM HIGH
+──────+───────+
       │
       ▼
      LED0
```

---

## Duty Cycle Selection

| SW[1:0] | Duty Value  | Duty Cycle | LED Brightness  |
|---------|-------------|------------|-----------------|
| `00`    | 2,000,000   | 100%       | Maximum         |
| `01`    | 1,500,000   |  75%       | High            |
| `10`    | 1,000,000   |  50%       | Medium          |
| `11`    |   500,000   |  25%       | Low             |

---

## Design Specifications

| Parameter       | Value              |
|-----------------|--------------------|
| FPGA Board      | Nexys A7-100T      |
| Clock Frequency | 100 MHz            |
| PWM Frequency   | 50 Hz              |
| PWM Period      | 20 ms              |
| Counter Width   | 21 bits            |
| Counter Range   | 0 – 1,999,999      |

---

## FPGA I/O Connections

| Signal      | FPGA Pin | Board Device     |
|-------------|----------|------------------|
| `clk`       | E3       | 100 MHz Oscillator |
| `rst`       | U18      | BTNC             |
| `switch[0]` | A8       | SW0              |
| `switch[1]` | C11      | SW1              |
| `led`       | H17      | LED0             |

---

## Repository Structure

```
PWM-Generator/
├── src/
│   └── PWM.v                  # RTL design
├── sim/
│   └── tb_PWM.v               # Testbench
├── constraints/
│   └── constraints.xdc        # Nexys A7 pin constraints
├── screenshots/               # Waveform, schematic, reports
└── README.md
```

---

## How to Run in Vivado

### Simulation
1. Create a new Vivado project targeting `xc7a100tcsg324-1`
2. Add `src/PWM.v` as a design source
3. Add `sim/tb_PWM.v` as a simulation source
4. Set `tb_PWM` as the simulation top
5. Run **Behavioral Simulation** → observe PWM waveform

### Implementation
1. Add `constraints/constraints.xdc` to the project
2. Run **Synthesis → Implementation → Generate Bitstream**
3. Open **Hardware Manager**, connect the Nexys A7, and program the device
4. Toggle **SW0 / SW1** to change duty cycle — observe **LED0** brightness

---

## FPGA Resource Utilization (Approximate)

| Resource    | Utilization |
|-------------|-------------|
| LUTs        | 25–40       |
| Flip-Flops  | 21          |
| I/O Pins    | 5           |
| BUFG        | 1           |

---

## Working Principle

1. The onboard **100 MHz** clock drives a **21-bit counter** (0 → 1,999,999), producing a 20 ms (50 Hz) period.
2. The **duty decoder** selects a threshold based on SW[1:0].
3. The **PWM comparator** asserts the output HIGH when `counter < duty`, else LOW.
4. The resulting PWM signal drives **LED0**, with brightness proportional to duty cycle.

---

## Tools

- Vivado Design Suite 2020.2+
- Vivado Simulator
- Verilog HDL
