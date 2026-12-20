---- MODULE Contract ----
\* sync: dceeb1f049a2c7b6e558d4bc6fc13b990ae120da
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@dceeb1f
\* anchor accepted: verification/model.k:5@dceeb1f
\* anchor post: verification/model.k:5@dceeb1f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8,9,10}
Observed == {3,4,5,6,7,8,9,10}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@dceeb1f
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
