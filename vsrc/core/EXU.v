// EXecution Unit
module EXU (
        input [3:0] en_isa,   // add, out, li, bner0
        input [7:0] rs_data1,
        input [7:0] rs_data2,
        input [3:0] imm,
        input [3:0] addr,
        output reg       wen,
        output reg [7:0] rd_data,
        output reg       jump,
        output reg [3:0] dnpc,
        output reg [7:0] out_data,
        output reg       trap
    );

    // output declaration of module ALU
    wire [7:0] out;

    ALU u_ALU(
            .a   	(rs_data1),
            .b   	(rs_data2),
            .out 	(out     )
        );

    always @(*) begin
        wen      = 0;
        rd_data  = 8'b0;
        jump     = 0;
        dnpc     = 4'b0;
        out_data = 8'b0;
        trap     = 0;

        // add
        if (en_isa[0]) begin
            wen = 1;
            rd_data = out;
        end

        // out
        else if (en_isa[1]) begin
            out_data = rs_data2;
            trap = 1;
        end

        // li
        else if (en_isa[2]) begin
            wen = 1;
            rd_data = {4'b0, imm};
        end

        // bner0
        else if (en_isa[3]) begin
            if (rs_data1 != rs_data2) begin
                jump = 1;
                dnpc = addr;
            end
        end
    end

endmodule

