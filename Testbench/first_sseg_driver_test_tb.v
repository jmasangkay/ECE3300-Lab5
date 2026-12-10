`timescale 1ns / 1ps

module first_sseg_driver_test_tb;

    reg clk = 0;
    reg reset_n = 0;

    wire [6:0] sseg;
    wire [7:0] AN;
    wire DP;

    integer errors = 0;
    integer i;

    reg [6:0] expected_sseg;
    reg [7:0] expected_AN;

    first_sseg_driver_test #(
        .FINAL_VALUE(9)
    ) DUT (
        .clk(clk),
        .reset_n(reset_n),
        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

    always #5 clk = ~clk;

    task check_digit;
        input integer digit;

        begin
            expected_AN = ~(8'b00000001 << digit);

            case (digit)
                0: expected_sseg = 7'b1000000;
                1: expected_sseg = 7'b1111001;
                2: expected_sseg = 7'b0100100;
                3: expected_sseg = 7'b0110000;
                4: expected_sseg = 7'b0011001;
                5: expected_sseg = 7'b0010010;
                6: expected_sseg = 7'b0000010;
                7: expected_sseg = 7'b1111000;
            endcase

            if (DUT.count_out !== digit[2:0] ||
                AN !== expected_AN ||
                sseg !== expected_sseg ||
                DP !== 1'b0) begin

                errors = errors + 1;

                $display("FAIL: Digit %0d", digit);
                $display("Count=%d AN=%b sseg=%b DP=%b",
                         DUT.count_out, AN, sseg, DP);

            end else begin

                $display("PASS: Digit %0d", digit);

            end
        end
    endtask

    initial begin

        $display("===== LAB 5 PART 1 TEST =====");

        repeat (5) @(negedge clk);
        reset_n = 1;

        #1;
        check_digit(0);

        for (i = 1; i <= 8; i = i + 1) begin
            repeat (10) @(negedge clk);
            #1;
            check_digit(i % 8);
        end

        reset_n = 0;
        #1;
        check_digit(0);

        $display("=============================");
        $display("Total errors = %0d", errors);
        $display("=============================");

        $finish;
    end

endmodule