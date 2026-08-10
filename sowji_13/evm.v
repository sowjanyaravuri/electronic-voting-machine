`timescale 1ns/1ps

module electronic_voting_machine (
    input  wire       clk,
    input  wire       reset,

    input  wire       vote_enable,
    input  wire [1:0] candidate_select,

    output reg [7:0] candidate1_votes,
    output reg [7:0] candidate2_votes,
    output reg [7:0] candidate3_votes,
    output reg [7:0] candidate4_votes,

    output reg       vote_cast
);

    always @(posedge clk or posedge reset) begin

        if (reset) begin
            candidate1_votes <= 8'd0;
            candidate2_votes <= 8'd0;
            candidate3_votes <= 8'd0;
            candidate4_votes <= 8'd0;
            vote_cast        <= 1'b0;
        end

        else begin

            // Default: no vote indication
            vote_cast <= 1'b0;

            if (vote_enable) begin

                case (candidate_select)

                    2'b00: begin
                        candidate1_votes <= candidate1_votes + 1'b1;
                        vote_cast <= 1'b1;
                    end

                    2'b01: begin
                        candidate2_votes <= candidate2_votes + 1'b1;
                        vote_cast <= 1'b1;
                    end

                    2'b10: begin
                        candidate3_votes <= candidate3_votes + 1'b1;
                        vote_cast <= 1'b1;
                    end

                    2'b11: begin
                        candidate4_votes <= candidate4_votes + 1'b1;
                        vote_cast <= 1'b1;
                    end

                    default: begin
                        vote_cast <= 1'b0;
                    end

                endcase

            end
        end
    end

endmodule