// WriteBack Unit
module WBU (
        input        jump,  // if 1, use dnpc
        input  [3:0] dnpc,  // jump target
        input  [3:0] pc,

        output [3:0] npc    // current PC (after update)
    );

    assign npc = jump ? dnpc : (pc + 1'b1);

endmodule
