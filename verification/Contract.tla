---- MODULE Contract ----
\* sync: 9f74cadf0c2ff9f0496182466160fb8549e86706
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@9f74cad
\* anchor accepted: verification/model.k:6@9f74cad
\* anchor post: verification/model.k:6@9f74cad
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,11,12}
Observed == {7,8,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@9f74cad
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
