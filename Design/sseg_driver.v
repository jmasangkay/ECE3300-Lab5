`timescale 1ns / 1ps

module sseg_driver #(
    parameter FINAL_VALUE = 99999
)(
    input wire clk,
    input wire reset_n,

    input wire [5:0] i0,
    input wire [5:0] i1,
    input wire [5:0] i2,
    input wire [5:0] i3,
    input wire [5:0] i4,
    input wire [5:0] i5,
    input wire [5:0] i6,
    input wire [5:0] i7,

    output wire [6:0] sseg,
    output wire [7:0] AN,
    output wire DP
);

    wire done;
    wire [2:0] count_out;
    wire [5:0] d_out;
    wire [0:7] decoder_out;

    timer_parameter #(
        .FINAL_VALUE(FINAL_VALUE)
    ) timer (
        .clk(clk),
        .reset_n(reset_n),
        .enable(1'b1),
        .done(done)
    );

    udl_counter #(
        .BITS(3)
    ) counter (
        .clk(clk),
        .reset_n(reset_n),
        .enable(done),
        .up(1'b1),
        .load(1'b0),
        .D(3'b000),
        .Q(count_out)
    );

    mux_8x1_6bit mux (
        .i0(i0),
        .i1(i1),
        .i2(i2),
        .i3(i3),
        .i4(i4),
        .i5(i5),
        .i6(i6),
        .i7(i7),
        .s(count_out),
        .d_out(d_out)
    );

    decoder_generic #(
        .N(3)
    ) decoder (
        .w(count_out),
        .en(d_out[5]),
        .y(decoder_out)
    );

    hex2sseg converter (
        .hex(d_out[4:1]),
        .sseg(sseg)
    );

    genvar i;

    generate
        for (i = 0; i < 8; i = i + 1) begin : anode_control
            assign AN[i] = ~decoder_out[i];
        end
    endgenerate

    assign DP = d_out[0];

endmodule