module demux_1_to_8_4bit (
    input wire [3:0] in_data,
    input wire [2:0] sel,
    output reg [3:0] out0,
    output reg [3:0] out1,
    output reg [3:0] out2,
    output reg [3:0] out3,
    output reg [3:0] out4,
    output reg [3:0] out5,
    output reg [3:0] out6,
    output reg [3:0] out7
);

    always @(*) begin
        out0 = 4'b0000;
        out1 = 4'b0000;
        out2 = 4'b0000;
        out3 = 4'b0000;
        out4 = 4'b0000;
        out5 = 4'b0000;
        out6 = 4'b0000;
        out7 = 4'b0000;

        case (sel)
            3'b000: out0 = in_data;
            3'b001: out1 = in_data;
            3'b010: out2 = in_data;
            3'b011: out3 = in_data;
            3'b100: out4 = in_data;
            3'b101: out5 = in_data;
            3'b110: out6 = in_data;
            3'b111: out7 = in_data;
        endcase
    end

endmodule
