// tests/subtractor_tb.v
//
// Testbench for the subtractor module
//
// To run this test:
// 1. Compile: iverilog -o out/subtractor_tb.vvp src/subtractor.v tests/subtractor_tb.v
// 2. Simulate: vvp out/subtractor_tb.vvp
// 3. View Waveform: gtkwave out/subtractor_tb.vcd


/**
 * @file subtractor_tb.v
 * @brief Testbench for the 16-bit combinational subtractor module.
 *
 * This testbench verifies:
 *  - Basic subtraction functionality
 *  - Equal-input subtraction
 *  - Multiple valid arithmetic cases
 *
 * The subtractor is used in the GCF datapath to compute:
 *   X_next = X - Y
 *   Y_next = Y - X
 */

`timescale 1ns / 1ps

module subtractor_tb;

    reg  [15:0] in1;
    reg  [15:0] in2;
    wire [15:0] out;

    subtractor uut (
        .in1(in1),
        .in2(in2),
        .out(out)
    );

    initial begin
        $dumpfile("out/subtractor_tb.vcd");
        $dumpvars(0, subtractor_tb);

        in1 = 16'd10; in2 = 16'd4; #10;
        if (out == 16'd6)
            $display("[PASS] Test 1: 10 - 4 = %d", out);
        else
            $display("[FAIL] Test 1: Expected 6, Got %d", out);

        in1 = 16'd15; in2 = 16'd15; #10;
        if (out == 16'd0)
            $display("[PASS] Test 2: 15 - 15 = %d", out);
        else
            $display("[FAIL] Test 2: Expected 0, Got %d", out);

        in1 = 16'd18; in2 = 16'd6; #10;
        if (out == 16'd12)
            $display("[PASS] Test 3: 18 - 6 = %d", out);
        else
            $display("[FAIL] Test 3: Expected 12, Got %d", out);

        in1 = 16'd7; in2 = 16'd3; #10;
        if (out == 16'd4)
            $display("[PASS] Test 4: 7 - 3 = %d", out);
        else
            $display("[FAIL] Test 4: Expected 4, Got %d", out);

        in1 = 16'd1; in2 = 16'd1; #10;
        if (out == 16'd0)
            $display("[PASS] Test 5: 1 - 1 = %d", out);
        else
            $display("[FAIL] Test 5: Expected 0, Got %d", out);

        $display("Subtractor testbench completed.");
        $finish;
    end

endmodule