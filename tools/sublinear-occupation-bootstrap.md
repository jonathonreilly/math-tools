---
name: Sublinear bootstrap for local occupation tails
does: Bounds local exponential square moments uniformly in volume, interaction ranges and allowed bond deletions.
use_when: A quadratic cell cost competes with a nonnegative summable matrix of intercell attractions.
kind: concentration
field: Continuum gases
status: proved
checked: Codex checked integrability before maximization and the exponent of the neighboring moment by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-continuum-temperature-singularity-for-a-radial-pair-potential-September-24-2026/paper.pdf §3, uniform local moments · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-radial-continuum-phase-transition-with-algebraic-decay-September-24-2026/paper.pdf §§2–3, common stability and occupation moments
found: 2026-12-22
---

## Statement

**PROVED** for the two reference families. **CHECKED** sufficient version. Take finitely many cells of volume at most $v$, counts $n_i$, a grand canonical law with activity $z\le z_+$ positive, factorial position measure and inverse temperature $\beta\in[\beta_-,\beta_+]\subset(0,\infty)$. Assume empty configuration energy zero, and
\[
 U\ge(D-M/2)\sum n_i^2-B\sum n_i,
\quad U-U_{\text{outside }i}\ge(D-J_{ii}/2)n_i^2-Bn_i-n_i\sum_{j\ne i}J_{ij}n_j
\]
on finite-energy exteriors, with no cancellation of infinite exterior energies. Here $D>0$, $B\ge0$, $J\ge0$ entrywise and row sums $\le M\le D/8$. Then for $\alpha=4M^2/D^2$,
\[
 \max_i E e^{\beta D n_i^2/4}
 \le\left(\sum_{n\ge0}\frac{(vz_+)^n}{n!}
 e^{-7\beta_- D n^2/16+\beta_+ Bn}\right)^{1/(1-\alpha)}.
\]

## Why it works

**CHECKED.** The global bound makes the finite-volume maximum $F$ finite even with the inserted exponential. Conditionally the empty term lower bounds the normalizer by one. Charge $n_iG_i$ for $G_i=\sum_{j\ne i}J_{ij}n_j$ to $Dn_i^2/4+G_i^2/D$. The remaining conditional sum is bounded by the displayed series times $e^{\beta G_i^2/D}$. For $M>0$, $G_i^2\le M\sum J_{ij}n_j^2$. Average with weights $J_{ij}/M$, filling missing weight at zero. Jensen for the exponential and then for the concave power $\alpha$ gives $F\le C F^\alpha$. For $M=0$ the conditional estimate suffices.

## Limits

No independence between cells. Deletions must preserve both inequalities. The bound controls mean pair counts by Cauchy–Schwarz, and hence pressure interpolation by an absolute sum over changed interactions. It can lose a full boundary area. I did not check every permitted interpolation in the singular-core case.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · untested.** For a blocked large-field count first seek the conditional analogue with an inexpensive empty block for every admissible exterior. A pinned flux forcing the supposedly empty block to pay a growing action defeats this proof. A local tail alone does not control the dyadic difference.
