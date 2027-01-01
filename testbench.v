`timescale 1ns/1ps

module testbench;
    reg reset, enable, input_a, input_b;
    wire output_y;

    integer pass_count = 0;
    integer fail_count = 0;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    // 8-byte label so IDs such as T01 print completely with %s.
    task check_case;
        input [8*8-1:0] id;
        input r, e, a, b, expected;
        begin
            reset = r;
            enable = e;
            input_a = a;
            input_b = b;
            #10;
            if (output_y === expected) begin
                $display("%0s,PASS,expected=%b,observed=%b", id, expected, output_y);
                pass_count = pass_count + 1;
            end else begin
                $display("%0s,FAIL,expected=%b,observed=%b", id, expected, output_y);
                fail_count = fail_count + 1;
            end
        end
    endtask

    initial begin
        $display("case_id,result,details");
        // All 16 supplied rows from practice-data.csv, in original order.
        check_case("T01", 0,0,0,0,0);
        check_case("T02", 0,0,0,1,0);
        check_case("T03", 0,0,1,0,0);
        check_case("T04", 0,0,1,1,0);
        check_case("T05", 0,1,0,0,0);
        check_case("T06", 0,1,0,1,0);
        check_case("T07", 0,1,1,0,0);
        check_case("T08", 0,1,1,1,1);
        check_case("T09", 1,0,0,0,0);
        check_case("T10", 1,0,0,1,0);
        check_case("T11", 1,0,1,0,0);
        check_case("T12", 1,0,1,1,0);
        check_case("T13", 1,1,0,0,0);
        check_case("T14", 1,1,0,1,0);
        check_case("T15", 1,1,1,0,0);
        check_case("T16", 1,1,1,1,0);

        // Additional synthetic validation cases (not in the supplied CSV).
        // Missing/unknown input: expected output is unknown (X).
        check_case("SYN_MISSING", 0,1,1,1'bx,1'bx);
        // High-impedance input: expected output resolves to unknown (X).
        check_case("SYN_HIGH_Z", 0,1,1,1'bz,1'bx);
        // Constraint case: reset asserted must force output low.
        check_case("SYN_RESET", 1,1,1,1,0);

        $display("SUMMARY,PASS=%0d,FAIL=%0d", pass_count, fail_count);
        if (fail_count == 0)
            $display("SIMULATION_STATUS,ALL_TESTS_PASSED");
        else
            $display("SIMULATION_STATUS,FAILURES_DETECTED");
        $finish;
    end
endmodule
