# Task 1 - Digital Controller: Specify Logic

## 1. Objective
Specify the behaviour of a simulated digital controller, provide its truth table, document clock/reset assumptions, and validate the logic.

## 2. Supplied inputs
- `practice-data.csv`: original 16 practice records.
- `data-dictionary.csv`: supplied field definitions.
- `validation-template.csv`: original blank validation template.

The original CSV files are preserved unchanged in this folder. The records are fictional practice data.

## 3. Logic specification
Inputs: `reset`, `enable`, `input_a`, `input_b`  
Output: `output_y`

Boolean expression:

`output_y = NOT reset AND enable AND input_a AND input_b`

The output is 1 only when reset=0, enable=1, input_a=1 and input_b=1. For all other valid binary combinations, output_y=0.

## 4. Truth table
See `truth_table.csv` for all 16 combinations.

## 5. Assumptions and decisions
1. All four input signals are binary and may contain only 0 or 1.
2. Reset is active HIGH: reset=1 forces output_y to 0.
3. Reset is assumed synchronous and is sampled on the rising edge of `clk`.
4. When reset=0, output_y is the AND of enable, input_a and input_b.
5. Inputs are assumed stable around the rising clock edge (setup/hold requirement).
6. The supplied CSV has no clock field and does not specify reset timing. The synchronous, rising-edge assumption is therefore a design assumption for this exercise, not a fact supplied by the dataset.
7. Missing or non-binary inputs are rejected. No missing value is silently replaced.

## 6. Tools and reproduction
- Python 3 and pandas are used to check the supplied CSV and generate validation output.
- `controller_sim.py` is a small reference model. Run with: `python controller_sim.py`
- `digital_controller.v` is the synthesizable-style Verilog RTL specification.
- `tb_digital_controller.v` is a testbench intended for an HDL simulator such as Icarus Verilog or ModelSim. If Icarus Verilog is installed, run:
  - `iverilog -o controller_test digital_controller.v tb_digital_controller.v`
  - `vvp controller_test`

## 7. Validation results
- `working_output.csv` contains the original rows plus observed outputs and PASS/FAIL comparison.
- `validation_results.csv` and `validation-template-completed.csv` record normal, missing-input and constraint-violation tests.
- `validation_log.txt` records the observed results.
- The supplied 16 records are compared against the specified Boolean expression. See the log for case-by-case results.

## 8. Limitations
- This is a functional logic specification, not a physical chip implementation.
- No timing delay, propagation delay, metastability, reset recovery/removal, power, area or physical design analysis is included.
- The source data does not define clock frequency, reset synchrony or setup/hold numbers; assumptions above are adopted for a reproducible simulation.
- The missing-input and invalid-value cases are software-level input-validation checks; they are not binary hardware signal values in a real two-state RTL simulation.

## 9. Submission contents
Submit this folder (or its ZIP) with the original input CSVs, truth table, working output, validation evidence, RTL, testbench and this README.
