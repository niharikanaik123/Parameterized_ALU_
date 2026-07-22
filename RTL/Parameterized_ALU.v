`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: NIHARIKA
// Design Name: Parameterized_ALU
//////////////////////////////////////////////////////////////////////////////////


module Parameterized_ALU #(parameter WIDTH = 8)(
    input wire [WIDTH-1:0] A,
    input wire [WIDTH-1:0] B,
    input wire [3:0]OPCODE,
    output reg [WIDTH-1:0] RESULT,
    output reg CARRY , ZERO
    );
    
    reg [WIDTH:0] result;
    
        localparam ADD = 4'b0000, SUB = 4'b0001,
                   AND = 4'b0010, OR  = 4'b0011,
                   XOR = 4'b0100, NOT = 4'b0101,
                   SL  = 4'b0110, SR  = 4'b0111,
                   Equal  = 4'b1000, Grt  = 4'b1001,
                   Les  = 4'b1010;
                   
    always@(*)begin
    
 
        RESULT      = {WIDTH{1'b0}};
        CARRY       = 1'b0;
        result = {(WIDTH+1){1'b0}};
             case (OPCODE)

            ADD: begin
                result = A + B;
                RESULT = result[WIDTH-1:0];
                CARRY  = result[WIDTH];
            end

            SUB: begin
                result = A - B;
                RESULT = result[WIDTH-1:0];
                CARRY  = result[WIDTH];
            end

            AND:
                RESULT = A & B;

            OR:
                RESULT = A | B;

            XOR:
                RESULT = A ^ B;

            NOT:
                RESULT = ~A;

            SL:
                RESULT = A << 1;

            SR:
                RESULT = A >> 1;

            Equal:
                RESULT = (A == B) ? {{(WIDTH-1){1'b0}},1'b1}
                                  : {WIDTH{1'b0}};

            Grt:
                RESULT = (A > B) ? {{(WIDTH-1){1'b0}},1'b1}
                                 : {WIDTH{1'b0}};

            Les:
                RESULT = (A < B) ? {{(WIDTH-1){1'b0}},1'b1}
                                 : {WIDTH{1'b0}};

            default:
                RESULT = {WIDTH{1'b0}};

        endcase

        ZERO = (RESULT == {WIDTH{1'b0}});

    end

endmodule         
    
   




