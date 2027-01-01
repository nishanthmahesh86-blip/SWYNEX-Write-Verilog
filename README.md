# Digital Controller – Testbench Simulation

## Contents
- `digital_controller.v` – combinational controller design.
- `testbench.v` – testbench for all 16 supplied practice rows plus 3 clearly labeled synthetic tests.
- `practice-data.csv` – original supplied practice data (unchanged).
- `data-dictionary.csv` – original supplied field guide (unchanged).
- `validation-template.csv` – supplied validation template (unchanged).
- `validation-record.csv` – validation plan and expected results; observed results are intentionally left pending until a simulator is run.
- `assumptions-and-limitations.md` – design decisions and limitations.

## Inferred controller rule
The 16 supplied records support this Boolean expression:

`output_y = (~reset) & enable & input_a & input_b`

The output is 1 only when reset=0, enable=1, input_a=1 and input_b=1. This rule matches all 16 supplied expected_output values.

## Run with Icarus Verilog (local)
Install Icarus Verilog, then run from this folder:

```bash
iverilog -g2012 -o sim.out digital_controller.v testbench.v
vvp sim.out
```

The console prints one PASS/FAIL line per test and a summary. Save the console output as simulation evidence after actually running it.

## Run with EDA Playground
1. Open https://www.edaplayground.com/
2. Choose Icarus Verilog as the simulator and Verilog as the language.
3. Paste `digital_controller.v` into the Design pane.
4. Paste `testbench.v` into the Testbench pane.
5. Click Run and inspect the console.
6. Capture a readable screenshot of the actual output for submission.

## Important
This archive contains source files and a reproducible testbench. No simulator is bundled. Do not claim simulation has passed until you run it and verify the console output. The `SYN_` tests are synthetic additions, not rows from the supplied practice data.
