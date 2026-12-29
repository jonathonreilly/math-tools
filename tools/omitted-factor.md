---
name: Summing support inequalities over omitted factors
does: Controls every weighted coordinate from one complex charge using compatible lower-dimensional quadratic inequalities.
use_when: Individual quadratic forms leave large kernels but their restrictions to the charge kernel have no common null direction.
kind: bound
field: Stability conditions on products
status: proved
checked: Codex checked the scaling and kernel signs and obtained an explicit recursive norm bound by completing the square.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Prescribed-large-volume-charges-on-threefolds-with-trivial-canonical-bundle-September-24-2026/paper.pdf §2, scaled support on elliptic products and transfer to projective blocks
found: 2026-12-26
---

## Statement

**PROVED.** For an elliptic curve $C$ take rational positive weights $w_j=R\rho_j$ with $R\ge1$ and $R,\rho_j$ rational on $C^n$, $n\ge1$. Write $H_I$ for the product of pullbacks of point classes indexed by $I\subseteq[n]$. Set
\[
 y_I=\Big(\prod_{j\in I}w_j\Big)\int H_I\operatorname{ch}_{n-|I|},
 \qquad z=Z_n(y)=-\sum_I(-i)^{|I|}y_I .
\]
For the product stability condition of exponential charge $z$, semistable classes satisfy $\|y\|_2\le C_n|z|$ uniformly in $R$, also uniformly over compact positive weight ratios. This concerns the indicated coordinate lattice only.

**CHECKED abstract bound.** For each $j$ split $y$ into $y'$ with $j$ present (erase the index) and $y''$ without it. Set $a=Z_{n-1}(y')$, $b=Z_{n-1}(y'')$, $z=b-ia$. Suppose on the same vector for **every** $j$,
\[
 \Re((-ia)\bar b)+\lambda(C^2|a|^2-\|y'\|_2^2)\ge0,
 \qquad \lambda=1/(2C^2),\quad C>0.
\]
Then $\|y\|_2\le [nC^2+(1+C\sqrt{n(2^n-1)})^2]^{1/2}|z|$. Take $C_1=1$ and $C=C_{n-1}$ to iterate.

## Why it works

**CHECKED.** Substitute $b=z+ia$. The right budget for $\lambda\|y'\|^2$ becomes $\Re((-ia)\bar z)-|a|^2/2=(|z|^2-|z+ia|^2)/2$. Thus each $\|y'\|\le C|z|$. Summing squares counts every nonempty coordinate at least once. Recover the empty coordinate by the charge and Cauchy–Schwarz. This gives the displayed constant directly. In the paper the sum of quadratic forms is strictly negative on the charge kernel and compactness gives an unspecified constant.

**CITED.** The product support inequality on the unscaled lower coordinates allows coefficient $\eta_j\le w_j/C^2$. The product construction and uniqueness for positive-genus factors let all orders of omission test the same semistable objects. **PROVED.** Take $\eta_j=\lambda w_j$ and multiply the form by $w_j$. Scaling the coordinates containing $j$ absorbs exactly the two powers of $w_j$ in its quadratic term.

For $Y=\prod\mathbb P^{d_h}$ use $d_h$ elliptic factors of weight $2Rs_h$ per block. Descend under involutions, then symmetric groups within blocks. With $\xi_h$ the hyperplanes and $\operatorname{ch}=\sum u_{\mathbf j}\xi^{\mathbf j}$, the pullback coordinate with $d_h-j_h$ indices in block $h$ is
\[
 2^{\sum d_h}\Big(\prod j_h!\Big) u_{\mathbf j}
 \prod_h (Rs_h)^{d_h-j_h}.
\]
This follows by choosing disjoint indices in the expansion of each hyperplane power. Semistability pulls back and the charge scales by the cover degree. The paper extends the resulting bound to real positive weights by deformation.

## Limits

The explicit constant grows quickly with dimension. Incompatible slicings invalidate the sum. I did not verify the cited product, uniqueness, descent or real-parameter theorems. See [ambient-correction](ambient-correction.md) for the full numerical application.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** Try a fixed four-direction decomposition of a nonnegative defect, with each omitted direction paying for all components that include it. First test the inequality on a mode with $z=0$ but one nonzero directional projection. Such a mode refutes the premise immediately. As a stand-alone argument this has no group dependence.
