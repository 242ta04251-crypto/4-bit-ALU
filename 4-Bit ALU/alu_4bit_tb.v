`timescale 1ns/1ps

module alu_4bit_tb;

    reg  [3:0] A;
    reg  [3:0] B;
    reg  [2:0] ALU_Sel;

    wire [3:0] ALU_Out;
    wire       Carry_Out;
    wire       Zero;

    // Instantiate ALU
    alu_4bit uut (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .ALU_Out(ALU_Out),
        .Carry_Out(Carry_Out),
        .Zero(Zero)
    );

    initial begin

        $display("======================================");
        $display("        4-BIT ALU TESTBENCH");
        $display("======================================");

        // Addition
        A = 4'b0011;
        B = 4'b0101;
        ALU_Sel = 3'b000;
        #10;
        $display("ADD : A=%b B=%b OUT=%b CARRY=%b ZERO=%b",
                 A, B, ALU_Out, Carry_Out, Zero);

        // Subtraction
        A = 4'b1000;
        B = 4'b0011;
        ALU_Sel = 3'b001;
        #10;
        $display("SUB : A=%b B=%b OUT=%b CARRY=%b ZERO=%b",
                 A, B, ALU_Out, Carry_Out, Zero);

        // AND
        A = 4'b1100;
        B = 4'b1010;
        ALU_Sel = 3'b010;
        #10;
        $display("AND : A=%b B=%b OUT=%b CARRY=%b ZERO=%b",
                 A, B, ALU_Out, Carry_Out, Zero);

        // OR
        A = 4'b1100;
        B = 4'b1010;
        ALU_Sel = 3'b011;
        #10;
        $display("OR  : A=%b B=%b OUT=%b CARRY=%b ZERO=%b",
                 A, B, ALU_Out, Carry_Out, Zero);

        // XOR
        A = 4'b1100;
        B = 4'b1010;
        ALU_Sel = 3'b100;
        #10;
        $display("XOR : A=%b B=%b OUT=%b CARRY=%b ZERO=%b",
                 A, B, ALU_Out, Carry_Out, Zero);

        // NOT
        A = 4'b1010;
        B = 4'b0000;
        ALU_Sel = 3'b101;
        #10;
        $display("NOT : A=%b OUT=%b ZERO=%b",
                 A, ALU_Out, Zero);

        // Shift Left
        A = 4'b1001;
        B = 4'b0000;
        ALU_Sel = 3'b110;
        #10;
        $display("SHL : A=%b OUT=%b CARRY=%b ZERO=%b",
                 A, ALU_Out, Carry_Out, Zero);

        // Shift Right
        A = 4'b1001;
        B = 4'b0000;
        ALU_Sel = 3'b111;
        #10;
        $display("SHR : A=%b OUT=%b CARRY=%b ZERO=%b",
                 A, ALU_Out, Carry_Out, Zero);

        $display("======================================");
        $display("          TEST COMPLETE");
        $display("======================================");

        $finish;
    end

endmodule
