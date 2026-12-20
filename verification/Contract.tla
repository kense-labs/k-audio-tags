---- MODULE Contract ----
\* sync: 6127a4479b4eb132dbfa625c95926d6bff448cb4
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@6127a44
\* anchor accepted: verification/model.k:5@6127a44
\* anchor post: verification/model.k:5@6127a44
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5}
Observed == {5}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@6127a44
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
