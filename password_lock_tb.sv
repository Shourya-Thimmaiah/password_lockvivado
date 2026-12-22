`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.12.2026 11:40:12
// Design Name: 
// Module Name: password_lock_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
module password_lock_tb;
    logic [3:0] pass_in;
    logic clk;
    logic rst;
    logic submit;
    logic green_led;
    logic locked_led;
    logic buzzer;
    password_lock #(
        .CLK_FREQ_HZ(10),
        .UNLOCK_SECONDS(1)
    ) DUT (
        .pass_in(pass_in),
        .clk(clk),
        .rst(rst),
        .submit(submit),
        .green_led(green_led),
        .locked_led(locked_led),
        .buzzer(buzzer)
    );
    initial clk = 0;
    always #5 clk = ~clk;
    task automatic enter_password(input logic [3:0] value);
    begin
        @(negedge clk);
        pass_in = value;
        submit = 1;

        @(negedge clk);
        submit = 0;
        repeat (2) @(posedge clk);
        #1;
    end
    endtask
    initial begin
        rst = 1;
        submit = 0;
        pass_in = 0;

        #12;
        rst = 0;

        // TEST 1: Correct password
        enter_password(4'b1011);

        if (green_led == 1 && locked_led == 0)
            $display("TEST 1 PASSED: Correct password");
        else
            $error("TEST 1 FAILED");

        // TEST 2: Automatic relocking
        repeat (12) @(posedge clk);
        #1;

        if (green_led == 0 && locked_led == 0)
            $display("TEST 2 PASSED: Automatic relocking");
        else
            $error("TEST 2 FAILED");
        @(negedge clk);
        rst = 1;
        #1;

        if (green_led == 0 && locked_led == 0 && buzzer == 0)
            $display("RESET PASSED");
        else
            $error("RESET FAILED");

        @(negedge clk);
        rst = 0;

        // TEST 3: First wrong attempt
        enter_password(4'b1000);

        if (locked_led == 0 && buzzer == 0)
            $display("TEST 3 PASSED: First wrong attempt");
        else
            $error("TEST 3 FAILED");

        // TEST 4: Second wrong attempt
        enter_password(4'b1001);

        if (locked_led == 0 && buzzer == 0)
            $display("TEST 4 PASSED: Second wrong attempt");
        else
            $error("TEST 4 FAILED");

        // TEST 5: Third wrong attempt
        enter_password(4'b1111);

        if (locked_led == 1 && buzzer == 1)
            $display("TEST 5 PASSED: System locked and alarm ON");
        else
            $error("TEST 5 FAILED");

        // TEST 6: Locked state remains active
        repeat (5) @(posedge clk);
        #1;

        if (locked_led == 1 && buzzer == 1)
            $display("TEST 6 PASSED: Lock and alarm maintained");
        else
            $error("TEST 6 FAILED");

        $display("Simulation completed.");
        $finish;

    end

endmodule

