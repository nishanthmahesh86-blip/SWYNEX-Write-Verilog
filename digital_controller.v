// Digital Controller - simulated practice project
// Function inferred from the 16 supplied synthetic practice records:
// output = NOT reset AND enable AND input_a AND input_b
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);
    assign output_y = (~reset) & enable & input_a & input_b;
endmodule
