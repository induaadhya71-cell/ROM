# 16x8 ROM using Verilog

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Simulation](https://img.shields.io/badge/Simulation-Icarus%20Verilog-green)
![Waveform](https://img.shields.io/badge/Waveform-GTKWave-orange)

## 📌 Project Overview

This project implements a **16×8 Read-Only Memory (ROM)** using Verilog HDL.

ROM is a type of memory in which data is stored at predefined memory locations and can be read using an address.

In this project:

* There are **16 memory locations**.
* Each memory location stores **8 bits** of data.
* A **4-bit address** is used to select one of the 16 locations.
* The stored data is available at the output.

Since a 4-bit address can represent 16 different values:

```text
2^4 = 16
```

the ROM contains 16 locations.

---

## 🎯 Objectives

* Understand the basic concept of Read-Only Memory.
* Design a 16×8 ROM using Verilog HDL.
* Store predefined data values in the ROM.
* Read data using a 4-bit address.
* Create a Verilog testbench.
* Test all 16 memory locations.
* Generate and analyze a simulation waveform.

---

## 🔧 Design Specifications

| Parameter           | Description    |
| ------------------- | -------------- |
| Memory Type         | ROM            |
| Memory Size         | 16 × 8         |
| Number of Locations | 16             |
| Address Width       | 4 bits         |
| Data Width          | 8 bits         |
| Write Operation     | Not supported  |
| HDL                 | Verilog        |
| Simulator           | Icarus Verilog |
| Waveform Viewer     | GTKWave        |

---

## 📐 Block Diagram

```text
                 ┌───────────────────┐
                 │                   │
 Address[3:0] ──►│                   │
                 │      16 x 8       │───► Data[7:0]
                 │       ROM         │
                 │                   │
                 └───────────────────┘
```

The 4-bit address selects one of the 16 memory locations, and the corresponding 8-bit data is produced at the output.

---

## ⚙️ Working Principle

A ROM contains predefined data.

When an address is applied:

1. The address is decoded.
2. The corresponding memory location is selected.
3. The stored 8-bit data is provided at the output.

For example:

```text
Address = 4'h0  → Data = 8'h10
Address = 4'h1  → Data = 8'h21
Address = 4'h2  → Data = 8'h32
```

---

## 📊 ROM Memory Map

| Address |  Data  |
| :-----: | :----: |
|  `0x0`  | `0x10` |
|  `0x1`  | `0x21` |
|  `0x2`  | `0x32` |
|  `0x3`  | `0x43` |
|  `0x4`  | `0x54` |
|  `0x5`  | `0x65` |
|  `0x6`  | `0x76` |
|  `0x7`  | `0x87` |
|  `0x8`  | `0x98` |
|  `0x9`  | `0xA9` |
|  `0xA`  | `0xBA` |
|  `0xB`  | `0xCB` |
|  `0xC`  | `0xDC` |
|  `0xD`  | `0xED` |
|  `0xE`  | `0xFE` |
|  `0xF`  | `0xFF` |

---

## 💻 Verilog Implementation

The ROM is implemented using a Verilog `case` statement.

```verilog
always @(*) begin

    case (address)

        4'h0: data = 8'h10;
        4'h1: data = 8'h21;
        4'h2: data = 8'h32;
        4'h3: data = 8'h43;
        4'h4: data = 8'h54;
        4'h5: data = 8'h65;
        4'h6: data = 8'h76;
        4'h7: data = 8'h87;
        4'h8: data = 8'h98;
        4'h9: data = 8'hA9;
        4'hA: data = 8'hBA;
        4'hB: data = 8'hCB;
        4'hC: data = 8'hDC;
        4'hD: data = 8'hED;
        4'hE: data = 8'hFE;
        4'hF: data = 8'hFF;

    endcase

end
```

---

## 🧪 Testbench

The testbench tests every possible address from `0x0` to `0xF`.

The following operations are performed:

1. Address `0x0` is applied.
2. The corresponding data is checked.
3. The address is changed sequentially.
4. All 16 addresses are tested.
5. A VCD waveform is generated.

---

## ▶️ Simulation

### Step 1: Compile

From the project root:

```bash
iverilog -o rom_sim src/rom16x8.v testbench/rom16x8_tb.v
```

### Step 2: Run

```bash
vvp rom_sim
```

The simulation generates:

```text
waveform.vcd
```

### Step 3: Open waveform

```bash
gtkwave waveform.vcd
```

Add:

```text
address
data
```

to the waveform viewer.

---

## 📈 Expected Simulation Result

The simulation should show the following relationship:

```text
Address    Data
----------------
0000       10
0001       21
0010       32
0011       43
0100       54
0101       65
0110       76
0111       87
1000       98
1001       A9
1010       BA
1011       CB
1100       DC
1101       ED
1110       FE
1111       FF
```

This confirms that the ROM correctly returns the predefined data for each address.

---

## 📸 Simulation Waveform

After running the simulation in GTKWave, take a screenshot and save it as:

```text
simulation/rom_waveform.png
```

Add it to this README using:

```markdown
![ROM Simulation](simulation/rom_waveform.png)
```

---

## 📁 Project Structure

```text
16x8-rom-verilog/
│
├── README.md
│
├── src/
│   └── rom16x8.v
│
├── testbench/
│   └── rom16x8_tb.v
│
└── simulation/
    ├── waveform.vcd
    └── rom_waveform.png
```

---

## 🛠️ Tools Used

* **Verilog HDL** – Hardware description
* **Icarus Verilog** – Simulation
* **GTKWave** – Waveform visualization
* **Git** – Version control
* **GitHub** – Project hosting

---

## 🌐 Applications of ROM

ROM is commonly used for:

* Firmware storage
* Lookup tables
* Microprogram storage
* Boot programs
* Character generators
* Embedded systems
* Control systems
* Fixed mathematical functions

---

## ✅ Advantages

* Data remains predefined.
* No write circuitry is required for normal ROM operation.
* Useful for storing permanent or fixed data.
* Simple to implement for small lookup tables.
* Provides predictable output for each address.

---

## ⚠️ Limitations

* Data cannot normally be changed during operation.
* A larger ROM requires more memory resources.
* This project uses fixed data values for demonstration purposes.

---

## 🏁 Conclusion

A **16×8 ROM** was successfully designed using Verilog HDL.

The design contains 16 memory locations, with each location storing 8 bits of predefined data. A 4-bit address is used to select a memory location and read its corresponding data.

The testbench verifies all 16 addresses, and the simulation waveform confirms that the correct data is produced for each address.

This project demonstrates the basic operation of memory addressing and data retrieval in digital systems.
