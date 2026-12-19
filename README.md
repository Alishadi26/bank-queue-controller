# Bank Waiting Queue Controller

A three-digit queue number display (000–999) for banks, hospitals and other waiting areas, built and simulated in **NI Multisim**.
Course project for **CCS2102 – Digital Logic Design**, Arab Academy for Science, Technology & Maritime Transport (AAST).

📄 **Full documentation: [docs/REPORT.md](docs/REPORT.md)**

- **Next (key N):** shows the next customer number (+1)
- **Reset (key R):** clears the display to 000

![Flowchart](images/flowchart.png)

## How it works

Each digit (units, tens, hundreds) is the same stage:

| Part | Role |
|---|---|
| 74HC192 | BCD counter, counts 0–9 on each rising edge at UP |
| CD4511 | BCD to 7-segment decoder |
| 7 × 470 Ω | Current limiting for each LED segment (≈6.4 mA) |
| 7-segment display | Common cathode, shows the digit |

The carry between digits uses the counter's **QD** output through a **74HC04 inverter**: QD falls when a digit rolls over from 9 to 0, and the inverter turns that into the rising edge the next counter needs.

Push buttons use **10 kΩ pull-down** resistors so the inputs never float.

![Units stage](images/units_stage.png)

## Repository contents

| Path | Description |
|---|---|
| `docs/` | Full project report ([REPORT.md](docs/REPORT.md)) |
| `vhdl/` | VHDL model: counter, decoder, top level and testbench |
| `images/` | Flowchart and schematic screenshots |

## Running the VHDL

Open [EDA Playground](https://www.edaplayground.com), put the files from `vhdl/` in the design and testbench panes, set the top entity to `tb`, and run with GHDL or Riviera-PRO. Pressing Next 10 times should show `010`.

## Team

- Ali Shadi Mohamed
- Youssef Mohamed Adel
- Youssef Hussin Mohamed
- Ali Mohamed Ali

Supervised by Eng. Doaa.
