# ECE 3300 – Lab 5: Seven-Segment Display Driver

## Overview

The purpose of this lab is to create a complete seven-segment
display driver using Verilog on the Nexys A7-100T FPGA board.
The display driver can be reused in future labs.

## Hardware and Software

- Nexys A7-100T FPGA Board
- Vivado 2022.2
- Verilog HDL
- 100 MHz Clock

---

## Part 1 – Rudimentary Seven-Segment Display Driver

The display driver from Lab 3 was modified to use a timer
and a 3-bit counter instead of manually controlled switches.

The timer allows all eight digits to appear illuminated
simultaneously using time-multiplexing.

### Results

- Timer value: 99,999
- Time per digit: 1 ms
- Complete scan: 8 ms
- Refresh frequency: 125 Hz
- FPGA display: 76543210

### Testbench Simulation

![Part 1 Simulation 1](Simulation/Simulation_Lab5/Screenshot%202026-12-02%20203316.png)

![Part 1 Simulation 2](Simulation/Simulation_Lab5/Screenshot%202026-12-02%20203334.png)

### FPGA Video Demonstration

[Watch Part 1 Video Demo](https://drive.google.com/file/d/1PhX_MSQhpnqvwWf7ku-k9v7eFrO5oo5z/view?usp=drivesdk)

---

## Part 2 – Complete Seven-Segment Display Driver

A complete seven-segment display driver was created using
a timer, counter, multiplexer, and decoders.

Each digit receives a 6-bit input that controls the displayed
number, decimal point, and whether the digit is enabled.

The timer value from Part 1 was reused.

### Results

- All eight digits can be controlled independently.
- Individual digits can be enabled or disabled.
- Decimal points can be turned on or off.
- FPGA display: 12345678
- Simulation passed with 0 errors.
- FPGA board testing passed.

### Testbench Simulation

![Part 2 Simulation 1](Simulation/Simulation_Lab5/Screenshot%202026-12-02%20205419.png)

![Part 2 Simulation 2](Simulation/Simulation_Lab5/Screenshot%202026-12-02%20205453.png)

---

## Part 3 – Up/Down/Load Counter Application

The complete display driver was used to display the value
of an 8-bit up/down/load counter ranging from 0 to 255.

The bin2bcd module from Lab 2 was reused to convert the
binary counter value into decimal digits.

### Button and Switch Controls

| Button or Switch | Function |
|---|---|
| BTNU | Increase the counter by 1 |
| BTND | Decrease the counter by 1 |
| BTNC | Load the value entered using the switches |
| CPU RESET | Reset the counter to 000 |
| SW0–SW7 | Enter an 8-bit binary number |

### Results

- Counter increases and decreases correctly.
- Switch values are loaded correctly.
- Changing switches without pressing load does not change the counter.
- Counter wraps from 255 to 000.
- Counter wraps from 000 to 255.
- Reset returns the counter to 000.
- Simulation passed with 0 errors.
- All 12 FPGA board tests passed.

### Testbench Simulation

![Part 3 Simulation 1](Simulation/Simulation_Lab5/Screenshot%202026-12-02%20210117.png)

![Part 3 Simulation 2](Simulation/Simulation_Lab5/Screenshot%202026-12-02%20210131.png)

### FPGA Video Demonstration

[Watch Part 3 Video Demo](https://drive.google.com/file/d/1rEVf3WOYVswEpm20KDvIPFvmLtHoLuMt/view?usp=drivesdk)

---

## Block Diagram

![Lab 5 Diagrams](Lab%205%20-%20Diagrams.png)

---

## Verilog Design Files

- first_sseg_driver.v
- first_sseg_driver_test.v
- timer_parameter.v
- timer_input.v
- udl_counter.v
- decoder_generic.v
- hex2sseg.v
- mux_8x1_6bit.v
- sseg_driver.v
- sseg_driver_test.v
- button.v
- bin2bcd.v
- add_3.v
- counter_application.v

## Testbench Files

- first_sseg_driver_test_tb.v
- sseg_driver_tb.v
- counter_application_tb.v

## Constraints

- Nexys-A7-100T-Master.xdc

---

## Conclusion

This lab demonstrated how to combine smaller Verilog modules
to create a complete seven-segment display driver.

The designs were verified using behavioral simulations and
physical FPGA board testing. The completed display driver
can be reused in future labs.
