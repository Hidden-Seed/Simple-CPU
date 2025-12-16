// Instruction Fetch Unit
module IFU (
        input        clk,
        input        arst,
        input  [3:0] pc,
        output [7:0] inst
    );
`ifndef SYNTHESIS
    import "DPI-C" function byte unsigned rom_read(int addr);
    assign inst = rom_read({28'b0 ,pc});
`else
    
    ROM u_ROM(
        .clk  	(clk   ),
        .arst 	(arst  ),
        .addr 	(pc    ),
        .dout 	(inst  )
    );
    
    
`endif

endmodule
