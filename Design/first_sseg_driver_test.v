`timescale 1ns / 1ps

module first_sseg_driver_test #(
    parameter FINAL_VALUE = 99999
)(
    input wire clk,
    input wire reset_n,
    output wire [6:0] sseg,
    output wire [7:0] AN,
    output wire DP
);

    wire done;
    wire [2:0] count_out;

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

    first_sseg_driver driver (
        .active_digit(count_out),
        .num({1'b0, count_out}),
        .DP_ctrl(1'b1),
        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

endmodule