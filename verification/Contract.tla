---- MODULE Contract ----
\* sync: e06a3a05729ad795d495723dc86efa5a2c00ddc0
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e06a3a0
\* anchor accepted: verification/model.k:5@e06a3a0
\* anchor post: verification/model.k:5@e06a3a0
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,6}
Observed == {1,2,3,4,5,6}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e06a3a0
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
