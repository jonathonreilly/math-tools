---
name: Summing successful outcomes through a common missing entry
does: Bound a whole family of balanced four-mode outcomes by two complementary exterior minors.
use_when: Success is a scaled isometry after congruence and the successful span forces a fixed zero in every pullback.
kind: bound
field: Quantum optics and matrix inequalities
status: proved
checked: Codex checked the determinant identities, span argument, minor sums and equality conditions. The exceptional numerical envelope in Lemmas 6–7 was not independently verified.
source: https://doi.org/10.5281/zenodo.25640824 §§2–5, pp. 2–5, Lemmas 2–5 and §7, pp. 7–8
found: 2026-12-28
---

## Statement

**PROVED.** Let $S$ be complex $4\times4$, $H$ any finite matrix of four columns, $S^*S+H^*H=I$. For each ordered pair of row indices of $H$ (repetition allowed) write the rows as $u,v$. Form a symmetric zero-diagonal $G$ with $G_{ij}=u_kv_l+u_lv_k$ for complementary index pairs. Call a pair successful when
$$SGS^T=\begin{pmatrix}0&B\\B^T&0\end{pmatrix},\qquad B=\beta U,\quad 0\ne\beta\in\mathbb C,\quad U\in U(2).$$
If one fixed off-diagonal entry of $G$ vanishes for all successful pairs, then $\sum_{\rm success}|\beta|^2\le1/8$. Equality requires $S^*S=I/2$. The common-zero premise is automatic when the complex span of successful $B$ has dimension at least three.

## Why it works

**CHECKED.** A success forces $S$ invertible and contributes $\sqrt{\det M}|\det G|^{1/2}$ with $M=S^*S$. Write $a,b,c$ for the products of complementary entries of $G$ in the three pairings. Its determinant is $a^2+b^2+c^2-2ab-2bc-2ca$. Relabel so $a=G_{12}G_{34}=0$. Then $|\det G|^{1/2}=|b-c|=|\Delta_{12}\Delta_{34}|$ with $\Delta_{ij}=u_iv_j-u_jv_i$. Cauchy–Schwarz and Cauchy–Binet over **ordered** pairs give $2\sqrt{\det M\det T_{12}\det T_{34}}$ as an upper bound, where $T=I-M$ and subscripts denote principal blocks. Fischer bounds $\det M$ by the matching block product. Each of four block eigenvalues costs $\sqrt{\lambda(1-\lambda)}\le1/2$. Equality requires vanishing off-block terms and half eigenvalues.

For rows $(a_i^T,b_i^T)$ of $S^{-1}$, zero diagonal gives $a_i^TBb_i=0$ on the span. If its codimension is at most one, a nonzero rank-one annihilator would force a coordinate entry of every $B$ to vanish in suitable unitary bases. Unitarity would then kill the opposite entry too, leaving dimension at most two. Hence every row uses only one side. Two on the same side force a common missing entry.

## Limits

**PROVED** for the full optical theorem by additional steps. In dimension two diagonalize the span by first making one unitary the identity. Four distinct row support patterns may evade the zero test. The source shows those exceptional successes, and the dimension-one case, form a matching of projective row directions with at most one loop. It charges paired masses against $\operatorname{tr}(H^*H)^2$ (trace of the square) and controls the loop by the top eigenvalue. The common-zero proof alone does not bound these cases.

## Tried on

- **ARGUED · Adaptive pairing in Bell heralding (2026-12-28), open beyond eight modes in §8.** Search for a common minor budget across all admissible partitions. Separate bounds can spend the same rows repeatedly.
- **ARGUED · Yang–Mills (2026-12-28), no direct use.** Gauge covariance does not force an entire successful span of scaled two-by-two unitary blocks in the transfer trace.
