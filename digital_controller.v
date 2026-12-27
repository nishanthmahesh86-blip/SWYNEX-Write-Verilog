// Digital Controller - Task 1
// Assumption: synchronous active-HIGH reset, sampled on posedge clk.
// Enable, input_a and input_b must be stable around the sampling edge.
module digital_controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  output_y
);
    always @(posedge clk) begin
        if (reset)
            output_y <= 1'b0;
        else
            output_y <= enable & input_a & input_b;
    end
endmodule
