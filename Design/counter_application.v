`timescale 1ns / 1ps

module counter_application #(
    parameter FINAL_VALUE = 99999
)(
    input wire clk,
    input wire reset_n,
    input wire up,
    input wire down,
    input wire load,
    input wire [7:0] SW,

    output wire [6:0] sseg,
    output wire [7:0] AN,
    output wire DP
);

    wire up_out;
    wire down_out;
    wire count_up;
    wire enable;
    wire [7:0] count;
    wire [11:0] bcd;

    button up_button (
        .clk(clk),
        .in(up),
        .out(up_out)
    );

    button down_button (
        .clk(clk),
        .in(down),
        .out(down_out)
    );

    assign count_up = up_out & ~down_out;
    assign enable = up_out | down_out | load;

    udl_counter #(
        .BITS(8)
    ) counter (
        .clk(clk),
        .reset_n(reset_n),
        .enable(enable),
        .up(count_up),
        .load(load),
        .D(SW),
        .Q(count)
    );

    bin2bcd converter (
        .bin(count),
        .bcd(bcd)
    );

    sseg_driver #(
        .FINAL_VALUE(FINAL_VALUE)
    ) display (
        .clk(clk),
        .reset_n(reset_n),

        .i0({1'b1, bcd[3:0], 1'b1}),
        .i1({1'b1, bcd[7:4], 1'b1}),
        .i2({1'b1, bcd[11:8], 1'b1}),

        .i3(6'b000000),
        .i4(6'b000000),
        .i5(6'b000000),
        .i6(6'b000000),
        .i7(6'b000000),

        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

endmodule