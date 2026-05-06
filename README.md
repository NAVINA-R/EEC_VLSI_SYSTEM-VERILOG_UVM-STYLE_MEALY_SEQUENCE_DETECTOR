# Mealy Overlapping Sequence Detector (1011)

This project implements a **Mealy Finite State Machine (FSM)** in Verilog to detect the overlapping bit sequence **"1011"**, along with a complete **SystemVerilog verification environment**.

---

##  Features

### 🔹 Mealy FSM Design

* Detects sequence `1011`
* Supports **overlapping detection**
* Output is generated immediately (Mealy behavior)

### 🔹 Modular Testbench

* Transaction-based stimulus generation
* Generator, Driver, Input/Output Monitors
* Mailbox-based communication
* Environment & Test structure

### 🔹 Scoreboard

* Compares DUT output with expected output
* Uses shift register reference model

### 🔹 Assertions

* Real-time verification of sequence detection
* Ensures correct timing behavior

### 🔹 Functional Coverage

* Tracks occurrence of `1011`
* Confirms test completeness (e.g., 100% coverage)

### 🔹 Waveform Support

* VCD dump for waveform analysis

---

##  Concepts Used

* Mealy FSM (Overlapping Sequence Detection)
* SystemVerilog OOP (Classes, Mailboxes)
* Assertions (Temporal Properties)
* Functional Coverage
* Self-checking Testbench

---

##  Tools Used

* EDA Playground
* QuestaSim / ModelSim
* Verilog & SystemVerilog

---

##  Project Structure

```
design.sv              # FSM Design

testbench.sv           # Includes all components

interface.sv           # Interface definition
transaction.sv         # Transaction class
generator.sv           # Stimulus generation
driver.sv              # Drives DUT inputs
input_monitor.sv       # Captures input
output_monitor.sv      # Captures output
scoreboard.sv          # Verification logic

environment.sv         # Connects components
test.sv                # Test control
top.sv                 # Top module (assertion + coverage)
```

---

##  How to Run

1. Open **EDA Playground**
2. Select:

   * Simulator: **QuestaSim / ModelSim**
   * Language: **SystemVerilog**
3. Add all `.sv` files
4. Run simulation

---

##  Expected Output

Console output includes:

```
PASS: 1011
ASSERTION PASS: 1011 detected correctly

====================================
FUNCTIONAL COVERAGE REPORT
====================================
Coverage = 100.00%
```

---

##  Objective

To demonstrate a **complete digital design and verification flow**, including:

* FSM design
* Automated checking (scoreboard)
* Assertion-based verification
* Functional coverage

---

##  Future Enhancements

* Add coverage for partial sequences (1, 10, 101)
* Extend to configurable sequence detection
* Convert to full **UVM-based testbench**

---

##  License

This project is for educational and learning purposes.

---
