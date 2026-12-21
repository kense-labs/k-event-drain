---- MODULE Contract ----
\* sync: 86857b3512696814596c0858667920e7d1a468cc
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@86857b3
\* anchor accepted: verification/model.k:5@86857b3
\* anchor post: verification/model.k:5@86857b3
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,7,8,9,10,13,14,15,19,20,25}
Observed == {2,3,4,5,7,8,9,10,13,14,15,19,20,25}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@86857b3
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
