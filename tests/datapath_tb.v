// tests/datapath_tb.v
//
// Testbench for the datapath module
//
// To run this test:
// 1. Compile: iverilog -o out/datapath_tb.vvp src/subtractor.v src/compare.v src/mux.v src/pipo.v src/datapath.v tests/datapath_tb.v
// 2. Simulate: vvp out/datapath_tb.vvp
// 3. View Waveform: gtkwave out/datapath_tb.vcd


/**
 * @file datapath_tb.v
 * @brief Testbench for the GCF datapath module.
 *
 * This testbench verifies:
 *  - Loading of original operands A and B
 *  - Initialization of running values X and Y
 *  - Updating X through X = X - Y
 *  - Updating Y through Y = Y - X
 *  - Comparator flag behavior during GCF iteration
 *
 * Test Example:
 *  A = 12, B = 18
 *
 * Expected Iteration:
 *  X = 12, Y = 18  -> lt = 1
 *  X = 12, Y = 6   -> gt = 1
 *  X = 6,  Y = 6   -> eq = 1, result = 6
 */

`timescale 1ns / 1ps

module datapath_tb;

    reg         clk;
    reg  [15:0] data_in;

    reg         ldA;
    reg         ldB;
    reg         ldX;
    reg         ldY;

    reg         selX;
    reg         selY;

    wire        lt;
    wire        gt;
    wire        eq;

    wire [15:0] result;

    wire [15:0] Aout;
    wire [15:0] Bout;
    wire [15:0] Xout;
    wire [15:0] Yout;

    datapath uut (
        .clk(clk),
        .data_in(data_in),

        .ldA(ldA),
        .ldB(ldB),
        .ldX(ldX),
        .ldY(ldY),

        .selX(selX),
        .selY(selY),

        .lt(lt),
        .gt(gt),
        .eq(eq),

        .result(result),

        .Aout(Aout),
        .Bout(Bout),
        .Xout(Xout),
        .Yout(Yout)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("out/datapath_tb.vcd");
        $dumpvars(0, datapath_tb);

        clk = 0;
        data_in = 16'd0;

        ldA = 0;
        ldB = 0;
        ldX = 0;
        ldY = 0;

        selX = 0;
        selY = 0;

        // Test Case 1: Load A = 12 and initialize X = 12
        data_in = 16'd12;
        ldA = 1;
        ldX = 1;
        selX = 0;
        #10;

        ldA = 0;
        ldX = 0;

        if (Aout == 16'd12 && Xout == 16'd12)
            $display("[PASS] Test 1: Loaded A=12 and initialized X=12");
        else
            $display("[FAIL] Test 1: Expected A=12 X=12, Got A=%d X=%d", Aout, Xout);

        // Test Case 2: Load B = 18 and initialize Y = 18
        data_in = 16'd18;
        ldB = 1;
        ldY = 1;
        selY = 0;
        #10;

        ldB = 0;
        ldY = 0;

        if (Bout == 16'd18 && Yout == 16'd18)
            $display("[PASS] Test 2: Loaded B=18 and initialized Y=18");
        else
            $display("[FAIL] Test 2: Expected B=18 Y=18, Got B=%d Y=%d", Bout, Yout);

        // Current state: X=12, Y=18, so lt should be 1
        #1;
        if (lt && !gt && !eq)
            $display("[PASS] Test 3: X=12 < Y=18");
        else
            $display("[FAIL] Test 3: Expected lt=1, Got lt=%b gt=%b eq=%b", lt, gt, eq);

        // Test Case 4: Update Y = Y - X = 18 - 12 = 6
        selY = 1;
        ldY = 1;
        #10;

        ldY = 0;

        if (Yout == 16'd6)
            $display("[PASS] Test 4: Updated Y = Y - X = 6");
        else
            $display("[FAIL] Test 4: Expected Y=6, Got Y=%d", Yout);

        // Current state: X=12, Y=6, so gt should be 1
        #1;
        if (!lt && gt && !eq)
            $display("[PASS] Test 5: X=12 > Y=6");
        else
            $display("[FAIL] Test 5: Expected gt=1, Got lt=%b gt=%b eq=%b", lt, gt, eq);

        // Test Case 6: Update X = X - Y = 12 - 6 = 6
        selX = 1;
        ldX = 1;
        #10;

        ldX = 0;

        if (Xout == 16'd6)
            $display("[PASS] Test 6: Updated X = X - Y = 6");
        else
            $display("[FAIL] Test 6: Expected X=6, Got X=%d", Xout);

        // Current state: X=6, Y=6, so eq should be 1
        #1;
        if (!lt && !gt && eq && result == 16'd6)
            $display("[PASS] Test 7: X=Y=6, GCF result=6");
        else
            $display("[FAIL] Test 7: Expected eq=1 result=6, Got lt=%b gt=%b eq=%b result=%d",
                     lt, gt, eq, result);

        $display("Datapath testbench completed.");
        $finish;
    end

endmodule