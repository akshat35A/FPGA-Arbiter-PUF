# FPGA Arbiter Physical Unclonable Function
## Overview
Verilog educational prototype targeting Intel MAX 10 DE10-Lite. Ten challenge-controlled switching stages feed a race arbiter; a sequential controller collects ten response bits into a fingerprint.
## Architecture
```mermaid
flowchart LR
 A[Challenge controller] --> B[10-stage path network]
 B --> C[Arbiter]
 C --> D[Fingerprint register]
 D --> E[Analysis utility]
```
## RTL and verification
| File | Responsibility |
|---|---|
| rtl/arbiter_puf.v | Challenge-controlled straight/cross paths |
| rtl/puf_fingerprint.v | Launch and capture state machine |
| rtl/puf_top.v | Top-level integration |
| sim/tb_arbiter_puf.v | Structural stimulus |
| sim/tb_fingerprint.v | Controller assertions with mock response |
| tools/analyze.py | Intra/inter-device Hamming distance |
## Operation
The controller sets a challenge while launch is low, launches the transition, waits and captures a response. Ten fixed challenges produce a ten-bit register. A ten-stage PUF produces one response per challenge, not ten simultaneous independent bits.
## Quartus setup
See [FPGA setup](docs/FPGA_SETUP.md). Select the actual MAX 10 part, add RTL files and set puf_top as top. Board-specific pin constraints and physical routing are required. Synthesis may collapse logically identical paths; RTL simulation cannot establish physical entropy.
## Simulation
Run make test with Icarus Verilog or compile rtl/puf_fingerprint.v and sim/tb_fingerprint.v in ModelSim. The mock response validates controller sequencing only.
## Characterization
Collect CSV columns device,fingerprint, then run python tools/analyze.py measurements.csv. Intra-device Hamming distance measures repeatability and inter-device distance estimates separation. See [validation](docs/VALIDATION.md).
## Limitations
No verified bitstream, physical uniqueness, security strength or measured results. Ten bits are not sufficient for secure authentication. Reconstructed educational implementation, not recovered original HDL.
## References
[Terasic DE10-Lite](https://www.terasic.com.tw/) and [Intel FPGA documentation](https://www.intel.com/content/www/us/en/products/details/fpga.html). No external project code copied.
