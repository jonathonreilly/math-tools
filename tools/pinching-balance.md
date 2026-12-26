---
name: Balancing the trace defects of two pinches
does: Bound the loss from pinching a positive matrix by the gain from pinching its square with the sharp coefficient.
use_when: A recursive estimate contains both diagonal blocks and squared column norms of the same operator.
kind: bound
field: Matrix inequalities
status: proved
checked: Codex checked the common-weight reduction, scalar comparison and rank-one equality case
source: https://hexagonmath.org/2612.08384v1 §§8.1–8.2, Lemmas 20 and 22, pp. 22–24
found: 2026-12-26
---

## Statement

PROVED. For any finite positive semidefinite Hermitian $M$, let $E$ delete cross blocks of an orthogonal two-block splitting. For $1<s<2$, $q=s/2$, put $\kappa=(2^{1-q}-1)/(1-2^{1-s})$. Then
\[
 \operatorname{Tr}(E(M^2))^q-\operatorname{Tr}M^s
 \ \ge\ \kappa\big(\operatorname{Tr}M^s-\operatorname{Tr}(E M)^s\big).
\]
All powers are inside traces. The coefficient cannot increase.

## Why it works

Write the diagonal blocks as $A,C$ and the cross block as $\sqrt A K\sqrt C$ for a contraction $K$. PROVED. For diagonal nonnegative $D,F$ and either sign,
$\log\det(I\pm\sqrt D K F K^*\sqrt D)\ge\sum |K_{ij}|^2\log(1\pm d_i f_j)$, requiring $\|D\|\|F\|<1$ for minus. Dilate $K$ to a unitary with zero padding. Bound $\operatorname{Tr}(H+L+tI)^{-1}$ from above by dropping Hermiticity in the variational quadratic for its trace and optimizing in mixed eigenbases. This gives the sum of inverse eigenvalue-pair sums weighted by squared overlaps. Integrate the resolvent with $H=D^{-1},L=\pm KFK^*$ and use continuity.

CHECKED. For eigenvalues $a,b$ of $A,C$, the minus comparison on the Schur complement of $tI+M$ uses $d=a/(t+a),f=b/(t+b)$. Integrating the log deficit against $t^{s-1}$ bounds the parenthesized loss above by the weighted sum of $(a+b)^s-a^s-b^s$. The plus comparison with $d=a/(t+a^2), f=b$ and the exchanged blocks, integrated against $t^{q-1}$, bounds $\operatorname{Tr}(E(M^2))^q-\operatorname{Tr}(EM)^s$ below by the sum of $(a+b)^q(a^q+b^q)-a^s-b^s$ with the very same weights. In each integration normalize by the unit scalar identity for the power, subtracting the linear part when $s>1$.

Put $x=a/(a+b)$, omitting a zero pair. One needs $x^q+(1-x)^q+\kappa(x^s+(1-x)^s)\ge1+\kappa$. With $z=|1-2x|$, the normalized excess $(x^r+(1-x)^r-1)/(2^{1-r}-1)$ is $1-\sum_{k\ge1}d_k(r)z^{2k}$ with $d_k(r)=\binom{r}{2k}/(2^{r-1}-1)$ positive and summing to one. The ratio $d_k(q)/d_k(s)$ increases by the binomial recurrence. Decreasing weights $z^{2k}$ thus give the comparison. The $2\times2$ all-ones matrix attains equality with nonzero loss.

## Limits

Two blocks only. At $s=1$ the coefficient is undefined. Extension to infinite-dimensional transfer operators needs trace convergence. The later equality classification for symmetric compression was not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing on a gauge-invariant two-block decomposition of a positive transfer power. Rearrange for an upper bound on $\operatorname{Tr}M^s$ from both pinched traces. Reject a conserved-sector split immediately since $[E_1,M]=0$ for the block projection $E_1$ makes both defects zero. Try a nonconserved block only if the two traces can be controlled uniformly with a common vacuum normalization. No Wilson bound obtained.
