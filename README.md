# 🧮 ALU (Arithmetic Logic Unit)

## 📘 Overview
This project implements a **4-bit Arithmetic Logic Unit (ALU)** using **Verilog HDL**, designed to perform arithmetic and logical operations.  
The ALU is a core building block of digital processors, responsible for executing mathematical and logical instructions.

---

## 🎯 Objectives
- Design and simulate a 4-bit ALU using **Verilog HDL**.
- Perform arithmetic operations (Addition, Subtraction) and logical operations (AND, OR, XOR, NOT).
- Validate functionality through **testbench simulation** and waveform analysis.
- Implement and verify **overflow detection** for signed arithmetic.

---

## ⚙️ Tools & Technologies
| Category | Tools / Technologies |
|-----------|----------------------|
| HDL | Verilog |
| Simulation | ModelSim / Vivado |
| Hardware | FPGA / Breadboard (optional) |
| ICs | 74xx Series (for hardware prototype) |
| Verification | Testbench + Waveform Analysis |

---

## 🧩 Functional Description
The ALU accepts two 4-bit inputs (`A` and `B`) and a 3-bit control signal (`opcode`) that determines the operation to be performed.

| Opcode | Operation | Description |
|--------|------------|-------------|
| 000 | Addition | Adds A and B |
| 001 | Subtraction | Subtracts B from A |
| 010 | AND | Bitwise AND |
| 011 | OR | Bitwise OR |
| 100 | XOR | Bitwise XOR |
| 101 | NOT | Bitwise NOT of A |

---

## 🧠 Design Logic
- **Combinational Logic:** Implements arithmetic and logical operations using case statements.  
- **Flags:**  
  - **Carry Flag:** Indicates carry-out in addition/subtraction.  
  - **Zero Flag:** High when result = 0.  
  - **Overflow Flag:** Detects signed overflow when the result sign bit differs unexpectedly from inputs.  

---

## 🧪 Simulation & Verification
- **Testbench:** Stimulated all opcode combinations with varied inputs.  
- **Waveform Analysis:** Verified correct output transitions and flag behavior.  
- **Overflow Check:** Confirmed overflow occurs when adding two numbers of the same sign results in a different sign bit (e.g., `011 + 010 = 101` in 3-bit signed arithmetic).  

---

## 📊 Example Verilog Code
```verilog
module ALU (
  input  [3:0] A, B,
  input  [2:0] opcode,
  output reg [3:0] result,
  output reg carry, zero, overflow
);
  always @(*) begin
    case(opcode)
      3'b000: {carry, result} = A + B;   // Addition
      3'b001: {carry, result} = A - B;   // Subtraction
      3'b010: result = A & B;            // AND
      3'b011: result = A | B;            // OR
      3'b100: result = A ^ B;            // XOR
      3'b101: result = ~A;               // NOT
      default: result = 4'b0000;
    endcase

    zero = (result == 4'b0000);

    // Overflow detection for signed addition/subtraction
    if (opcode == 3'b000) // Addition
      overflow = (A[3] == B[3]) && (result[3] != A[3]);
    else if (opcode == 3'b001) // Subtraction
      overflow = (A[3] != B[3]) && (result[3] != A[3]);
    else
      overflow = 0;
  end
endmodule
