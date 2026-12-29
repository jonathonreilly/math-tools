---
name: Reducing orbit discrepancies in a noncommutative product
does: Force within-orbit differences deep into a derived series and then make their invariant cost small per counted factor.
use_when: Orbit averaging equalizes abelianized values but products cannot be reordered and common right translations are free.
kind: algebraic
field: Euclidean Ramsey theory
status: proved
checked: Codex checked the contraction and the bound for previously treated orbits by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-classification-of-finite-Euclidean-Ramsey-configurations-September-23-2026/paper.pdf (§6, permutation averaging and equal endpoints) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-classification-of-finite-Euclidean-Ramsey-configurations-September-23-2026/build/sections/06-groups.tex#L186-L286
found: 2026-12-28
---

## Statement

PROVED in the free group setting. CHECKED general form. Let a finite group \(H\) act on a finite set \(Z\). Let \(w_x\) be elements of a group \(K\) whose within-orbit differences \(w_x w_y^{-1}\) belong to \(N\lhd K\). Allowed operations concatenate tuples pointwise, permute indices by \(H\) and append any common group element for free. Count the original tuple as degree one, degrees adding on concatenation. For fixed \(r\ge0\) put \(L=N^{(r)}\) (iterate taking commutator subgroups). Let \(c:L\to[0,\infty)\) be finite, subadditive under multiplication, invariant under inversion and conjugation by \(K\), and zero on the identity. For every \(\delta>0\) a tuple \(v\) of degree \(m>0\) obtainable this way has \(v_xv_y^{-1}\in L\) of cost at most \(\delta m\) whenever \(x,y\) are in one orbit.

## Why it works

Normalize one orbit by multiplying all entries on the right by \(w_{x_0}^{-1}\). If its differences were in \(N^{(i)}\), its entries are now there. Multiply all permuted tuples in a fixed order. Each orbit point occurs equally often, so the outputs agree modulo \(N^{(i+1)}\). Normality preserves earlier orbit constraints. Repeat to depth \(r\) everywhere.

Normalize a target orbit once in \(L\). Iterate \(w'_x=(\prod_{h\in H}w_{hx})w_{x_0}^{-1}\). The product contains \(a=w_{x_0}\), hence \(PaQa^{-1}\) costs at most \(c(P)+c(Q)\). Maximum entry cost grows by at most \(|H|-1\), degree by \(|H|\). Difference cost is at most twice maximum entry cost. On other orbits the new difference is a product of conjugates of at most \(|H|\) old differences, so cost per degree cannot rise. Treat the finitely many orbits successively. Trivial actions need no work.

## Limits

Free common factors and conjugation invariance are essential. Neither small absolute correction nor bounded degree follows. In §5 the eventual two paths of scale weights \(\lambda,\rho\lambda\) with common endpoint and \(\rho<1/n\) are subdivided at \((1/t-\rho)/(1-\rho)\). Using larger weights before each cut realizes \(1/t\) for every possible line length \(t\le n\) without reordering. I did not reprove the ultrafilter realization or the cost of representing individual corrections.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, failed as direct suppression. The derived series of SU(2) is stationary. Small cost per word length need not reduce the unnormalized free-energy defect. Test any proposed action cost on a repeated noncentral loop before pursuing this.
