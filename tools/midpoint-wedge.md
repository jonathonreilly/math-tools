---
name: Comparing centered midpoint correlations by an exterior square
does: Transfers a short-axis purity bound into exponential decay for slab insertions with controlled shorter-period moments.
use_when: A torus-first limit gives reflected field moments but an operator norm bound diverges as the cutoff is removed.
kind: decay-and-gaps
field: Transfer operators and Euclidean field theory
status: conditional
checked: Codex · Derived here by the Gram determinant and independently by vacuum subtraction. Lean 4.33.1 checks the dyadic arithmetic under explicit scalar rules in work/MidpointRate.lean.
source: https://github.com/zainkhan20078-spec/yang-mills-mass-gap-attempt/blob/1d284b2a4f3fb6a4ffd0407a2b10fc3101ee3d98/Zain-Khan-Yang-Mills-paper.pdf §5 Theorem 5.3 and §6 Lemmas 6.1–2, pp. 6–8, provide the two ingredients. The bridge below is a separate deduction.
found: 2026-12-26
---

## Statement

**CHECKED by hand here.** The source supplies the two criteria separately. No claim of priority. Fix the spatial section. Take a nonnegative compact transfer matrix $T$ with eigenvalues $1=\lambda_0\ge\lambda_1\ge\cdots$ after division by the top eigenvalue. Divide a slab insertion $A$ of width $w$ by the original top eigenvalue to power $w$ as well. Keep exactly the same $T,A$ for both periods $R=s,2s$, with $s>2w$. Write $Z_R=\operatorname{Tr}T^R<\infty$. Require the following sums finite. The reflected connected correlation at separation $R/2-w$ is
\[
 C_R=\frac{1}{Z_R}\min_{c\in\mathbb C}\sum_{i,j}
  (\lambda_i\lambda_j)^{R/2-w}|A_{ij}-c(T^w)_{ij}|^2 .
\]
Use even integral periods and integral $w\ge0$. Then
\[
 C_{2s}\le\lambda_1^{s/2}(Z_s/Z_{2s})^2 C_s .
\]

**CHECKED consequence in four dimensions.** Impose the symmetric power-sum hypotheses of [short-side-defect](short-side-defect.md). If $P(L)\ge79/80$ at the initial side, then for $t=2^jL$, $j\ge0$, $t>w$, on the same spatial cube of side $4t$,
\[
 C_{4t}\le \frac{160}{711}\,2^{-2^j} C_{2t}.
\]
The periods vary between the two sides of this inequality. No volume comparison of the insertion itself is used.

## Why it works

**CHECKED.** In the Hilbert space of square-summable matrix entries set
\[
 v_R(i,j)=\delta_{ij}\lambda_i^{R/2},\qquad
 b_R(i,j)=(\lambda_i\lambda_j)^{(R/2-w)/2}A_{ij}.
\]
Then $\|v_R\|^2=Z_R$ and the minimizing constant is $\operatorname{Tr}(T^{R-w} A)/Z_R$ whenever this trace is defined. Completing the square gives
$Z_R^2 C_R=\|v_R\wedge b_R\|^2$, the sum of squared two-row minors. Passing from $s$ to $2s$ multiplies both vectors entrywise by $(\lambda_i\lambda_j)^{s/4}$. In every minor at least one row differs from $(0,0)$, so its squared multiplier is at most $\lambda_1^{s/2}$. This handles the change of centering between periods.

**Independent check.** Write $u=b_s-c_s v_s$ for the minimizing residual. Orthogonality to $v_s$ yields $|u_{00}|^2\le(1-1/Z_s)\|u\|^2$ by projecting the first basis vector. Use $A_{00}$ as trial center at both lengths. Its shorter squared residual is $\|u\|^2+Z_s|u_{00}|^2\le Z_s\|u\|^2$ and its vacuum row vanishes. Extension therefore gives the weaker factor $\lambda_1^{s/2}Z_s^2/Z_{2s}$, sufficient below.

**CHECKED rate.** Let $A_i,B_i$ denote the impurities in the linked recursion, distinct from the insertion $A$. At short time $t$, each transverse doubling costs at most $2A_i$ since
$A_{i+1}\le 2A_i-A_i^2+(1-A_i)^2B_i\le2A_i-A_i^2/2$.
Start with $A_0\le1/(40p)$, $p=2$. Thus $A_3\le1/(5p)$, and
\[
 A_0(2t)=B_3(t)\le1/[2(5p-1)^2]\le1/(40p^2).
\]
Replace $p$ by $p^2$ at each doubling, so $p=2^{2^j}$. The largest normalized time-$t$ weight is at least its purity $1-A_3$. Hence $\lambda_1^t\le Z_t-1\le1/(5p-1)$ on the desired spatial cube. With $s=2t$, $Z_s^2/Z_{2s}=1/(1-B_3)\le80/79$ and $Z_{2s}\ge1$. Finally $80/[79(5p-1)]\le160/(711p)$ for $p\ge2$. [MidpointRate.lean](../work/2026-12-25/b00/MidpointRate.lean) proves the arithmetic and induction assuming the stated comparison and transfer rules. See the kernel report.

## Limits

A cutoff-dependent divergent shorter moment can destroy this argument. It is enough to have a finite upper bound after the cutoff limit at each fixed $j$ growing subexponentially in $2^j$. Taking a shorter time period must preserve spatial lengths, field normalization, couplings and boundary conditions. Adding a scalar multiple of $T^w$ to $A$ is harmless. A slab occupying half or more of the shorter period needs a separate estimate.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Suppose $aL\to\ell>0$ on a common sequence with the stated purity. First take cutoff limits at each fixed $j$ with matched slabs and the shorter-moment bound above. The cubes then have periods $4\cdot2^j\ell$. [Midpoint interpolation](midpoint-gap.md) gives a rate at least $\log 2/(2\ell)$ if the fixed-time limits of a total centered family belong to one phase. Test a renormalized scalar word on the shorter rectangle first. Unbounded short-period moments or incompatible couplings invalidate this application. A scalar subspace alone cannot certify the full theory.
