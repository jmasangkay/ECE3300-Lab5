`timescale 1ns / 1ps

module mux_8x1_6bit(
    input wire [5:0] i0,
    input wire [5:0] i1,
    input wire [5:0] i2,
    input wire [5:0] i3,
    input wire [5:0] i4,
    input wire [5:0] i5,
    input wire [5:0] i6,
    input wire [5:0] i7,
    input wire [2:0] s,
    output reg [5:0] d_out
);

    always @(*) begin
        case (s)
            3'b000: d_out = i0;
            3'b001: d_out = i1;
            3'b010: d_out = i2;
            3'b011: d_out = i3;
            3'b100: d_out = i4;
            3'b101: d_out = i5;
            3'b110: d_out = i6;
            3'b111: d_out = i7;
            default: d_out = 6'b000000;
        endcase
    end

endmodule