`timescale 1ns / 1ps

module counter_application_tb;

    reg clk = 0;
    reg reset_n = 0;
    reg up = 0;
    reg down = 0;
    reg load = 0;
    reg [7:0] SW = 0;

    wire [6:0] sseg;
    wire [7:0] AN;
    wire DP;

    integer errors = 0;
    integer i;

    counter_application #(
        .FINAL_VALUE(9)
    ) DUT (
        .clk(clk),
        .reset_n(reset_n),
        .up(up),
        .down(down),
        .load(load),
        .SW(SW),
        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

    always #5 clk = ~clk;

    task check_count;
        input integer expected;
        input [255:0] test_name;

        reg [11:0] expected_bcd;

        begin

            expected_bcd[11:8] = expected / 100;
            expected_bcd[7:4] = (expected / 10) % 10;
            expected_bcd[3:0] = expected % 10;

            #1;

            if (DUT.count !== expected[7:0] ||
                DUT.bcd !== expected_bcd) begin

                errors = errors + 1;

                $display("FAIL: %0s", test_name);
                $display("Count=%d Expected=%d",
                         DUT.count, expected);
                $display("BCD=%h Expected=%h",
                         DUT.bcd, expected_bcd);

            end else begin

                $display("PASS: %0s | Display=%h",
                         test_name, DUT.bcd);

            end
        end
    endtask

    task press_up;
        begin
            @(negedge clk);
            up = 1;
            repeat (10) @(negedge clk);
            up = 0;
            repeat (10) @(negedge clk);
        end
    endtask

    task press_down;
        begin
            @(negedge clk);
            down = 1;
            repeat (10) @(negedge clk);
            down = 0;
            repeat (10) @(negedge clk);
        end
    endtask

    task press_load;
        input [7:0] value;
        begin
            @(negedge clk);
            SW = value;
            load = 1;
            repeat (10) @(negedge clk);
            load = 0;
            repeat (10) @(negedge clk);
        end
    endtask

    initial begin

        $display("===== LAB 5 PART 3 TEST =====");

        // Initialize button registers
        reset_n = 0;
        up = 1;
        down = 1;

        repeat (5) @(negedge clk);

        up = 0;
        down = 0;

        repeat (5) @(negedge clk);

        reset_n = 1;

        // Test 1: Reset
        check_count(0, "T1 Reset");

        // Test 2: Switches without load
        SW = 250;
        repeat (10) @(negedge clk);
        check_count(0, "T2 Switches only");

        // Test 3: Load 250
        press_load(250);
        check_count(250, "T3 Load 250");

        // Test 4: Count up five times
        for (i = 0; i < 5; i = i + 1)
            press_up;

        check_count(255, "T4 Count up to 255");

        // Test 5: Overflow
        press_up;
        check_count(0, "T5 Overflow 255 to 0");

        // Test 6: Underflow
        press_down;
        check_count(255, "T6 Underflow 0 to 255");

        // Test 7: Load 9
        press_load(9);
        check_count(9, "T7 Load 009");

        // Test 8: Count down
        press_down;
        check_count(8, "T8 Count down");

        // Test 9: Hold UP button
        @(negedge clk);
        up = 1;
        repeat (100) @(negedge clk);
        up = 0;
        repeat (10) @(negedge clk);

        check_count(9, "T9 Hold UP button");

        // Test 10: UP and DOWN together
        @(negedge clk);
        up = 1;
        down = 1;

        repeat (10) @(negedge clk);

        up = 0;
        down = 0;

        repeat (10) @(negedge clk);

        check_count(8, "T10 Down priority");

        // Test 11: Hold load and change switches
        @(negedge clk);
        load = 1;
        SW = 100;

        repeat (10) @(negedge clk);

        SW = 123;

        repeat (10) @(negedge clk);

        load = 0;

        check_count(123, "T11 Continuous load");

        // Test 12: Reset again
        @(negedge clk);
        reset_n = 0;

        repeat (5) @(negedge clk);

        check_count(0, "T12 Final reset");

        $display("=============================");
        $display("Total errors = %0d", errors);
        $display("=============================");

        $finish;

    end

endmodule