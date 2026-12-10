`timescale 1ns / 1ps

module sseg_driver_tb;

    reg clk = 0;
    reg reset_n = 0;

    reg [5:0] i0, i1, i2, i3;
    reg [5:0] i4, i5, i6, i7;

    wire [6:0] sseg;
    wire [7:0] AN;
    wire DP;

    integer errors = 0;
    integer i;

    sseg_driver #(
        .FINAL_VALUE(9)
    ) DUT (
        .clk(clk),
        .reset_n(reset_n),
        .i0(i0),
        .i1(i1),
        .i2(i2),
        .i3(i3),
        .i4(i4),
        .i5(i5),
        .i6(i6),
        .i7(i7),
        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

    always #5 clk = ~clk;

    function [6:0] hex_pattern;
        input [3:0] hex;
        begin
            case (hex)
                4'h0: hex_pattern = 7'b1000000;
                4'h1: hex_pattern = 7'b1111001;
                4'h2: hex_pattern = 7'b0100100;
                4'h3: hex_pattern = 7'b0110000;
                4'h4: hex_pattern = 7'b0011001;
                4'h5: hex_pattern = 7'b0010010;
                4'h6: hex_pattern = 7'b0000010;
                4'h7: hex_pattern = 7'b1111000;
                4'h8: hex_pattern = 7'b0000000;
                4'h9: hex_pattern = 7'b0010000;
                4'hA: hex_pattern = 7'b0001000;
                4'hB: hex_pattern = 7'b0000011;
                4'hC: hex_pattern = 7'b1000110;
                4'hD: hex_pattern = 7'b0100001;
                4'hE: hex_pattern = 7'b0000110;
                4'hF: hex_pattern = 7'b0001110;
            endcase
        end
    endfunction

    task check_digit;
        input integer digit;
        input [5:0] data;

        reg [7:0] expected_AN;
        reg [6:0] expected_sseg;

        begin
            if (data[5])
                expected_AN = ~(8'b00000001 << digit);
            else
                expected_AN = 8'b11111111;

            expected_sseg = hex_pattern(data[4:1]);

            if (DUT.count_out !== digit[2:0] ||
                AN !== expected_AN ||
                sseg !== expected_sseg ||
                DP !== data[0]) begin

                errors = errors + 1;

                $display("FAIL: Digit %0d", digit);
                $display("AN=%b Expected=%b",
                         AN, expected_AN);
                $display("sseg=%b Expected=%b",
                         sseg, expected_sseg);
                $display("DP=%b Expected=%b",
                         DP, data[0]);

            end else begin
                $display("PASS: Digit %0d", digit);
            end
        end
    endtask

    task scan_display;
        begin
            for (i = 0; i < 8; i = i + 1) begin

                #1;

                case (i)
                    0: check_digit(0, i0);
                    1: check_digit(1, i1);
                    2: check_digit(2, i2);
                    3: check_digit(3, i3);
                    4: check_digit(4, i4);
                    5: check_digit(5, i5);
                    6: check_digit(6, i6);
                    7: check_digit(7, i7);
                endcase

                repeat (10) @(negedge clk);
            end
        end
    endtask

    initial begin

        $display("===== LAB 5 PART 2 TEST =====");

        // Test 1: Display digits 0 through 7
        i0 = 6'b1_0000_1;
        i1 = 6'b1_0001_1;
        i2 = 6'b1_0010_1;
        i3 = 6'b1_0011_1;
        i4 = 6'b1_0100_1;
        i5 = 6'b1_0101_1;
        i6 = 6'b1_0110_1;
        i7 = 6'b1_0111_1;

        repeat (5) @(negedge clk);
        reset_n = 1;

        $display("TEST 1: Numbers 0 through 7");
        scan_display;

        // Test 2: Display hexadecimal 8 through F
        i0 = 6'b1_1000_0;
        i1 = 6'b1_1001_1;
        i2 = 6'b1_1010_0;
        i3 = 6'b1_1011_1;
        i4 = 6'b1_1100_0;
        i5 = 6'b1_1101_1;
        i6 = 6'b1_1110_0;
        i7 = 6'b1_1111_1;

        $display("TEST 2: HEX and decimal points");
        scan_display;

        // Test 3: Display 42 with unused digits off
        i0 = 6'b1_0010_1;
        i1 = 6'b1_0100_1;
        i2 = 6'b0_0000_1;
        i3 = 6'b0_0000_1;
        i4 = 6'b0_0000_1;
        i5 = 6'b0_0000_1;
        i6 = 6'b0_0000_1;
        i7 = 6'b0_0000_1;

        $display("TEST 3: Disabled digits");
        scan_display;

        $display("=============================");
        $display("Total errors = %0d", errors);
        $display("=============================");

        $finish;
    end

endmodule