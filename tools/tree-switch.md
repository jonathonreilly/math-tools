---
name: Weighted leaf switching for nonexpansive trees
does: Turn many nearly maximal block responses of a nonlinear recursion into one unit vector detected at every level of a branch.
use_when: Individual branches can have arbitrarily small weight and changing one input changes later nonlinear evaluations.
kind: rigidity
field: Fixed point theory
status: proved
checked: Codex checked the prediction order, telescoping identity, weighted loss and use of weak compactness by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fixed-Points-of-Nonexpansive-Maps-in-Reflexive-Banach-Spaces-September-24-2026/paper.pdf §2 compact detector, §§4–5
found: 2026-12-22
---

## Statement

**PROVED** (abstracting the finite witness proof). Take a rooted ordered finitely branching tree with no terminal nodes, positive child weights summing to one at each parent and path products \(W_v\). Nodes combine child values in a convex set \(K\) of diameter one by applying a 1-Lipschitz selfmap to their weighted average. Work in \(Y=\overline{\operatorname{span}}(K-K)\) inside a real Banach space. Fix \(f_v\in B_{Y^*}, e_v>0\) for nonroot vertices with \(\sum e_v\le1/128\).

At every finite depth \(N\), suppose the leaf inputs can be switched once each, right to left, between two values in \(K\) (choices may depend on \(N\)). Let \(U_v,V_v\) be the root values immediately before and after switching the whole descendant block of \(v\). Require for every nonroot \(v\) through level \(N\)
\[
 f_v(U_v-V_v)\ge W_v-5e_v .
\]
Then leaf weight at least \(1-5/64\) has the following property. The vector \(d_s=(U_s-V_s)/W_s\in B_Y\) satisfies \(f_v(d_s)>1/2\) on the entire nonroot path to that leaf. If \(Y\) is reflexive, some infinite branch admits one \(d\in B_Y\) with \(f_v(d)\ge1/2\) throughout.

## Why it works

**CHECKED.** A single switch changes the root by at most its path product. Consecutive root differences telescope even when no parent map is linear. Thus \(\sum_{s\text{ below }v} W_s(1-f_v(d_s))\le5e_v\). Sum over vertices before dividing by any block weight. A failing leaf costs at least half its weight, giving the stated bound. Finite prefixes admitting a common witness form a finitely branching subtree of unbounded height. Choose an infinite branch and intersect its nested weakly closed constraints in \(B_Y\).

**PROVED** in the application. A hypothetical minimal fixed-point-free invariant set of diameter one makes approximate fixed points asymptotically distance one from each prescribed member of the set. A single functional can detect separation from a norm-compact set by norming the difference from the barycenter of a finite net, with deficit divided by the net size. At a new candidate \(v\), represent every later or unknown output by a common terminal \(b_j\). Allow every earlier sibling weight to vary in its parent simplex with residual mass on \(b_j\). Evaluate the root first, then take weak ultralimits. The resulting predictions are norm compact because they remain 1-Lipschitz in the finite parameter vector in \(\ell_1\). This permits choosing the detector before the weights by [adaptive selection](adaptive-anchor.md).

For the resulting label \(y_v\) and ideal prediction \(Q_v\), one common late terminal gives \(f_v(y_v-Q_v)\ge1-2e_v\). Untouched subtrees approximate labels and switched ones transmit the terminal. The off-path weights sum telescopically to \(1-W_v\), giving \(\|U_v-y_v\|\le1-W_v+2e_v,\ \|V_v-Q_v\|\le e_v\). Include a growing dense list in every prediction set. Its differences force branch detectors to vanish pointwise, contradicting the witness.

## Limits

The tree, budgets and detectors must persist across depths. Weak compactness of \(K\) alone need not control the normalized differences in \(B_Y\). I checked the finite switch and the choice order, without a formal verification of the full fixed point theorem.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), untested.** Test a proposed lossless hierarchy of centered observables in one Hilbert space. A branch detected uniformly by mutually orthogonal unit tests can have at most four levels by Bessel. First check whether normalized block differences actually lie in one common ball and whether slack sums over all nodes. A bare sequence of separate lattice spaces supplies neither.
