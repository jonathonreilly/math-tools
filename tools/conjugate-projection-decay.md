---
name: Sharp decay for two softened subgroup projections
does: Convert a gap for the sum of two projection losses into an exact worst-case contraction factor on each active tensor component.
use_when: An update damps the complement of a fixed space and the next update has a different fixed space.
kind: decay-and-gaps
field: Operator theory and random walks on groups
status: proved
checked: CHECKED by Codex by a weighted two-projection norm calculation, including infinite-dimensional factors. The pre-existing group-specific comparison is cited.
source: [113 · two projections, part e](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000113-aes-like-t-wise-independence/tex/angles.tex#L11-L25) and [earlier library source, §5.3, Lemma 26](https://arxiv.org/abs/2612.35427)
found: 2026-12-22
---

## Statement

**PROVED** in note 113 on finite-dimensional factors. **CHECKED** Hilbert space version below. For orthogonal projections $P,Q$ remove their common fixed space and suppose
$$
(I-P)+(I-Q)\succeq\delta I
$$
on the remainder, with $0<\delta\le1$. Put $c=1-\delta$, $S_P=P+\alpha(I-P)$ and similarly $S_Q$, $0\le\alpha\le1$. Then
$$
\|S_Q S_P\|\le
\Phi(c,\alpha)=\frac{c(1-\alpha^2)+\sqrt{c^2(1-\alpha^2)^2+4\alpha^2}}{2}.
$$
The bound is attained by two lines of cosine $c$. For $m$ active factors satisfying the hypotheses separately, the tensor product norm is at most $\prod_{i=1}^m\Phi(c_i,\alpha_i)$. In particular for common $\alpha=e^{-s}$, $s\ge0$, and $\delta$, the earlier library estimate $[1-\delta(1-e^{-2s})/3]^{m/2}$ remains valid. Orthogonal sums require a uniform bound on the participating blocks. Additional outer contractions preserve it.

## Why it works

**PROVED.** On a two-line plane with cosine $c'$ choose bases adapted to the two projections. The singular values come from the absolute eigenvalues of
$$
\begin{pmatrix}c'&\alpha\sqrt{1-c'^2}\\
\alpha\sqrt{1-c'^2}&-\alpha^2c'\end{pmatrix}.
$$
The trace is $c'(1-\alpha^2)$ and determinant $-\alpha^2$. The larger root increases with $c'$. Remaining one-dimensional components cost $\alpha$ or $\alpha^2$.

**CHECKED · second derivation.** The map $(u,v)\mapsto u+v$ on the two ranges has squared norm $\|P+Q\|=1+\|PQ\|$ if both ranges are nonzero, by taking unit vectors approaching the maximum overlap and adjusting phase. Hence $\|PQ\|\le c$. For $0<\alpha<1$, write $r=\Phi$, $k=r^2/\alpha^2$ and $b=(k-\alpha^2)/(1-\alpha^2)$. The desired inequality is equivalent, by conjugating with $S_P^{-1}$, to $Q+kP\le bI$. Apply the same range-map argument with weights $1,\sqrt{k}$. The squared norm is at most the largest eigenvalue of the scalar matrix with diagonal $1,k$ and off-diagonal $c\sqrt k$. We have $b\ge\max(1,k)$ and
$(b-1)(b-k)=c^2 k$ by $r^2-\alpha^2=c(1-\alpha^2)r$. This proves the result without simultaneous block diagonalization. Endpoints follow directly.

For comparison the earlier proof sets $u=\|(I-P)x\|$, $v=\|(I-Q)S_P x\|$ for a unit vector $x$. It uses $\delta\le u^2+(u+v)^2\le3(u^2+v^2)$ and squared loss $(1-\alpha^2)(u^2+v^2)$. At orthogonal lines the exact factor is $\alpha$, so the improvement can persist on every factor.

## Limits

**CITED · earlier library application.** In the linked-cube argument, commutation allows extraction of comparison heat and coloring costs part of the available time. Quadratic-form domination alone does not allow those exponentials to be factored. I have not rechecked that group-specific construction. The product bound needs actual tensor factors or an orthogonal decomposition with a lower bound on the active count. A generated group identifies exact invariants but need not supply a uniform angle.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** For a diagonal subgroup and a conjugate by a relative holonomy, first test two fundamental factors as that holonomy tends to the center. The angle can collapse and the factor tends to one. In an abelian group conjugation leaves the projector unchanged. A viable use needs an averaged estimate on the retained physical sectors and a proof that those factors really occur in the transfer operator. For tilted conditional expectations see [the two-link obstruction](tilted-angle.md).
