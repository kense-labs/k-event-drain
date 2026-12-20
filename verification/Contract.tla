---- MODULE Contract ----
\* sync: 3c6e1cdc79559298cee2abb3818383924fa8c0ef
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@3c6e1cd
\* anchor accepted: verification/model.k:5@3c6e1cd
\* anchor post: verification/model.k:5@3c6e1cd
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,7,8,9,10,13,14,15,19,20,25}
Observed == {2,3,4,5,7,8,9,10,13,14,15,19,20,25}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@3c6e1cd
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
