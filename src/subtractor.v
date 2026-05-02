// src/subtractor.v
//
// 16-bit Combinational Subtractor Module
//
// Function:
//   Computes the difference of two 16-bit inputs.
//
// Used in GCF Datapath For:
//   - Updating X register: X = X - Y
//   - Updating Y register: Y = Y - X


/**
 * @file subtractor.v
 * @brief 16-bit combinational subtractor for GCF datapath arithmetic.
 *
 * This module performs unsigned combinational subtraction of two 16-bit operands.
 * It is used by the datapath to reduce the larger operand during iterative
 * GCF/GCD computation.
 *
 * Example Operations:
 *   X_next = X - Y
 *   Y_next = Y - X
 *
 * Notes:
 *   - Pure combinational logic
 *   - No clock or sequential elements
 *   - Synthesizable to hardware subtractor circuitry
 */

`timescale 1ns / 1ps

module subtractor (
    input  [15:0] in1,
    input  [15:0] in2,
    output [15:0] out
);

    assign out = in1 - in2;

endmodule