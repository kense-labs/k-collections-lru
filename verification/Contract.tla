---- MODULE Contract ----
\* sync: 694b4a6aa657911a9406c31f13bc6c57b5a40122
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@694b4a6
\* anchor accepted: verification/model.k:5@694b4a6
\* anchor post: verification/model.k:5@694b4a6
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8,9,10,11}
Observed == {3,4,5,6,7,8,9,10,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@694b4a6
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
