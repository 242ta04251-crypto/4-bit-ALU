`timescale 1ns/1ps

module alu_4bit (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] ALU_Sel,
    output reg [3:0] ALU_Out,
    output reg       Carry_Out,
    output           Zero
);

    always @(*) begin
        // Default values
        ALU_Out   = 4'b0000;
        Carry_Out = 1'b0;

        case (ALU_Sel)

            // 000: Addition
            3'b000: begin
                {Carry_Out, ALU_Out} = A + B;
            end

            // 001: Subtraction
            3'b001: begin
                ALU_Out = A - B;
            end

            // 010: AND
            3'b010: begin
                ALU_Out = A & B;
            end

            // 011: OR
            3'b011: begin
                ALU_Out = A | B;
            end

            // 100: XOR
            3'b100: begin
                ALU_Out = A ^ B;
            end

            // 101: NOT A
            3'b101: begin
                ALU_Out = ~A;
            end

            // 110: Shift Left A
            3'b110: begin
                ALU_Out = A << 1;
                Carry_Out = A[3];
            end

            // 111: Shift Right A
            3'b111: begin
                ALU_Out = A >> 1;
                Carry_Out = A[0];
            end

            default: begin
                ALU_Out   = 4'b0000;
                Carry_Out = 1'b0;
            end

        endcase
    end

    // Zero flag is HIGH when ALU output is zero
    assign Zero = (ALU_Out == 4'b0000);

endmodule
