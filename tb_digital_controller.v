`timescale 1ns/1ps

module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer errors;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    task check_binary;
        input expected;
        input [8*40-1:0] label;
        begin
            #1;
            if (output_y !== expected) begin
                $display("FAIL: %0s expected=%b observed=%b", label, expected, output_y);
                errors = errors + 1;
            end else begin
                $display("PASS: %0s expected=%b observed=%b", label, expected, output_y);
            end
        end
    endtask

    initial begin
        errors = 0;

        // T01: Normal enabled case, all conditions satisfied.
        reset=0; enable=1; input_a=1; input_b=1;
        check_binary(1'b1, "T01 normal");

        // T02: Missing input_a is represented as X. With the other
        // conditions active, the output should remain unknown (X).
        reset=0; enable=1; input_a=1'bx; input_b=1;
        #1;
        if (output_y !== 1'bx) begin
            $display("FAIL: T02 missing input expected=x observed=%b", output_y);
            errors = errors + 1;
        end else begin
            $display("PASS: T02 missing input expected=x observed=x");
        end

        // T03: Reset has priority and forces output low, even when
        // enable and both data inputs are high.
        reset=1; enable=1; input_a=1; input_b=1;
        check_binary(1'b0, "T03 reset constraint");

        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TESTS FAILED: %0d error(s)", errors);
        $finish;
    end
endmodule
