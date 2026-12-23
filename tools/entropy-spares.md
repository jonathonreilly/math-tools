---
name: Approximate entropy copies by conjugate gluing
does: Produce a conditionally nearly independent second sample at linear entropy cost from redundant quantum systems.
use_when: Spare registers have small ordered conditional entropies and only homogeneous entropy inequalities are needed.
kind: comparison
field: Quantum information
status: proved
checked: Codex checked the norm transfer, two-sided entropy replacement and final conditional information budget by hand.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000220-quantum-entropy-new-inequality/quantum-entropy-new-inequality.pdf (pp. 4, 10–16, Theorem 2.2 and Proposition 5.1)
found: 2026-12-22
---

## Statement

**PROVED.** Let \(V=A\sqcup B\), both parts nonempty, \(q=|V|\ge3\), \(s=2^{q-1}+1\). For each label \(v\) take \(2s\) finite dimensional quantum systems \(v_i\), in an arbitrary joint state. Write \(h(W)=S(W_1)\) for the entropy in bits of the first representatives and
\(\epsilon=\max_{v,i\ne j} S(v_i|v_j)\), where \(S(X|Y)=S(XY)-S(Y)\). For every \(\lambda>q(16s+33)\epsilon\) there are \(N\ge1\) and a finite dimensional state on \(ABA'\) such that with \(H=S/N\) in this new state, simultaneously for \(X\subseteq A,Y\subseteq B\),
\[
|H(XY)-h(XY)|\le\lambda,\qquad
|H(X'Y)-h(XY)|\le(4|Y|+1)\lambda,\qquad
I(A;A'|B)/N\le(4|B|+4)\lambda.
\]
Here prime means another register per label, juxtaposition denotes union and \(I(X;Y|Z)=S(X|Z)-S(X|YZ)\).

## Why it works

**PROVED.** Purify a tensor power. Give each nonempty subset its own disjoint typical projection, using the first \(s-1\) representatives. Project the last representatives jointly with spare systems, then trace out two spare sets for \(B\) and vectorize the remaining marginal. Its two halves are conjugates. The difficulty is controlling all cuts on the *same* systems after this operation.

The local device is a scaled marginal \(\tau\) from pairing each of the first \(s\) registers with a distinct spare, applying joint typical projections followed by individual ones, and reducing to the first \(s\). With \(\eta=\lambda/[q(16s+33)]\) scale that marginal by \(2^{N(h(v)-(s+1)\eta)}\). Apply \(\tau^2\) on each label and its conjugate on the other half. The two passes move a cut from a singleton through its union with the desired subset to the subset, provided the union is proper. Enough squared norm survives, at least \(2^{-N(h(B)+q(16s+27)\eta)}\) before normalization for large \(N\). Bounds on the sum and maximum of Schmidt coefficients then bound entropy on both sides.

**CHECKED.** For a nested move the decomposition \(\tau=\sum_i L_i\otimes R_i\) across old input and new output cuts has \(\|\sum L_i^*L_i\|\,\|\sum R_i^*R_i\|\le1\) by (5.2)–(5.4). On a unit product input the output nuclear norm is at most \(\sum_i\|L_i x\|\|R_i y\|\le1\). Schmidt expansion extends this, complements reverse the move, and Hermitian duality transfers the largest coefficient. For entropy replacement one needs a third register. Strong subadditivity bounds the cost of adding a partner by \(2\lambda\) and weak monotonicity with an unused spare gives the lower bound \(-2\lambda\). Add then delete for \(4\lambda\). In (6.6) the two entropy errors and two changes of at most \(2|B|\lambda\) cost \((4|B|+2)\lambda\). Subtract from the upper conditional estimate with error \(2\lambda\). I did not replay the typicality and normalization proofs in Lean.

## Limits

This preserves rescaled entropies, with no trace-distance or channel guarantee. Independent replicas generally pay the full single-register entropy. The number of spares grows exponentially. The more economical 28-system application in §7 uses a separate choice of cuts.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, failed for independent copies.** A transfer-matrix proof might try to glue two slabs using redundant boundary data. For independent copies \(S(v_i|v_j)=S(v_i)\) exactly. Even a single uniform classical bit costs one bit. First demand a joint extension with small conditional costs on *all* retained sectors, after accounting for representation truncation. Ordinary reflection supplies no such extension.
- **Four-party quantum entropy cone (2026-12-22), ARGUED, open.** Seek a universal low-cost extension to transfer a classical copy proof. A pure maximally entangled pair has no correlated extension on either side, killing the literal universal strategy.
