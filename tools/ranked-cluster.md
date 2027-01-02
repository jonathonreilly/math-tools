---
name: Variance by first entrance into unexplored tiles
does: Bounds a sum of conditionally centered tile statistics stopped at a cluster-dependent size.
use_when: The exploration is adaptive but a tile’s first arrival order is determined outside that tile.
kind: concentration
field: Percolation
status: proved
checked: Codex checked rank measurability, covariance signs and the random denominator
source: https://arxiv.org/pdf/2612.37386 §3 Lemma 3.1 and (3.1)–(3.2), pp. 4–5
found: 2026-12-29
---

## Statement

PROVED · estimate inside Lemma 3.1. In the free nearest-neighbor random-cluster law on \(\mathbb Z^d\) with \(1<q<2\) and subcritical \(0<p<p_c\), tile by translates of a fixed lattice cube. Fix a vertex \(z\). For each tile \(i\), take the event \(F_i\) of internal connection between two specified sites and put \(\xi_i=P(F_i\mid\text{all edges except those internal to }i)-1_{F_i}\). Rank tiles meeting the finite cluster \(C_z\) by least open path length from \(z\), with fixed tie breaking and unvisited rank infinity. For \(S_k=\sum_{R_i\le k}\xi_i\) and integer \(n\ge1\),
\[
E S_k^2\le k,\qquad
E\frac{|\sum_{i:C_z\cap i\ne\varnothing}\xi_i|}{\max(n,|C_z|)}\le3/\sqrt n .
\]

## Why it works

CHECKED. A shortest path first touching tile \(i\) uses no internal edge of \(i\). Another tile reached by then cannot require entering \(i\) and continuing. Thus \(\{R_j<R_i\le k\}\) is measurable outside \(i\). Given that exterior, \(\xi_i\) decreases with its own edges and has mean zero, while \(\xi_j\) increases by boundary comparison. Conditional FKG (CITED) makes the off-diagonal expectations nonpositive. The diagonal costs at most \(k\). With \(M=\max(n,|C_z|)\), the sum has stabilized by \(M\). Expand \(1/M=\sum_{k\ge M}1/[k(k+1)]\), drop the indicator after taking absolute values and sum \(\sqrt{k}/[k(k+1)]\) from \(n\).

PROVED. Weight each cluster hitting a tile by \(\min(|C|/n,1)\), then distribute that weight over its sites. Translation and the estimate above bound the probability that two sites of a cube \(H\) lie in distinct clusters of size at least \(n\) by \(3|H|/(\rho\sqrt n)\), where \(\rho>0\) is their internal free connection probability.

## Limits

ARGUED. Ranking by a test inside the newly visited tile invalidates the conditioning. A site-independent prefactor still depends on the chosen cube. I did not audit the infinite-volume passage to criticality.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), open only with a replacement for the covariance sign. Test the sign of the residuals under a frustrated plaquette constraint. A physical exploration must also have a cutoff-independent normalization.
