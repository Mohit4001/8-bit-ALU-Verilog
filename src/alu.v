module alu(

    input  [7:0] A,
    input  [7:0] B,
    input  [3:0] opcode,

    output reg [7:0] result,
    output reg zero,
    output reg carry,
    output reg overflow

);

reg [8:0] temp;

always @(*) begin

    result   = 8'b00000000;
    carry    = 1'b0;
    overflow = 1'b0;
    zero     = 1'b0;
    temp      = 9'b000000000;

    case(opcode)

        // ADD
        4'b0000: begin
            temp   = A + B;
            result = temp[7:0];
            carry  = temp[8];

            overflow = (~(A[7]^B[7])) & (A[7]^result[7]);
        end

        // SUB
        4'b0001: begin
            temp   = {1'b0,A} - {1'b0,B};
            result = temp[7:0];
            carry  = temp[8];

            overflow = (A[7]^B[7]) & (A[7]^result[7]);
        end

        // AND
        4'b0010:
            result = A & B;

        // OR
        4'b0011:
            result = A | B;

        // XOR
        4'b0100:
            result = A ^ B;

        // NOT
        4'b0101:
            result = ~A;

        // LEFT SHIFT
        4'b0110:
            result = A << 1;

        // RIGHT SHIFT
        4'b0111:
            result = A >> 1;

        // COMPARE
        4'b1000: begin
            if(A>B)
                result = 8'd1;
            else if(A==B)
                result = 8'd0;
            else
                result = 8'd255;
        end

        default: begin
            result = 8'd0;
        end

    endcase

    if(result==8'd0)
        zero = 1'b1;
    else
        zero = 1'b0;

end

endmodule
