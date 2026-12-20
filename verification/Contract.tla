---- MODULE Contract ----
\* sync: 350231bb8d99417a2c5a0759634b36145ee97c0b
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@350231b
\* anchor accepted: verification/model.k:5@350231b
\* anchor post: verification/model.k:5@350231b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4}
Observed == {4}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@350231b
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
