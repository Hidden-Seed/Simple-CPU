module sCPU (
        input  wire clk,
        input  wire arst,
        output wire [7:0] out_data
    );

    reg [3:0] pc, npc;  // PC
    reg arst_p;

    always @(posedge clk) begin
        arst_p <= arst;
    end

    always @(posedge clk) begin
        if (arst_p) begin
            pc <= 4'b0;
        end
        else begin
            pc <= npc;
        end
    end

    reg trap;
`ifndef SYNTHESIS
    import "DPI-C" function void set_trap();
    always @(posedge clk, posedge trap) begin
        if (trap) begin
            set_trap();
        end
    end
`endif

    reg [1:0] rd, rs1, rs2;
    reg [7:0] rd_data, rs_data1, rs_data2;
    reg       wen;
    
    RegisterFile u_RegisterFile(
        .clk    	(clk     ),
        .arst       (arst    ),
        .wen    	(wen     ),
        .waddr  	(rd      ),
        .wdata  	(rd_data ),
        .raddr1 	(rs1     ),
        .rdata1 	(rs_data1),
        .raddr2 	(rs2     ),
        .rdata2 	(rs_data2)
    );
    
    reg [7:0] inst;
    IFU u_IFU(
        .clk    (clk   ),
        .arst   (arst  ),
        .pc   	(pc    ),
        .inst 	(inst  )
    );

    reg [3:0] en_isa;
    reg [3:0] imm;
    reg [3:0] addr;
    
    IDU u_IDU(
        .inst   	(inst    ),
        .en_isa 	(en_isa  ),
        .imm    	(imm     ),
        .rd     	(rd      ),
        .rs1    	(rs1     ),
        .rs2    	(rs2     ),
        .addr   	(addr    )
    );
    
    // output declaration of module EXU
    reg jump;
    reg [3:0] dnpc;
    
    EXU u_EXU(
        .en_isa  	(en_isa   ),
        .rs_data1   (rs_data1 ),
        .rs_data2   (rs_data2 ),
        .imm     	(imm      ),
        .addr    	(addr     ),
        .wen   	    (wen      ),
        .rd_data 	(rd_data  ),
        .jump    	(jump     ),
        .dnpc 	    (dnpc     ),
        .out_data   (out_data ),
        .trap       (trap     )
    );
    
    WBU u_WBU(
        .jump    	(jump ),
        .pc         (pc   ),
        .dnpc 	    (dnpc ),
        .npc    	(npc  )
    );
    
endmodule
