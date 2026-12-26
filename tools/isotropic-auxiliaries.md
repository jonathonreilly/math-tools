---
name: Two auxiliary factors for a constrained formal variation
does: Realize an arbitrary higher-order scalar change as one component of a fixed symplectic loop acting on units.
use_when: A variation formula requires a constant frame, unit coordinates and no mixing of distinct summands.
kind: construction
field: Cohomological field theory
status: proved
checked: CHECKED by scan author by multiplying the nilpotent generator, verifying the unit inputs and the degree truncation.
source: https://arxiv.org/pdf/2612.40500v1 §5.1–5.3, Proposition 5.3 pp. 19–20 and Theorem 5.5 p. 21
found: 2026-12-26
---

## Statement

PROVED. For $\lambda\in\mathbb C^\times$, $h\in u\mathbb C[[u]]$, there exists $P(u)$ independent of $t$, $P(0)=I_3$, $P(-u)^TP(u)=I_3$, with
\[
 [P(u)(\lambda,1+t/2,i(1-t/2))^T]_1=\lambda+t h(u).
\]
All three inputs are units in $\mathbb C[[t]]$. For multilinear forms splitting as a sum on the three factors, with mixed insertions zero, a variation rule inserting $-z\,\partial_t(P(-z)\phi_t)$ therefore inserts $-zh(-z)$ on the first factor if at least one old insertion is there and all are there.

## Why it works

CHECKED. Use $b=(h(u),ih(u))$ and
\[
 M(u)=\begin{pmatrix}0&b(u)\\-b(-u)^T&0_{2\times2}\end{pmatrix}.
\]
Then $M(-u)^T=-M(u)$ and $b(u)b(-u)^T=0$, so the first row of $M^2$ is zero and $M^3=0$. Take $P=I+M+M^2/2$. Its first row is $(1,h,ih)$ and the two constants cancel. In the paper a CITED divisor equation in a compatible frame gives the variation rule after the leg transformation. Repeated insertions have degree at least $2m$ at order $m$. For tame forms vanishing above $3g-3+n+m$, the Taylor sum stops at $m=3g-3+n$.

## Limits

This is bilinear transpose, without conjugation. Positive definite real or Hermitian auxiliary directions do not have the displayed isotropic cancellation. With no old marking the projection argument fails. Neither the categorical comparison nor Givental–Teleman reconstruction was independently checked.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. A formal source variation might be encoded this way, but the isotropic pair has zero bilinear norm and nonzero Hermitian norm. Replacing transpose by adjoint immediately fails the test needed for a direct positivity-preserving interpolation.
