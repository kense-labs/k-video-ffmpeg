---- MODULE Contract ----
\* sync: 7ea33bc943a4354566c6536b22a45b4be4af7226
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7ea33bc
\* anchor accepted: verification/model.k:5@7ea33bc
\* anchor post: verification/model.k:5@7ea33bc
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4}
Observed == {4}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7ea33bc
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
