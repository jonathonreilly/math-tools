---
name: Odd Chebyshev trace amplification
does: Convert a forbidden interval of odd walk lengths into a multiplicative bound for a cover by graphs.
use_when: Many short odd moments vanish and the spectrum has a one-sided lower bound.
kind: bound
field: Extremal graph theory
status: proved
checked: Codex checked normalization, Chebyshev amplification, the matrix product and the size threshold by hand. The dual step has a separate derivation.
source: https://doi.org/10.5281/zenodo.25653588 (pp. 4–7, Lemma 4.2, Propositions 4.3 and 4.5, §4.4)
found: 2026-12-26
---

## Statement

PROVED mechanism, attributed in the paper to Janzer and Yip. Let \(G_1,\ldots,G_k\) be simple graphs covering every pair of \(N\ge2\) vertices. Suppose each \(G_i\) has no odd cycle of length at most the positive odd integer \(g_i\). For \(\delta_i=\log(2N)/g_i\),
\[
 N\le\prod_i(1+\cosh\delta_i).
\]
One may replace each factor by \(2+\delta_i^2\) when \(\delta_i\le1\). CHECKED version allowing different \(g_i\) and overlapping covers.

## Why it works

CHECKED. Take a real PSD matrix \(M\) of trace one supported on the diagonal and the edges of one graph. Zero diagonal entries force zero rows. On the remaining indices set \(D=\operatorname{diag}M,\ B=D^{-1/2}MD^{-1/2}-I\). Thus \(B\) is hollow with spectrum above or equal to \(-1\). Every closed odd walk contains an odd cycle at most as long. All the odd power traces through \(g=g_i\) vanish. So does \(\operatorname{tr} T_g(B)\) for the Chebyshev polynomial of the first kind. On \([-1,\infty)\) this polynomial is at least \(-1\). One eigenvalue above \(\cosh\delta_i\) contributes more than \(\cosh(\log(2N))>N\), impossible.

With unit vector \(w=(\sqrt{M_{jj}})_j\) on the surviving indices, the sum of the entries of \(M\) is \(1+w^\top Bw\le1+\cosh\delta_i\). For any \(t_i\) strictly above that bound the [mask penalty](mask-dual.md) gives \(Q_i\succeq J/t_i\) with diagonal one and zeros on edges, \(J\) all ones. Their entrywise product is \(I\). Expand it as a product of sums of PSD matrices and use positivity of each Schur product to get \(I\succeq J/\prod t_i\). Test on the constant vector and send the slack to zero.

## Limits

CHECKED. For \(k\ge16,\ N=2^k+1\), choose the largest odd \(g\le10k^{3/2}2^{k/2}\). Then \(g\ge9k^{3/2}2^{k/2}\), \(\log(2N)\le k\), and \(k\delta^2/2\le 2^{-k}/162\). Since \(\cosh x\le1+x^2\) on \([0,1]\), the product is at most \(2^k e^{2^{-k}/162}<2^k+1\). Thus some color must have a short odd cycle. Signs on individual edges are harmless. Without exact walk exclusions the useful condition would instead be a small trace of the entire polynomial, whose coefficients can be large.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Check the first and third normalized traces before trying a large degree. A positive dense transfer kernel has triangles after diagonal removal. Odd traces vanish on a truly bipartite block but the same trick works for abelian charges. This supplies no Wilson entrance.
- Short monochromatic odd cycles in the Erdős–Graham problem (2026-12-26). PROVED upper-bound application. The factor \(\log(2N)\) pays for the possibility of \(N-1\) compensating negative terms.
