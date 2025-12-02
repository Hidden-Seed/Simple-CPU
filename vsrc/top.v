module top (
        input clk,
        input arst,
        output reg [7:0] seg_h, seg_t, seg_o
    );

    // output declaration of module sCPU
    reg [7:0] out_data;

    sCPU u_sCPU(
             .clk      	(clk       ),
             .arst     	(arst      ),
             .out_data 	(out_data  )
         );

    data_display u_data_display(
                     .out_data 	(out_data  ),
                     .seg_h    	(seg_h     ),
                     .seg_t    	(seg_t     ),
                     .seg_o    	(seg_o     )
                 );



endmodule
