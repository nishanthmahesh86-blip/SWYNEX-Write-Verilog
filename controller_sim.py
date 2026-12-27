"""
Digital Controller - Task 1 reference simulator
Logic: output_y = NOT reset AND enable AND input_a AND input_b
Inputs are binary (0 or 1). Missing/non-binary values are rejected.
"""
def controller_output(reset, enable, input_a, input_b):
    values = {
        "reset": reset,
        "enable": enable,
        "input_a": input_a,
        "input_b": input_b,
    }
    for name, value in values.items():
        if value is None or value == "":
            raise ValueError(f"{name} is missing")
        if value not in (0, 1):
            raise ValueError(f"{name}={value} is outside the allowed binary domain {{0, 1}}")
    return int((reset == 0) and (enable == 1) and
               (input_a == 1) and (input_b == 1))


if __name__ == "__main__":
    examples = [
        ("V01 normal", 0, 1, 1, 1),
        ("V02 reset active", 1, 1, 1, 1),
        ("V03 disabled", 0, 0, 1, 1),
    ]
    for label, reset, enable, a, b in examples:
        print(f"{label}: output_y={controller_output(reset, enable, a, b)}")

    for label, args in [
        ("V04 missing input", (0, 1, None, 1)),
        ("V05 invalid binary input", (0, 1, 2, 1)),
    ]:
        try:
            controller_output(*args)
        except ValueError as exc:
            print(f"{label}: REJECTED ({exc})")
