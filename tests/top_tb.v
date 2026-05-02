// tests/top_tb.v
//
// Testbench for the top module
//
// To run this test:
// 1. Compile: iverilog -o out/top_tb.vvp src/subtractor.v src/compare.v src/mux.v src/pipo.v src/datapath.v src/controller.v src/top.v tests/top_tb.v
// 2. Simulate: vvp out/top_tb.vvp
// 3. View Waveform: gtkwave out/top_tb.vcd


/**
 * @file top_tb.v
 * @brief Testbench for the top-level GCF CPU module.
 *
 * This testbench verifies:
 *  - Full controller and datapath integration
 *  - Sequential loading of operands A and B through data_in
 *  - Automatic GCF computation using SUB and CMP
 *  - Correct done assertion and final result output
 *  - Multiple GCF cases from Test 5 to Test 15
 */

`timescale 1ns / 1ps

module top_tb;

    reg         clk;
    reg         rst;
    reg         start;
    reg  [15:0] data_in;

    wire        done;
    wire [15:0] result;

    wire [15:0] Aout;
    wire [15:0] Bout;
    wire [15:0] Xout;
    wire [15:0] Yout;

    top uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .data_in(data_in),

        .done(done),
        .result(result),

        .Aout(Aout),
        .Bout(Bout),
        .Xout(Xout),
        .Yout(Yout)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("out/top_tb.vcd");
        $dumpvars(0, top_tb);

        clk = 0;
        rst = 1;
        start = 0;
        data_in = 16'd0;

        // -----------------------------
        // Test 1 to Test 4: Detailed Top-Level Integration Check
        // -----------------------------

        #10;
        rst = 0;

        // Begin computation with A = 12
        data_in = 16'd12;
        start = 1;

        // Wait for LOAD_A to capture A = 12
        #20;

        // Provide B = 18 before LOAD_B captures data_in
        data_in = 16'd18;

        // Wait until computation is done
        wait(done == 1);

        #1;
        if (result == 16'd6)
            $display("[PASS] Test 1: GCF(12, 18) = %d", result);
        else
            $display("[FAIL] Test 1: Expected GCF(12, 18) = 6, Got %d", result);

        if (Aout == 16'd12 && Bout == 16'd18)
            $display("[PASS] Test 2: Loaded operands A=12 and B=18 correctly");
        else
            $display("[FAIL] Test 2: Incorrect operands A=%d B=%d", Aout, Bout);

        if (Xout == 16'd6 && Yout == 16'd6)
            $display("[PASS] Test 3: Final running values X=6 and Y=6");
        else
            $display("[FAIL] Test 3: Expected X=6 Y=6, Got X=%d Y=%d", Xout, Yout);

        if (done)
            $display("[PASS] Test 4: Done signal asserted");
        else
            $display("[FAIL] Test 4: Done signal not asserted");

        start = 0;
        #20;

        // -----------------------------
        // Test 5 to Test 15: Additional Full GCF Test Cases
        // -----------------------------

        // Test 5: GCF(4,6) = 2
        rst = 1; start = 0; data_in = 16'd0; #10; rst = 0;
        data_in = 16'd4; start = 1; #20; data_in = 16'd6;
        wait(done == 1); #1;
        if (result == 16'd2)
            $display("[PASS] Test 5: GCF(4, 6) = %d", result);
        else
            $display("[FAIL] Test 5: Expected 2, Got %d", result);
        start = 0; #20;

        // Test 6: GCF(7,7) = 7
        rst = 1; start = 0; data_in = 16'd0; #10; rst = 0;
        data_in = 16'd7; start = 1; #20; data_in = 16'd7;
        wait(done == 1); #1;
        if (result == 16'd7)
            $display("[PASS] Test 6: GCF(7, 7) = %d", result);
        else
            $display("[FAIL] Test 6: Expected 7, Got %d", result);
        start = 0; #20;

        // Test 7: GCF(15,25) = 5
        rst = 1; start = 0; data_in = 16'd0; #10; rst = 0;
        data_in = 16'd15; start = 1; #20; data_in = 16'd25;
        wait(done == 1); #1;
        if (result == 16'd5)
            $display("[PASS] Test 7: GCF(15, 25) = %d", result);
        else
            $display("[FAIL] Test 7: Expected 5, Got %d", result);
        start = 0; #20;

        // Test 8: GCF(24,36) = 12
        rst = 1; start = 0; data_in = 16'd0; #10; rst = 0;
        data_in = 16'd24; start = 1; #20; data_in = 16'd36;
        wait(done == 1); #1;
        if (result == 16'd12)
            $display("[PASS] Test 8: GCF(24, 36) = %d", result);
        else
            $display("[FAIL] Test 8: Expected 12, Got %d", result);
        start = 0; #20;

        // Test 9: GCF(9,27) = 9
        rst = 1; start = 0; data_in = 16'd0; #10; rst = 0;
        data_in = 16'd9; start = 1; #20; data_in = 16'd27;
        wait(done == 1); #1;
        if (result == 16'd9)
            $display("[PASS] Test 9: GCF(9, 27) = %d", result);
        else
            $display("[FAIL] Test 9: Expected 9, Got %d", result);
        start = 0; #20;

        // Test 10: GCF(14,21) = 7
        rst = 1; start = 0; data_in = 16'd0; #10; rst = 0;
        data_in = 16'd14; start = 1; #20; data_in = 16'd21;
        wait(done == 1); #1;
        if (result == 16'd7)
            $display("[PASS] Test 10: GCF(14, 21) = %d", result);
        else
            $display("[FAIL] Test 10: Expected 7, Got %d", result);
        start = 0; #20;

        // Test 11: GCF(8,20) = 4
        rst = 1; start = 0; data_in = 16'd0; #10; rst = 0;
        data_in = 16'd8; start = 1; #20; data_in = 16'd20;
        wait(done == 1); #1;
        if (result == 16'd4)
            $display("[PASS] Test 11: GCF(8, 20) = %d", result);
        else
            $display("[FAIL] Test 11: Expected 4, Got %d", result);
        start = 0; #20;

        // Test 12: GCF(100,40) = 20
        rst = 1; start = 0; data_in = 16'd0; #10; rst = 0;
        data_in = 16'd100; start = 1; #20; data_in = 16'd40;
        wait(done == 1); #1;
        if (result == 16'd20)
            $display("[PASS] Test 12: GCF(100, 40) = %d", result);
        else
            $display("[FAIL] Test 12: Expected 20, Got %d", result);
        start = 0; #20;

        // Test 13: GCF(81,27) = 27
        rst = 1; start = 0; data_in = 16'd0; #10; rst = 0;
        data_in = 16'd81; start = 1; #20; data_in = 16'd27;
        wait(done == 1); #1;
        if (result == 16'd27)
            $display("[PASS] Test 13: GCF(81, 27) = %d", result);
        else
            $display("[FAIL] Test 13: Expected 27, Got %d", result);
        start = 0; #20;

        // Test 14: GCF(11,13) = 1
        rst = 1; start = 0; data_in = 16'd0; #10; rst = 0;
        data_in = 16'd11; start = 1; #20; data_in = 16'd13;
        wait(done == 1); #1;
        if (result == 16'd1)
            $display("[PASS] Test 14: GCF(11, 13) = %d", result);
        else
            $display("[FAIL] Test 14: Expected 1, Got %d", result);
        start = 0; #20;

        // Test 15: GCF(16,20) = 4
        rst = 1; start = 0; data_in = 16'd0; #10; rst = 0;
        data_in = 16'd16; start = 1; #20; data_in = 16'd20;
        wait(done == 1); #1;
        if (result == 16'd4)
            $display("[PASS] Test 15: GCF(16, 20) = %d", result);
        else
            $display("[FAIL] Test 15: Expected 4, Got %d", result);
        start = 0; #20;

        $display("Top-level GCF CPU testbench completed.");
        $finish;
    end

endmodule