`timescale 1ns / 1ps

module first_sseg_driver(
    input wire [2:0] active_digit,
    input wire [3:0] num,
    input wire DP_ctrl,
    output wire [6:0] sseg,
    output wire [7:0] AN,
    output wire DP
);

    wire [0:7] decoder_out;

    decoder_generic #(.N(3)) decoder (
        .w(active_digit),
        .en(1'b1),
        .y(decoder_out)
    );

    hex2sseg converter (
        .hex(num),
        .sseg(sseg)
    );

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : anode_control
            assign AN[i] = ~decoder_out[i];
        end
    endgenerate

    assign DP = ~DP_ctrl;

endmodule