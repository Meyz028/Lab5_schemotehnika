`timescale 1ns / 1ps

module tb_demux_1_to_8_4bit;

    reg [3:0] in_data;
    reg [2:0] sel;

    wire [3:0] out0, out1, out2, out3, out4, out5, out6, out7;

    integer i;

    demux_1_to_8_4bit uut (
        .in_data(in_data),
        .sel(sel),
        .out0(out0), .out1(out1), .out2(out2), .out3(out3),
        .out4(out4), .out5(out5), .out6(out6), .out7(out7)
    );

    initial begin
        in_data = 4'b1010; 
        sel = 3'b000;

        #10;

        $display("Starting demux test with in_data: %b", in_data);
        
        for (i = 0; i < 8; i = i + 1) begin
            sel = i;
            #10;
            $display("Address (sel) = %b | out0=%b out1=%b out2=%b out3=%b out4=%b out5=%b out6=%b out7=%b",
                      sel, out0, out1, out2, out3, out4, out5, out6, out7);
        end

        in_data = 4'b0101; 
        sel = 3'b101; 
        #10;
        
        $display("Test finished.");
        $finish; 
    end

endmodule