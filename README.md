# 🔧 CRC16 Multi-Bit Fault Masking with STIL Export

This project demonstrates a **multi-bit fault masking** technique applied to a parallel CRC16 generator. The design allows custom fault injection via `fault_mask` and `fault_value`, enabling robust DFT (Design for Testability) and validation workflows.

---

## 📁 Files Included

| File | Description |
|------|-------------|
| `crc16_fault_multibit.v` | Verilog module with multi-bit fault masking logic |
| `testbench_multibit.sv` | SystemVerilog testbench that drives various fault injection scenarios |
| `crc_multibit_output.csv` | Simulation output in CSV format: `Time_ns`, `Data_in`, `FaultMask`, `FaultValue`, `CRC_out` |
| `crc_multibit_csv_to_stil.py` | Python script that converts CSV output to STIL pattern format |
| `crc_multibit_output.stil` | Auto-generated STIL file representing fault-masked CRC test patterns |
| `crc_multibit.PNG` | GTKWave screenshot showing waveform of fault injection and response |

---

## 🧠 Design Description

The CRC generator allows injection of multi-bit faults:

- `fault_mask[15:0]`: Specifies which bits in the data are affected.
- `fault_value[15:0]`: Specifies the value to be forced on the masked bits.

**Example**  
To force bits [3:0] of input to `4'b1010`:
- `fault_mask = 16'h000F`
- `fault_value = 16'h000A`

Injected data:  
```

data\_faulted = (data\_in & \~fault\_mask) | (fault\_value & fault\_mask)

````

---

## 🧪 Output: CSV Sample

| Time_ns | Data_in | FaultMask | FaultValue | CRC_out |
|---------|---------|-----------|------------|----------|
| 15000   | a5a5    | 0         | 0          | ffff     |
| 35000   | 1234    | 000f      | 000a       | fffe     |
| 55000   | 0f0f    | 00ff      | 0055       | efdd     |
| 75000   | ffff    | ffff      | aaaa       | cf9b     |
| 95000   | 8000    | 8000      | 0000       | 9f36     |
| 115000  | 0001    | 8000      | 8000       | 2e4d     |

---

## 🧾 STIL Generation

Run the Python script to generate a valid **STIL test pattern**:

```bash
python crc_multibit_csv_to_stil.py
````

This creates `crc_multibit_output.stil` using values from the CSV.

---

## 📷 Waveform (GTKWave View)

Below is the waveform showing multiple bit fault injections and their CRC outputs using GTKWave:

![CRC Multi-bit Fault Injection](./crc_multibit.PNG)

---

## ✅ Use Cases

* Evaluate DFT coverage under multi-bit fault conditions
* Export STIL patterns for ATE test integration
* Prototype fault-tolerant encoding structures

---

## 🔗 Related Repos

* ✅ [`crc16_fault_injection`](https://github.com/mstarefinaktar/crc16_fault_injection): Basic fault modeling for single stuck-at fault
* ✅ [`crc16_fault_sweep`](https://github.com/mstarefinaktar/crc16_fault_sweep): Parametric sweeping of all fault bit positions
* ✅ [`crc16_dft_scan_timing`](https://github.com/mstarefinaktar/crc16_dft_scan_timing): Scan chain logic with scan-out readout and STIL generation

---





