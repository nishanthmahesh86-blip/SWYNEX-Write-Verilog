# Assumptions, decisions and limitations

1. The design is reconstructed because no preceding task output was supplied with this task.
2. The Boolean rule is inferred from the supplied 16-row practice dataset: `output_y = (~reset) & enable & input_a & input_b`.
3. `reset` is treated as active-high: when reset=1, output_y=0.
4. `enable`, `input_a` and `input_b` are one-bit signals.
5. The design is combinational; no clock or state is specified in the supplied task files.
6. The testbench waits 10 ns after applying each vector before checking the output.
7. The 16 supplied rows are reproduced in the testbench in their original order.
8. Three extra synthetic tests are included: an unknown input (`X`), a high-impedance input (`Z`), and reset asserted while the other inputs are high.
9. For the unknown and high-impedance synthetic cases, the expected output is `X`. The testbench uses case equality (`===`) so an expected X can be checked deliberately.
10. Limitations: the task files do not define a clocked controller, timing constraints, a target FPGA/ASIC, or behavior beyond the supplied truth-table pattern. This is a minimal combinational reconstruction, not a production design.
11. No real client data, credentials or personal information are used.
