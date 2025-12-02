// The GPR (General-Purpose Register) file has 4 registers, each 8 bits wide
module RegisterFile #(
        parameter ADDR_WIDTH = 2,   // Address width
        parameter DATA_WIDTH = 8    // Data width
    ) (
        input clk,
        input arst,

        // Write port
        input wen,                                  // Write enable
        input [ADDR_WIDTH-1:0] waddr,               // Write address
        input [DATA_WIDTH-1:0] wdata,               // Write data

        // Read port 1
        input  [ADDR_WIDTH-1:0] raddr1,             // Read address 1
        output [DATA_WIDTH-1:0] rdata1,             // Read data 1

        // Read port 2
        input  [ADDR_WIDTH-1:0] raddr2,             // Read address 2
        output [DATA_WIDTH-1:0] rdata2              // Read data 2
    );

    // Register array: 2^ADDR_WIDTH registers
    reg [DATA_WIDTH-1:0] rf [2**ADDR_WIDTH-1:0];

    // Synchronous write
    integer i;
    always @(posedge clk, posedge arst) begin
        if (arst) begin
            for (i = 0; i < 4; i = i + 1)
                rf[i] <= {DATA_WIDTH{1'b0}};
        end
        else begin
            if (wen)
                rf[waddr] <= wdata;
        end
    end

    // Asynchronous read
    assign rdata1 = rf[raddr1];
    assign rdata2 = rf[raddr2];

endmodule
