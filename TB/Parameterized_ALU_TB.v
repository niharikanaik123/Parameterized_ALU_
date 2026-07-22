`timescale 1ns/1ps

module Parameterized_ALU_TB;

    parameter WIDTH = 8;

    reg  [WIDTH-1:0] A;
    reg  [WIDTH-1:0] B;
    reg  [3:0]       OPCODE;

    wire [WIDTH-1:0] RESULT;
    wire             CARRY;
    wire             ZERO;

    // DUT
    Parameterized_ALU #(
        .WIDTH(WIDTH)
    ) DUT (
        .A(A),
        .B(B),
        .OPCODE(OPCODE),
        .RESULT(RESULT),
        .CARRY(CARRY),
        .ZERO(ZERO)
    );

    integer pass_count = 0;
    integer fail_count = 0;

    reg [WIDTH-1:0] expected_result;
    reg             expected_carry;
    reg             expected_zero;

  
    // Self Checking Task
   
    task check_result;
    begin
        #5;

        if ((RESULT == expected_result) &&
            (CARRY == expected_carry) &&
            (ZERO  == expected_zero))
        begin
            pass_count = pass_count + 1;
            $display("PASS | OPCODE=%b | RESULT=%h", OPCODE, RESULT);
        end
        else
        begin
            fail_count = fail_count + 1;

            $display("FAIL ");
            $display("OPCODE   = %b", OPCODE);
            $display("A        = %h", A);
            $display("B        = %h", B);

            $display("Expected RESULT=%h CARRY=%b ZERO=%b",
                        expected_result,
                        expected_carry,
                        expected_zero);

            $display("Received RESULT=%h CARRY=%b ZERO=%b",
                        RESULT,
                        CARRY,
                        ZERO);
        end
    end
    endtask

    // Test Cases
    
    initial begin

        // ADD 
        A = 20;
        B = 10;
        OPCODE = 4'b0000;

        expected_result = 30;
        expected_carry  = 0;
        expected_zero   = 0;

        check_result();

        // ADD with carry
        A = 8'hFF;
        B = 1;
        OPCODE = 4'b0000;

        expected_result = 8'h00;
        expected_carry  = 1;
        expected_zero   = 1;

        check_result();

        // SUB 
        A = 20;
        B = 5;
        OPCODE = 4'b0001;

        expected_result = 15;
        expected_carry  = 0;      
        expected_zero   = 0;

        check_result();

        //AND 
        A = 8'hF0;
        B = 8'h0F;
        OPCODE = 4'b0010;

        expected_result = 8'h00;
        expected_carry  = 0;
        expected_zero   = 1;

        check_result();

        //OR 
        A = 8'hF0;
        B = 8'h0F;
        OPCODE = 4'b0011;

        expected_result = 8'hFF;
        expected_carry  = 0;
        expected_zero   = 0;

        check_result();

        //XOR
        A = 8'hAA;
        B = 8'h55;
        OPCODE = 4'b0100;

        expected_result = 8'hFF;
        expected_carry  = 0;
        expected_zero   = 0;

        check_result();

        //NOT 
        A = 8'h0F;
        B = 0;
        OPCODE = 4'b0101;

        expected_result = 8'hF0;
        expected_carry  = 0;
        expected_zero   = 0;

        check_result();

        //shift left
        A = 8'h01;
        B = 0;
        OPCODE = 4'b0110;

        expected_result = 8'h02;
        expected_carry  = 0;
        expected_zero   = 0;

        check_result();

        //shift right
        A = 8'h08;
        B = 0;
        OPCODE = 4'b0111;

        expected_result = 8'h04;
        expected_carry  = 0;
        expected_zero   = 0;

        check_result();

        //Equal
        A = 25;
        B = 25;
        OPCODE = 4'b1000;

        expected_result = 1;
        expected_carry  = 0;
        expected_zero   = 0;

        check_result();

        //Greater than
        A = 40;
        B = 20;
        OPCODE = 4'b1001;

        expected_result = 1;
        expected_carry  = 0;
        expected_zero   = 0;

        check_result();

        // Less than
        A = 10;
        B = 50;
        OPCODE = 4'b1010;

        expected_result = 1;
        expected_carry  = 0;
        expected_zero   = 0;

        check_result();


        
        $display("Simulation Completed");
        $display("PASS = %0d", pass_count);
        $display("FAIL = %0d", fail_count);
   

        $finish;

    end

endmodule