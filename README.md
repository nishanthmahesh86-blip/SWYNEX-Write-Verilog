# Digital Controller (Simulated) — Verilog Task 2

## 1. Project summary
This project implements a small combinational digital controller using the supplied fictional/synthetic practice data.

## 2. Input fields and assumptions
The supplied CSV contains 16 records and these fields: `case_id`, `reset`, `enable`, `input_a`, `input_b`, `expected_output`.
- `case_id` is an identifier and is preserved as text.
- `reset`, `enable`, `input_a`, `input_b`, and `expected_output` are 1-bit logic values in the supplied dataset.
- `reset=1` is treated as an active-high reset and forces the output to 0.
- When reset is 0, output is 1 only if enable, input_a, and input_b are all 1.
- Missing input in the testbench is represented as Verilog `1'bx` (unknown), not silently replaced with 0.
- The CSV does not explicitly state a functional equation. The equation below is inferred because it matches all 16 supplied records.

## 3. Logic equation
`output_y = (~reset) & enable & input_a & input_b`

## 4. Original-to-output workflow
1. Read the supplied `practice-data.csv` and `data-dictionary.csv`.
2. Preserve the original field names and case IDs.
3. Compare all 16 expected outputs against the inferred equation.
4. Implement the equation in `digital_controller.v`.
5. Use `tb_digital_controller.v` to test a normal case, a missing-input case, and reset-priority case.
6. Record test expectations and evidence in `validation-results.csv`.

`practice-data-working.csv` is a separate working copy with `calculated_output` and `match` columns added. The original uploaded CSV is not modified.

## 5. Validation and evidence status
All 16 supplied rows match the inferred equation in the working truth-table check.
The validation CSV contains three required scenarios. Important: this environment did not have a Verilog simulator installed, so the `observed` values are reference/logic-analysis results, not captured simulator output. Do not present them as simulator-run evidence. Run the included testbench in Icarus Verilog (or another simulator) and save the console output as final simulation evidence.

## 6. Run the Verilog testbench
With Icarus Verilog installed, run from this folder:

```bash
iverilog -g2012 -o controller_sim digital_controller.v tb_digital_controller.v
vvp controller_sim
```

Expected console output includes PASS for T01, T02 and T03, followed by `ALL TESTS PASSED`.

## 7. Limitations
- This is a simulated combinational controller, not a physical circuit or client system.
- No clock or sequential state is specified by the task data, so no clocked logic was invented.
- The behavior is inferred from the supplied 16 rows; the CSV does not provide a prose specification.
- The unknown (`x`) case models missing/indeterminate input in simulation. Real hardware voltage levels are not represented by `x`.
