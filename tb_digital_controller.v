`timescale 1ns/1ps
module tb_digital_controller;
    reg clk = 0;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer r, e, a, b, expected;
    integer errors = 0;

    digital_controller dut(
        .clk(clk), .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .output_y(output_y)
    );

    always #5 clk = ~clk;

    initial begin
        $display("reset enable A B | expected observed result");
        for (r=0; r<=1; r=r+1)
          for (e=0; e<=1; e=e+1)
            for (a=0; a<=1; a=a+1)
              for (b=0; b<=1; b=b+1) begin
                @(negedge clk);
                reset=r; enable=e; input_a=a; input_b=b;
                expected = ((!r) && e && a && b);
                @(posedge clk);
                #1;
                if (output_y !== expected) begin
                    $display("%0d      %0d      %0d %0d | %0d        %0b        FAIL",
                             r,e,a,b,expected,output_y);
                    errors = errors + 1;
                end else begin
                    $display("%0d      %0d      %0d %0d | %0d        %0b        PASS",
                             r,e,a,b,expected,output_y);
                end
              end
        if (errors == 0)
            $display("SUMMARY: PASS - all 16 combinations matched.");
        else
            $display("SUMMARY: FAIL - %0d mismatch(es).", errors);
        $finish;
    end
endmodule
