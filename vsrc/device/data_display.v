module data_display (
        input      [7:0] out_data,
        output reg [7:0] seg_h, seg_t, seg_o
    );

    reg [3:0] bcd_hundreds, bcd_tens, bcd_ones;

    // 二进制转 BCD（8421）
    bin2bcd u_bin2bcd (
                .bin      (out_data     ),
                .hundreds (bcd_hundreds ),
                .tens     (bcd_tens     ),
                .ones     (bcd_ones     )
            );

    // 数码管显示 3 位十进制
    seg u_seg_h (
            .in    (bcd_hundreds),
            .en    (1'b1        ),
            .o_seg (seg_h       )
        );

    seg u_seg_t (
            .in    (bcd_tens    ),
            .en    (1'b1        ),
            .o_seg (seg_t       )
        );

    seg u_seg_o (
            .in    (bcd_ones    ),
            .en    (1'b1        ),
            .o_seg (seg_o       )
        );
endmodule
