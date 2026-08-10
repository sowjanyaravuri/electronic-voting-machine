`timescale 1ns/1ps

module evm_tb;

    reg clk;
    reg reset;
    reg vote_enable;
    reg [1:0] candidate_select;

    wire [7:0] candidate1_votes;
    wire [7:0] candidate2_votes;
    wire [7:0] candidate3_votes;
    wire [7:0] candidate4_votes;

    wire vote_cast;

    // Instantiate EVM
    electronic_voting_machine uut (
        .clk(clk),
        .reset(reset),
        .vote_enable(vote_enable),
        .candidate_select(candidate_select),

        .candidate1_votes(candidate1_votes),
        .candidate2_votes(candidate2_votes),
        .candidate3_votes(candidate3_votes),
        .candidate4_votes(candidate4_votes),

        .vote_cast(vote_cast)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Task to cast a vote
    task cast_vote;
        input [1:0] candidate;
        begin
            candidate_select = candidate;
            vote_enable = 1'b1;
            #10;
            vote_enable = 1'b0;
            #10;
        end
    endtask

    initial begin

        $monitor(
            "Time=%0t | Candidate1=%0d | Candidate2=%0d | Candidate3=%0d | Candidate4=%0d | VoteCast=%b",
            $time,
            candidate1_votes,
            candidate2_votes,
            candidate3_votes,
            candidate4_votes,
            vote_cast
        );

        // Initial values
        clk = 0;
        reset = 1;
        vote_enable = 0;
        candidate_select = 2'b00;

        // Reset
        #10;
        reset = 0;

        // Cast votes
        cast_vote(2'b00); // Candidate 1
        cast_vote(2'b01); // Candidate 2
        cast_vote(2'b00); // Candidate 1
        cast_vote(2'b10); // Candidate 3
        cast_vote(2'b01); // Candidate 2
        cast_vote(2'b00); // Candidate 1
        cast_vote(2'b11); // Candidate 4

        #20;

        $display("--------------------------------");
        $display("FINAL VOTING RESULTS");
        $display("--------------------------------");
        $display("Candidate 1 = %0d votes", candidate1_votes);
        $display("Candidate 2 = %0d votes", candidate2_votes);
        $display("Candidate 3 = %0d votes", candidate3_votes);
        $display("Candidate 4 = %0d votes", candidate4_votes);
        $display("--------------------------------");

        $finish;

    end

endmodule