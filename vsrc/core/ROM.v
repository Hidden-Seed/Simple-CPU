module ROM (
    input wire        clk,
    input wire        arst,
    input wire [3:0]  addr,
    output reg [7:0]  dout
);

    // ROM 内部寄存器数组
    reg [7:0] rom [0:15];

    integer i;

    // 异步复位初始化
    always @(posedge clk or posedge arst) begin
        if (arst) begin
            // 初始化前 8 个数据
            rom[0]  <= 8'h8A;
            rom[1]  <= 8'h91;
            rom[2]  <= 8'hA0;
            rom[3]  <= 8'h29;
            rom[4]  <= 8'h3E;
            rom[5]  <= 8'hCE;
            rom[6]  <= 8'h43;
            rom[7]  <= 8'h00;
            // 剩余 8 个置零
            for (i=8; i<16; i=i+1) begin
                rom[i] <= 8'h00;
            end
        end
    end

    // 读操作
    always @(posedge clk) begin
        dout <= rom[addr];
    end

endmodule
