`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.12.2026 10:46:56
// Design Name: 
// Module Name: password_lock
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
//////////////////////////////////////////////////////////////////////////////////




module password_lock #(
    parameter integer CLK_FREQ_HZ = 100_000_000,
    parameter integer UNLOCK_SECONDS = 5
)(
    input  logic [3:0] pass_in,
    input  logic clk,
    input  logic rst,
    input  logic submit,
    output logic green_led,
    output logic locked_led,
    output logic buzzer
);
    logic [1:0] counter;
    logic [3:0] password_reg;
    logic submit_prev;
    logic submit_pulse;
    logic [28:0] timer;
    localparam integer UNLOCK_CYCLES =
        CLK_FREQ_HZ * UNLOCK_SECONDS;

    // FSM states
    typedef enum logic [1:0] {
        s0,  // IDLE
        s1,  // CHECK
        s2,  // UNLOCKED
        s3   // LOCKED
    } statetype;

    statetype state, nextstate;
    assign submit_pulse = submit && !submit_prev;
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            state       <= s0;
            counter     <= 0;
            password_reg <= 0;
            submit_prev <= 0;
            timer       <= 0;
        end
        else begin
            state       <= nextstate;
            submit_prev <= submit;
            if (state == s0 && submit_pulse)
                password_reg <= pass_in;
            if (state == s1) begin
                if (password_reg != 4'b1011)
                    counter <= counter + 1'b1;
                else
                    counter <= 0;
            end
            if (state == s2)
                timer <= timer + 1'b1;
            else
                timer <= 0;
        end
    end
    always_comb begin
        nextstate = state;
        case (state)
            s0: begin
                if (submit_pulse)
                    nextstate = s1;
            end
            s1: begin
                if (password_reg == 4'b1011)
                    nextstate = s2;

                else if (counter == 2)
                    nextstate = s3;

                else
                    nextstate = s0;
            end
            s2: begin
                if (timer >= UNLOCK_CYCLES - 1)
                    nextstate = s0;
                else
                    nextstate = s2;
            end
            s3: begin
                nextstate = s3;
            end

            default: nextstate = s0;
        endcase
    end
    assign green_led  = (state == s2);
    assign locked_led = (state == s3);
    assign buzzer     = (state == s3);

endmodule

