---
name: Fixed-frame compression for completing a unitary block
does: A trace defect in fixed approximate null frames restricts missing matrix data to a small neighborhood of a lower-dimensional unitary group.
use_when: A discretized seed controls two rectangular blocks and direct phase enumeration is prohibitive.
kind: computation-to-proof
field: Complex Hadamard matrices
status: conditional
checked: Codex derived the exact-frame reduction and a one-sided fixed-frame bound. No floating-point cover or code was verified.
source: https://arxiv.org/html/2610.17090v1 §9.3.4 on family 266, §§2–3
found: 2026-12-22
---

## Statement

**CITED** application, **CHECKED** lemma. Let $H=\left(\begin{smallmatrix}A&B\\ C&D\end{smallmatrix}\right)$ have $H^*H=s^2 I$ with $s>0$, $A$ of size $r$ square and $D$ of size $n$ square, $n>r$. Suppose $B,C$ have rank $r$. For isometric frames $K_B,K_C$ onto $\ker B,\ker C^*$ the compression $K_C^*DK_B$ is $s$ times a unitary of size $n-r$. The action on $(\ker B)^\perp$ is fixed by $DB^*=-CA^*$.

For **any** fixed isometric $n\times(n-r)$ frames $U,V$, set $Y=V^*DU$. If $\operatorname{tr}(s^2I-Y^*Y)\le\eta<s^2$, there exists unitary $W$ with
\[
 \|Y-sW\|_F\le\frac{\eta}{s+\sqrt{s^2-\eta}} .
\]
For $r=2,n=4,s=\sqrt6,\eta=0.32$ this reduces the free compressed search to a thickening of $U(2)$ subject to the defect certificate.

## Why it works

From $D^*D=s^2I-B^*B$ and $C^*D=-A^*B$, $D$ sends $\ker B$ isometrically up to $s$ into $\ker C^*$, of the same dimension. For fixed frames the singular values $\sigma_i$ are at most $s$. The nonnegative deficits $s^2-\sigma_i^2$ each lie below $\eta$. Take the unitary polar factor and sum $s-\sigma_i=(s^2-\sigma_i^2)/(s+\sigma_i)$, which dominates their Euclidean norm after summation.

## Limits

The trace defect must hold for every exact solution in the seed cell. For approximate frames, recovering the other blocks requires further error control. A bound on an unsigned trace without the contraction hypothesis permits cancellation. The survey reports a conditional numerical calculation for the headline result.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, untested.** Try covering the remaining degrees of freedom of a finite boundary intertwiner. A growing null dimension or a defect of order $s^2$ removes the advantage.
- Mutually unbiased bases in non-prime-power dimensions (2026-12-22) — **ARGUED, open.** Bound the minimum singular value of the seed blocks over each cell before constructing fixed frames. Near rank drops require a different atlas.
