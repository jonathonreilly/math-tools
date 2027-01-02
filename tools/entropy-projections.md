---
name: Simultaneous entropy transfer for integer projections
does: Move balanced homogeneous projection-entropy inequalities between lattice laws and densities without dropping a lattice index.
use_when: Several projected entropies must be approximated by the same quantization or digit encoding.
kind: comparison
field: Additive combinatorics
status: proved
checked: CHECKED by Codex by reconstructing the conditional entropy squeeze, the carry-free encoding and the Gaussian witness.
source: https://arxiv.org/pdf/2612.36044v1 Theorem 3.3, Propositions 3.12 and 3.19, Theorem 4.1, pp. 4–10
found: 2026-12-26
---

## Statement

PROVED. Take a finite family of integer matrices $A$ with $d$ columns, including $I_d$, each mapping $\mathbb Z^d$ **onto** $\mathbb Z^{r_A}$. For a single law form the tuple $v=(H(AX))_A$ in the discrete case or $(h(AX))_A$ for densities. The closures of the sets of $cv+t(r_A)_A$, $c>0,t\in\mathbb R$, agree for finite-support lattice laws and compactly supported densities with finite differential entropy. The same holds allowing arbitrary lattice laws of finite entropy and densities with every displayed entropy finite. Thus continuous degree-one homogeneous tests invariant under adding the row-count vector times any real constant have the same sign constraints.

## Why it works

CHECKED. For bounded continuous-law $X$ use $X_n=\lfloor nX\rfloor$ coordinatewise. Independent uniform unit-cube noise $U$ gives $h((AX_n+U)/n)=H(AX_n)-r_A\log n$. Uniform convergence on a bounded box gives upper semicontinuity by relative entropy. For the identity the reverse inequality follows by uniformizing within cells. Complete $A$ to a unimodular stack $(A,B)$, use convergence for the joint entropy by bijectivity, and subtract an upper semicontinuous conditional entropy for the $B$ part. This avoids commuting rounding and projection.

In reverse take independent copies $X^{(i)}$ of a finite-support law, $Y_0$ independent uniform in a cube, $Y_i=X^{(i)}+Y_{i-1}/b$. Choose one base so every projected tail lies in $(-1/2,1/2)^{r_A}$ after division by $b$. The latest projected digit is recoverable. Hence $h(AY_n)=nH(AX)+h(AY_0)-nr_A\log b$.

## Limits

CHECKED. For $A=[2]$, the discrete entropy does not change on doubling, whereas differential entropy gains $\log2$. The surjectivity assumption prevents that error. I did not check general tail truncation or the full Gaussian optimality calculation. PROVED. Gaussian optimality in §4 concerns only Gaussian inputs.

## Tried on

- **Sum–difference problem (2026-12-26)** — CHECKED, worked for a lower bound. For coprime nonzero unequal integers $a,b$, test $H(aX+bY)\le\alpha\max(H(X),H(Y),H(X+Y))-(\alpha-1)H(X,Y)/2$. Equal unit variances with correlation $-1/2$ give projected variances $1,1,1,a^2-ab+b^2$ and determinant $3/4$. Transfer forces $\alpha\ge1+2\log(a^2-ab+b^2)/\log(4/3)$. Sharpness for general laws is open in Conjecture 4.3.
- **Yang–Mills (2026-12-26)** — ARGUED, no direct use. Integral linear projections retain abelianized data and do not encode noncommuting products.
