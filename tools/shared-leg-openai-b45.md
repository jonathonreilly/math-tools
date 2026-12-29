---
name: Separating a shared tensor leg by phases or coordinate projections
does: Split matched sectors into independent blocks while retaining an auxiliary pairing on the two informed legs.
use_when: Two legs separately determine a common label and the third is shared, possibly with unresolved indices.
kind: algebraic
field: Tensor complexity
status: proved
checked: CHECKED by Codex — derived both tag identities, rank charges, entropy bound and the squared-norm loss for the projection version. Numerical exponent certificates were not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Matrix-Multiplication-Nine-Fourths-October-2-2026/paper.pdf §3, finite separation and entropy corollary. https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Complex-Matrix-Multiplication-Below-2.258-and-Rectangular-Bounds-September-24-2026/Complex-Matrix-Multiplication-Below-2.258-and-Rectangular-Bounds-September-24-2026.pdf §3, pairwise separation and preservation of unresolved fibers
found: 2026-12-26
---

## Statement

**PROVED.** Let \(A=\sum_{h=1}^M A_h\) over \(\mathbb C\), with \(A_h\in X\otimes Y_h\otimes Z_h\), \(M\ge1\), and both sector sums direct in the indicated bases. No term joins different labels. Write \(B_X(m)=x\sum_{u=1}^m y_u z_u\). The target is the full direct sum
\[
 D=\bigoplus_h(A_h\otimes B_X(M)),
\]
so now even the first variables are independent across sectors. There are two ways to obtain it.

1. **Degeneration.** Use \(5M\) direct copies of \(A\) and legwise Laurent-polynomial substitutions with a finite tensor limit.
2. **Exact coordinate deletion.** Use \(A\otimes G_+\), where \(G_+=\sum_{a+b=c}x_c y_a z_b\) on a finite abelian group \(G\) constructed below. Its rank and border rank equal \(|G|\), with \(\log |G|=\log M+O(\sqrt{\log M})\). No limit is needed on this input. This works coefficient by coefficient with extra local indices even when the coefficients correlate such indices across different occurrences.

For nonzero pieces and a nonnegative invariant \(\lambda\) normalized on rank one, additive on full direct sums, multiplicative on tensor products and nonincreasing under restrictions and degenerations, write \(p=\log_2\lambda(B_X(2))\). Then for any law \(q\) on the pieces,
\[
 \lambda(A)\ge e^{pH(q)}\prod_h\lambda(A_h)^{q_h},\qquad H(q)=-\sum q_h\log q_h .
\]

## Why it works

**CHECKED — Phases.** In copy \(r=0,\ldots,5M-1\) of each term, sum over new indices \(g,u,v\) from 1 to \(M\), one index per leg. Give them respective phases \(\zeta^{2rg},\zeta^{r(u-h)},\zeta^{-r(v+h)}/(5M)\) with \(\zeta\) primitive of order \(5M\). Summing \(r\) forces \(u-v+2(g-h)=0\), since the absolute value is at most \(3(M-1)\). Give the three local variables weights \(g^2,hu-h^2,-hv\) as exponents of a small parameter. Total weight is \((g-h)^2\). Degree zero forces \(g=h\) and \(u=v\).

**CHECKED — Projections.** For \(M=1\) use the trivial group. Otherwise take
\[
 d=\lceil\sqrt{\log M}\rceil+3,\quad Q=\lceil((d+1)M)^{1/(d-2)}\rceil,\quad G=(\mathbb Z/4Q)^d .
\]
In \(\{0,\ldots,Q-1\}^d\) choose \(M\) distinct equal-norm tags \(t_h\), and for each tag a set \(V_h\) of \(M\) points with \(t_h\cdot u\) constant. Each pigeonhole needs at most \(dQ^2+1\) classes and \(Q^d\ge M(dQ^2+1)\). On \(Y_h\) keep \(a=u\in V_h\), on \(Z_h\) keep \(b=t_h-u'\) with \(u'\in V_h\), and on \(X\) keep all tags \(c\). No modular wrap can occur in \(c-t_h-u+u'\). Equal norms and orthogonality imply \(0=\|c\|^2-\|t_h\|^2=\|u-u'\|^2\). Each surviving tag gives the required pairing. Fourier inversion gives \(|G|\) rank-one terms, and flattening gives the reverse bound. The definition of \(Q\) gives the log estimate.

**CHECKED — Entropy.** Monotonicity and multiplicativity give \(\lambda(B_X(m))=m^p\) by bounding powers by adjacent powers of two. In \(A^{\otimes n}\) restrict both knowledgeable legs to one rational type \(q\) with \(nq_h\) integral. There are \(K=n!/\prod_h(nq_h)!\) sectors. Phases give \(5K\lambda(A)^n\ge K^{1+p}\prod_h\lambda(A_h)^{nq_h}\). The projection version replaces \(5K\) by \(|G_K|\). Take roots, then approximate real laws.

## Limits

The pairing index does not create additional full summands. Fourier weights can diverge on separate legs. Projection preserves coefficients but requires a supplied group tensor. **CHECKED** in orthonormal sector bases its squared norm is \(|G|^2\). Exactly \(M\) auxiliary triples survive per original coefficient. With unit-normalized auxiliary input the retained squared-norm fraction is \(M/|G|^2\), at most \(1/M\). Algebraic rank accounting does not remove this loss.

## Tried on

- **CHECKED — SU(2) Wilson theory (2026-12-26), failed for direct norm transfer.** Even with perfect spin-sector matching, the fraction just computed tends to zero for growing \(M\). A useful version would have to cancel this loss in a normalized ratio before taking the cutoff limit.
- **ARGUED — Matrix multiplication (2026-12-26), worked for conditional extraction.** When the two informed parties change, preserve the entire common prefix before revealing the next label. A mismatched pair at any node spoils the local projections.
