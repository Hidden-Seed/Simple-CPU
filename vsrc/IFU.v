// Instruction Fetch Unit
module IFU (
        input [3:0] pc,
        output reg [7:0] inst
    );

    import "DPI-C" function byte unsigned rom_read(int addr);

    assign inst = rom_read({28'b0 ,pc});

endmodule
