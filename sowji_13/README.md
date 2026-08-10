The voting machine receives a candidate selection through the candidate_select input.

When vote_enable is activated, the selected candidate's vote counter is increased by one.

             Candidate Select
                    │
                    ▼
             ┌─────────────┐
             │ Candidate   │
             │ Selection   │
             └──────┬──────┘
                    │
              Vote Enable
                    │
                    ▼
             ┌─────────────┐
             │ Vote Counter │
             └──────┬──────┘
                    │
        ┌───────────┼───────────┐
        ▼           ▼           ▼
   Candidate 1  Candidate 2  Candidate 3/4
     Counter      Counter       Counters