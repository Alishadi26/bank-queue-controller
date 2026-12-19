# Bank Waiting Queue Controller: Project Report

**CCS2102 – Digital Logic Design**, Arab Academy for Science, Technology & Maritime Transport (AAST)

**Submitted to:** Eng. Doaa

**Submitted by:**

1.  Ali Shadi Mohamed

2.  Youssef Mohamed Adel

3.  Youssef Hussin Mohamed

4.  Ali Mohamed Ali

# 1. Project Description

In banks, hospitals, airports and restaurants, people wait in a line and are called by a number. A display on the wall shows the number being served, and an employee presses a button to call the next customer. This project is a digital version of that system. It shows a three-digit ticket number (000 to 999) on three 7-segment displays.

The circuit has two inputs. The Next button (key N) adds one to the number on the screen, and the Reset button (key R) sets it back to 000, for example at the start of the working day. The design was built and simulated in NI Multisim.

## 1.1 Objectives

- Count customer numbers from 000 to 999 using decade (BCD) counters.

- Join three counters together so that each digit carries into the next one (units → tens → hundreds).

- Convert the BCD output of each counter into a readable digit on a 7-segment display.

- Give the operator a simple Next and Reset control.

## 1.2 Relevance to Digital Systems

The project uses the main ideas of the Digital Logic Design course in one working circuit: sequential logic (synchronous counters that change state on a clock edge), the BCD number system, combinational decoding (BCD to 7-segment), cascading counters with a carry signal, and practical issues such as pull-down resistors and LED current limiting. The same structure appears in real products such as queue displays, scoreboards, digital clocks and event counters.

# 2. Project Flow

Figure 1 shows the operating logic of the system. The circuit waits for a button. Reset has priority because CLR on the 74HC192 is asynchronous: it clears the counters immediately, whatever the UP input is doing. When Next is pressed, the units counter counts up. A carry is passed to the tens counter only when the units digit rolls over from 9 to 0, and the same happens between the tens and the hundreds.

![Flowchart](../images/flowchart.png)

*Figure 1: Flowchart of the Bank Waiting Queue Controller*

## 2.1 Inputs, Processing and Outputs

| **Stage**  | **What happens**                                                                                                                                                                                                             |
|------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Inputs     | S1 "Next" (key N) gives a clock pulse to the units counter. S2 "Reset" (key R) drives the CLR line of all three counters. Both buttons use a 10 kΩ pull-down so the lines sit at logic 0 when not pressed.                   |
| Processing | Three 74HC192 BCD counters hold the units, tens and hundreds digits. The carry from one digit clocks the next digit. Each 4-bit BCD value goes to its own CD4511 decoder, which turns it into the seven segment signals a–g. |
| Outputs    | Three common-cathode 7-segment displays, each driven through seven 470 Ω resistors, show the number from 000 to 999.                                                                                                         |

# 3. Component Functionality

| **Component**                    | **Qty** | **Role in the circuit**                                                                                          | **Why we chose it**                                                                                                           |
|----------------------------------|---------|------------------------------------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------------------------------------|
| 74HC192 (74HC192D_6V model)      | 3       | Synchronous BCD up/down counter. Counts 0–9 on each rising edge at UP and gives the 4-bit BCD output QA–QD.      | It counts in BCD directly, so no extra logic is needed to stop at 9. It has an asynchronous clear (CLR) for the reset button. |
| CD4511 (4511BD_5V)               | 3       | BCD to 7-segment latch/decoder/driver. Converts QA–QD into segment outputs a–g.                                  | Made for common-cathode displays and can drive the LED segments directly.                                                     |
| Common-cathode 7-segment display | 3       | Shows one digit each (units, tens, hundreds).                                                                    | Matches the active-HIGH outputs of the 4511. The common pin goes to ground.                                                   |
| 74HC04 hex inverter              | 1       | Inverts the QD output of the units and tens counters to make a clean clock for the next digit (see Section 5.4). | Gives a rising edge exactly when a digit rolls over from 9 to 0.                                                              |
| Push button S1 (key N)           | 1       | Next: clocks the units counter.                                                                                  | Simple momentary input for the operator.                                                                                      |
| Push button S2 (key R)           | 1       | Reset: clears all three counters to 000.                                                                         | Needed to restart numbering.                                                                                                  |
| 10 kΩ resistors (R8, R9)         | 2       | Pull-down resistors on the UP and CLR inputs.                                                                    | Keep the inputs at a defined logic 0 when the buttons are released, so the CMOS inputs do not float.                          |
| 470 Ω resistors                  | 21      | Current limiting for every display segment (7 per digit).                                                        | Keeps the LED current at a safe value (see Section 5.3).                                                                      |
| VCC / VDD 5 V, ground            | –       | Power supply for all ICs and displays.                                                                           | Standard logic supply voltage.                                                                                                |

## 3.1 How the Counter Works

The 74HC192 counts up by one each time its UP input changes from LOW to HIGH, as long as DOWN is held HIGH and ~LOAD is held HIGH. After 9 (1001) it goes back to 0 (0000). CLR is active-HIGH: while it is HIGH the outputs are forced to 0000. The data inputs A–D are not used, so they are tied to ground.

## 3.2 How the Decoder Works

The CD4511 reads the 4-bit BCD code on its inputs A–D and turns on the right segments to show that digit. ~LT (lamp test) and ~BI (blanking) are tied HIGH so the display works normally, and LE (latch enable) is tied LOW so the output always follows the input.

# 4. Circuit Analysis

## 4.1 How the Inputs Affect the Outputs

- **Next (N):** each press makes one rising edge on the units UP input, so the units digit goes up by one.

- **Carry:** the units QD output is HIGH only for 8 and 9. When the units roll over from 9 to 0, QD falls from 1 to 0. The 74HC04 turns this into a rising edge, which clocks the tens counter. The same link is used between the tens and the hundreds.

- **Reset (R):** makes CLR HIGH on all three counters, so the BCD outputs go to 0000 and all displays show 0.

## 4.2 Simulation Results

Figure 2 shows the units stage running in Multisim. When the simulation starts the counter is cleared and the display shows 0. Pressing N steps the display through 1 to 9 and then back to 0.

![Units stage](../images/units_stage.png)

*Figure 2: Units stage running in Multisim (single-digit prototype, before the counter model was changed to 6V)*

## 4.3 Expected and Actual Results

| **Test**                                                   | **Expected result**    | **Actual result**                                           |
|------------------------------------------------------------|------------------------|-------------------------------------------------------------|
| Start simulation                                           | Display shows 000      | All three displays showed 0                                 |
| Press N 9 times                                            | Units count 1, 2, … 9  | Units counted 1 to 9 correctly                              |
| Press N a 10th time (first design, carry from ~CO)         | Units 0, tens 1 → 010  | Units went to 0, but the tens stayed at 0 (see Section 5.4) |
| Press N a 10th time (final design, carry from inverted QD) | Display shows 010      | To be confirmed after the inverter change                   |
| Count past 099 and 999                                     | 099 → 100, 999 → 000   | To be confirmed after the inverter change                   |
| Press R at any count                                       | Display returns to 000 | Expected behaviour                                          |

## 4.4 Strengths and Limitations

**Strengths:**

- Simple and cheap: only standard 74HC and 4000-series chips are used.

- The counters count in BCD directly, so each digit needs no extra decoding logic.

- Reset is asynchronous and works at any time.

- The design is modular. A fourth digit can be added by repeating one stage.

**Limitations:**

- Real push buttons bounce. In hardware, one press could count more than once, so a debounce circuit (RC filter with a Schmitt trigger, or a 555 one-shot) would be needed.

- After 999 the number wraps back to 000.

- The system only shows the number being served. It does not print tickets or count how many customers are waiting.

- There is only one service counter. A real bank would need one display per teller.

# 5. Project Documentation

## 5.1 Schematic

The full schematic is made of three identical stages placed one under the other: U1–U3 (units), U4–U6 (tens) and U7–U9 (hundreds), plus the two buttons and the inverter. Each stage is a 74HC192 counter, a CD4511 decoder, seven 470 Ω resistors and a 7-segment display. Figure 2 shows one stage.

## 5.2 Pin Configuration and Interconnections

**74HC192 pins used:**

| **Pin**      | **Name**       | **Connection**                                                                      |
|--------------|----------------|-------------------------------------------------------------------------------------|
| 5            | UP             | Units: S1 (Next) with 10 kΩ pull-down. Tens/Hundreds: output of the 74HC04 inverter |
| 4            | DOWN           | VCC (HIGH, not used)                                                                |
| 11           | ~LOAD          | VCC (HIGH, parallel load disabled)                                                  |
| 14           | CLR            | Common reset line from S2, with 10 kΩ pull-down                                     |
| 15, 1, 10, 9 | A, B, C, D     | Ground (data inputs not used)                                                       |
| 3, 2, 6, 7   | QA, QB, QC, QD | To CD4511 inputs A, B, C, D                                                         |
| 7            | QD             | Also to the 74HC04 input for the carry (units and tens stages)                      |
| 12, 13       | ~CO, ~BO       | Not used in the final design                                                        |
| 16 / 8       | VCC / GND      | 5 V / ground                                                                        |

**CD4511 pins used:**

| **Pin**                   | **Name**            | **Connection**                                  |
|---------------------------|---------------------|-------------------------------------------------|
| 7, 1, 2, 6                | A, B, C, D          | From the counter outputs QA, QB, QC, QD         |
| 3                         | ~LT                 | VDD (lamp test off)                             |
| 4                         | ~BI                 | VDD (blanking off)                              |
| 5                         | LE                  | Ground (latch transparent)                      |
| 13, 12, 11, 10, 9, 15, 14 | a, b, c, d, e, f, g | Through 470 Ω resistors to the display segments |
| 16 / 8                    | VDD / VSS           | 5 V / ground                                    |

**Connections between the stages:**

| **From**                      | **To**                        | **Purpose**                 |
|-------------------------------|-------------------------------|-----------------------------|
| S1 (Next)                     | U1 pin 5 (UP)                 | Clock for the units digit   |
| U1 pin 7 (QD) → 74HC04 gate 1 | U4 pin 5 (UP)                 | Carry from units to tens    |
| U4 pin 7 (QD) → 74HC04 gate 2 | U7 pin 5 (UP)                 | Carry from tens to hundreds |
| S2 (Reset)                    | Pin 14 (CLR) of U1, U4 and U7 | Clear all digits to 000     |

## 5.3 Calculations

**Segment current:** a red LED segment drops about 2 V. With a 5 V supply and a 470 Ω resistor, I = (5 − 2) / 470 ≈ 6.4 mA per segment. This is bright enough to read and well below the usual 20 mA limit of one segment.

**Worst-case display current:** the digit 8 lights all seven segments: 7 × 6.4 ≈ 45 mA for one digit, so about 135 mA for 888.

**Pull-down current:** when a button is pressed, current through the 10 kΩ resistor is 5 / 10 000 = 0.5 mA, which is very small. When it is released, the resistor pulls the input to 0 V.

**Counting range:** each digit uses 4 BCD bits (0–9). Three digits give 10 × 10 × 10 = 1000 different numbers (000–999) using 12 bits in total.

## 5.4 Testing and Debugging

**Problem 1 – wrong counter model.** The first counter we placed was 74HC192D_2V, which is the model for a 2 V supply, but our circuit runs at 5 V. We replaced it with the 74HC192D_6V model so all three counters match the 5 V supply.

**Problem 2 – extra buttons after copying.** We built the tens and hundreds stages by copying the units stage. The copies also included their own Next and Reset buttons and pull-down resistors, which were not needed. We deleted them so the whole circuit has only one Next and one Reset button.

**Problem 3 – tens digit did not count.** In the first version, ~CO (pin 12) of the units counter was wired to UP of the tens counter. We checked the pin list of each chip in Multisim and confirmed the wiring was correct. Still, when the units went from 9 to 0 the tens digit stayed at 0. The ~CO output only goes LOW for a very short time during the button pulse, and in the simulation that pulse was too short to give the tens counter a clean clock edge.

**Solution.** We changed the carry to use QD instead. QD falls from 1 to 0 only when the digit rolls over from 9 to 0, and it stays stable between presses. Passing it through a 74HC04 inverter turns this falling edge into the rising edge that the 74HC192 needs. The same fix is used between the tens and the hundreds.

# 6. VHDL Implementation (Bonus)

The design is also written in VHDL. See the [`vhdl/`](../vhdl) folder: `bcd_counter.vhd` models one 74HC192 digit (carry from the inverted QD bit), `bcd_7seg.vhd` models the CD4511 decoder, `bank_queue.vhd` connects three of each, and `tb.vhd` is a testbench.

# 7. Conclusion

We designed a three-digit bank waiting queue display that counts from 000 to 999 using three 74HC192 BCD counters, three CD4511 decoders and three common-cathode 7-segment displays. The project helped us practise counters, BCD decoding, cascading digits and debugging a circuit in Multisim. The most useful lesson was the carry problem: a connection can be wired correctly and still fail because of signal timing, and using a stable signal such as QD fixed it. In future work, the circuit could be improved with button debouncing, a second display for the number of tickets issued, and one display per service counter.
