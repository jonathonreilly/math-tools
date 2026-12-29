---
name: Exposing a single amplitude by partial freezing
does: Turn small noise loss relative to variance into a lower bound for the total signal of individual amplitudes after partial revelation.
use_when: Each independent slot may erase its label and the event under study can be arbitrarily rare.
kind: concentration
field: Analysis of product spaces
status: proved
checked: CHECKED by Codex — checked the projection decomposition and derived a polynomial-loss variant with independent freezing.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Constant-factor-hardness-of-uniform-sparsest-cut-September-24-2026/Constant-factor-hardness-of-uniform-sparsest-cut-September-24-2026.pdf §6.1, amplitude signal lemma
found: 2026-12-26
---

## Statement

**PROVED.** Divide finitely many independent slots into stages of even sizes \(n_j\). Slot \(i\) contains an arbitrary label \(R_i\) and an independent amplitude \(a_i\) of law \(\tfrac12\delta_0+\tfrac12{\rm Unif}[-1,1]\). A Boolean function \(h\) sees the pair when \(a_i\ne0\) and only an erasure otherwise. Write \(\nu=\operatorname{Var}h\). Let \(h^\rho\) use slots refreshed independently with probability \(0<\rho\le1\). Assume
\[
 \mathbb E|h-h^\rho|\le\nu/16,\qquad k=\lceil1/\rho\rceil,\quad n_j\ge4k.
\]
Independently freeze a uniform half in each stage. Let \(Z\) reveal the frozen index set \(F\) and all its pairs. For each unfrozen slot set
\(G_i=\mathbb E[h\mid Z,R_i,a_i]-\mathbb E[h\mid Z,R_i]\).
Then \(\mathbb E\sum_{i\notin F}G_i^2\ge4^{-(k+2)}\nu\).

## Why it works

**CHECKED.** Conditioning one centered observed function on the label alone keeps at most half its squared norm. Indeed a nonerased response of variance \(v\) gives at most \(v/4\) after conditioning and at least \(v/2\) before. Tensorize on orthogonal active sets. Split each full slot into constants, centered label functions, and functions of conditional amplitude mean zero. At least half the variance involves an amplitude. Components with active size \(d>k\) cost \(2[1-(1-\rho)^d]\ge1\) times their mass under squared resampling. At least \(3\nu/8\) remains with an amplitude and \(d\le k\).

For each such component distinguish one amplitude slot. It survives the projection exactly if this slot is unfrozen and the other \(d-1\) active slots are frozen. The probability is at least \(\tfrac12 4^{-(d-1)}\) by sampling without replacement. Orthogonality after averaging the frozen values prevents cancellation.

**CHECKED variant.** If stage sizes and exact quotas are dispensable, freeze each slot independently with probability \(1-1/(2k)\). The distinguished probability is then \((1-1/(2k))^{d-1}/(2k)\ge1/(4k)\) by Bernoulli's inequality. The conclusion improves to \(3\nu/(32k)\) with no size condition. The proof works for real square-integrable responses under the **squared** noise hypothesis.

## Limits

Noise must be small **relative** to the current variance. Label-only information breaks the result without erasure. The variant need not support later steps requiring exact counts. A bound for a sum over slots is not a bound for one prescribed slot.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), open as a diagnostic.** Condition off a set of links with no common plaquette and reveal randomly frozen links. Independent conditional draws can replace the erased value by an independent backup. The variant detects responses inside that conditional variance. First try a winding observable disjoint from the set. It has zero conditional variance, so a single layer cannot control the whole spectrum. See the separate transfer test in coverage.
- **ARGUED — Noise stability and the standard simplex problem (2026-12-26), untested.** Look for a detectable first-level component on random restrictions of a discrete approximation. Check the relative noise assumption before optimizing the constants.
