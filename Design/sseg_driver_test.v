`timescale 1ns / 1ps

module sseg_driver_test(
    input wire clk,
    input wire reset_n,
    output wire [6:0] sseg,
    output wire [7:0] AN,
    output wire DP
);

    sseg_driver #(
        .FINAL_VALUE(99999)
    ) driver (
        .clk(clk),
        .reset_n(reset_n),

        .i0(6'b1_1000_1),
        .i1(6'b1_0111_1),
        .i2(6'b1_0110_1),
        .i3(6'b1_0101_1),
        .i4(6'b1_0100_1),
        .i5(6'b1_0011_1),
        .i6(6'b1_0010_1),
        .i7(6'b1_0001_1),

        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

endmodule