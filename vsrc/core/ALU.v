// Arithmetic Logic Unit
module ALU (
        input  [7:0] a,   // operand A
        input  [7:0] b,   // operand B
        output [7:0] out  // result
    );

    assign out = a + b;

endmodule
