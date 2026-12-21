---- MODULE Contract ----
\* sync: a473c8a879f2df938ec51fcf35cc9e17ee06706e
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@a473c8a
\* anchor accepted: verification/model.k:5@a473c8a
\* anchor post: verification/model.k:5@a473c8a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8,9,10}
Observed == {3,4,5,6,7,8,9,10}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@a473c8a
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
