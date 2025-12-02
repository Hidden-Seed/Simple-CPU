// Instruction Decode Unit
module IDU (
        input [7:0] inst,
        output reg [3:0] en_isa, // add, li, bner0,
        output reg [3:0] imm,
        output reg [1:0] rd,
        output reg [1:0] rs1,
        output reg [1:0] rs2,
        output reg [3:0] addr
    );

    always @(*) begin
        en_isa = 4'b0;
        en_isa[inst[7:6]] = 1;
        {rd, rs1, rs2, imm, addr} = 14'b0;

        case (inst[7:6])
            // add
            2'b00: begin
                {rd, rs1, rs2} = inst[5:0];
            end

            // out
            2'b01: begin
                rs2 = inst[1:0];
            end

            // li
            2'b10: begin
                {rd, imm} = inst[5:0];
            end

            // bner0
            2'b11: begin
                rs1 = 0;  // R[0]
                {addr, rs2} = inst[5:0];
            end

            default:
                en_isa = 4'b0;
        endcase
    end
endmodule
