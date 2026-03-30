# RISC-V RV32I Processor in VHDL

A VHDL implementation of the RISC-V RV32I base integer instruction set, developed as part of an academic processor design project in a group of two at TU Munich. The repo contains three independent sub-projects covering different design methodologies and memory architectures.

---

## Repository Structure

```
RISCV/
├── Functional_RISCV_Design/     # Behavioral model of the RV32I processor
├── Structural_RISCV_Design/     # RTL Design of the RV32I processor
└── Two_Type_Memory_Model/       # Integer vs. Bit vector memory model comparison
```

### `Functional_RISCV_Design`
A behavioral (functional) VHDL description of the RV32I processor. The design prioritizes readability and simulation correctness, expressing processor behavior at a high level of abstraction without explicit structural decomposition.

### `Structural_RISCV_Design`
A structural VHDL implementation that explicitly instantiates and connects hardware components — ALU, register file, control unit, data path, etc. This approach reflects how the design would be realized at the gate/RTL level and is more representative of a synthesizable implementation.

### `Two_Type_Memory_Model`
Implements and compares two VHDL models of a 4096x12-bit RAM, differing in how the memory array is indexed:
- **12-dimensional bit index** — memory array indexed using a 12-bit vector, with each bit dimension explicitly typed
- **1-dimensional integer index** — memory array indexed using a single integer (via `IEEE.numeric_std.to_integer`)

Both models share the same entity declaration and port interface (`data_in`, `addr`, `w_en`, `data_out`). A shared testbench writes the address value into each corresponding memory cell across both RAMs in parallel, then reads back and asserts that both models return identical values. A top-level entity instantiates and connects all three models.

---

## ISA Coverage

The designs target the **RV32I** base integer ISA, which includes:

| Category | Instructions |
|---|---|
| Arithmetic / Logic | `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLL`, `SRL`, `SRA`, `SLT`, `SLTU` |
| Immediate variants | `ADDI`, `ANDI`, `ORI`, `XORI`, `SLLI`, `SRLI`, `SRAI`, `SLTI`, `SLTIU` |
| Load / Store | `LW`, `LH`, `LB`, `LHU`, `LBU`, `SW`, `SH`, `SB` |
| Branch | `BEQ`, `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU` |
| Jump | `JAL`, `JALR` |
| Upper immediate | `LUI`, `AUIPC` |

---

## Tools & Requirements

- **HDL**: VHDL (IEEE 1076)
- **Simulation & Synthesis**: Xilinx Vivado

---

## Design Notes

- The structural and functional models are designed to be **functionally equivalent** — both implement the same RV32I behavior, just at different abstraction levels.
- The memory model comparison in `Two_Type_Memory_Model` highlights the trade-offs in instruction/data bus width, access conflicts, and pipeline implications.
- Designs were verified through VHDL testbenches targeting representative RV32I instruction sequences.

---

## Author

**Melis Cetinkaya**
M.Sc. Electrical and Computer Engineering, TU Munich
[github.com/melis-cetinkaya](https://github.com/melis-cetinkaya)
