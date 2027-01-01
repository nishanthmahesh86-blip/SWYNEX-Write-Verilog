`timescale 1ns/1ps

// Digital controller reconstructed from the supplied practice-data.csv.
// Inferred Boolean rule: output_y = ~reset & enable & input_a & input_b.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);
    assign output_y = (~reset) & enable & input_a & input_b;
endmodule
