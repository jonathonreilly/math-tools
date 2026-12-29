---
name: Summing products of two-row minors down a local tree
does: Bound the total norm of multilinear payments on selected leaves by a single coefficient norm.
use_when: Each split conserves the parent effect at one site and successful maps have two output rows.
kind: bound
field: Quantum information
status: proved
checked: CHECKED the Lorentz form, the projection convention and a counterexample in unrestricted dimension four by hand. The application certificates were not replayed.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/bell-ranks/bell-ranks.pdf Lemma 3.1, pp. 4–5 and https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/bell-seven/bell-seven.pdf Lemma 4.1, pp. 4–5
found: 2026-12-28
---

## Statement

PROVED. Start with identity maps at finitely many sites. At an internal vertex of a finite tree change one site only. Its accumulated maps $L$ and $L_b$ at parent and children obey $\sum_b L_b^*L_b=L^*L$. At each selected leaf each map has two output rows. Write $w(L)$ for the column of its signed two-column minors in an orthonormal exterior basis. For input dimensions two or three and any fixed multilinear $T$ with scalar or Euclidean vector values,
\[
  \sum_{\ell\ {\rm selected}}\left\|T\left(w(L_{1,\ell}),\ldots,w(L_{k,\ell})\right)\right\|
  \le \|T\|_F .
\]
One-dimensional inputs give zero. For each four-dimensional input one may also use this rule if all its selected wedges belong to a common $\bigwedge^2 V$, $\dim V=3$, or $x\wedge\mathbb C^4$, $x\ne0$. First precompose that slot with orthogonal projection onto the indicated subspace. Use the resulting coefficient norm. Input-two sites can thus supply extra absolute determinants.

## Why it works

PROVED. Apply $\bigwedge^2 L$ to each corresponding coefficient index at an internal node, retaining all output row pairs, then take the Frobenius norm. A bilinear coordinate contraction uses the transpose of the row-wedge projection on the coefficient side. Holding all other factors fixed gives norm squared $\operatorname{Tr}(K\bigwedge^2 E)$, $E=L^*L$, $K\ge0$. In dimension three the exterior action of a unitary in complementary coordinates is its conjugate times a phase. Diagonalize $K$ there. The form is
$\sum_{\rm cyc}d_i(E_{jj}E_{kk}-|E_{jk}|^2)$.
For $d_i>0$ put $E_{ii}=d_i y_i$. Its diagonal part is proportional to $(\sum y_i)^2-\sum y_i^2$. Positive definite effects lie in one component of the positive cone, so reverse Cauchy–Schwarz gives superadditivity of the square root. Use continuity at zero weights. A three-plane reduces by compression. In the fixed-line case take the distinguished line first and write $E$ in blocks $(a,b^*;b,C)$. The form is $a\operatorname{Tr}(K'C)-b^*K'b$ with $K'\ge0$, again Lorentzian with time coordinate $(a+\operatorname{Tr}(K'C))/2$. The two-dimensional case uses $\sqrt{\det E}$ or the additive upper bound $\operatorname{Tr}E/2$. Sum from leaves to root.

CHECKED. If a coefficient tensor vanishes on every selected tuple, subtracting any multiple leaves the payments unchanged. Project off the whole known space of these relations before computing the norm. This is how the first paper uses four relations in §3.

## Limits

CHECKED. In four dimensions split identity into the effects of the two coordinate row selectors for pairs 12 and 34. For $T(w)=w_{12}+w_{34}$ the leaves pay two in total and the coefficient norm is $\sqrt2$. A different allowed subspace at each leaf would give a false conclusion.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Test a positive branching decomposition with local exterior factors of dimension at most three. First check whether four unrestricted boundary states carry the disjoint-pair split above. That would kill the estimate. No such three-dimensional compression of a Wilson block is established. Open.
- Optimal local Bell discrimination (2026-12-28). ARGUED · Search for common wedge subspaces across all successful outcomes before bounding a continuation. The unrestricted four-dimensional step fails the test.
