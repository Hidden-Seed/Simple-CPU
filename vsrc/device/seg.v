module seg(
        input [3:0] in,
        input       en,
        output reg [7:0] o_seg
    );

    reg [7:0] segs;
    always @(*) begin
        if (en) begin
            case (in)
                4'd0:
                    segs = 8'b11111100; // 0
                4'd1:
                    segs = 8'b01100000; // 1
                4'd2:
                    segs = 8'b11011010; // 2
                4'd3:
                    segs = 8'b11110010; // 3
                4'd4:
                    segs = 8'b01100110; // 4
                4'd5:
                    segs = 8'b10110110; // 5
                4'd6:
                    segs = 8'b10111110; // 6
                4'd7:
                    segs = 8'b11100000; // 7
                4'd8:
                    segs = 8'b11111110; // 8
                4'd9:
                    segs = 8'b11110110; // 9
                default:
                    segs = 8'b00000000; // 关闭显示
            endcase
        end
        else begin
            segs = 8'b00000000;
        end

        assign o_seg = ~segs;
    end
endmodule

/*    ____
 *  2|  7 |6
 *   |____| 
 *  3|  1 |5
 *   |____|. 0
 *      4
 */
