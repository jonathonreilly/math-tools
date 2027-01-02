---
name: Frobenius cancellation for a Cayley plane design
does: Reduces 27 idempotence equations to two scalar equations and produces a tight orbit.
use_when: An additive character action diagonalizes a cubic form and an orbit needs flat off-zero moduli.
kind: construction
field: Exceptional Jordan algebras and designs
status: proved
checked: CHECKED by the reader for the line orbits, normalization and Gram sum.
source: https://arxiv.org/pdf/2612.35542 §§2–4, especially (4.1), Proposition 4.5 and Theorem 4.6, pp. 7–10
found: 2026-12-26
---

## Statement

PROVED. Put $F=\mathbb F_3[Z]/(Z^3-Z+1)$, $b,c$ the coefficients of $Z,Z^2$, $\omega=e^{2\pi i/3}$. Colour the line $\{x,x\pm d\}$ by $\phi=\omega^{b(x/d)}$ using the unique square direction among $\pm d$. Use the real space $a_{-x}=\bar a_x$ with inner product $3\sum a_x\bar a'_x$. In the paper's Albert model a point has $a_0=1/3$ and
\[
a_y^2=\sum_{L=\{y,x,x'\}}\phi(L)a_xa_{x'}.
\]
Take $a_x=z$ on nonzero squares, $\bar z$ on nonsquares, $z^3=(5-3i\sqrt3)/9126$. The 27 vectors $(\omega^{b(vx)}a_x)_x$, $v\in F$, are points with mutual inner product $4/13$, a tight projective 2-design.

## Why it works

CHECKED. Changing the base point adds $0,\pm1$ to $x/d$, invisible to $b$. Square scaling and conjugation leave only $0,-1$ to test. At $0$ need $13|z|^2=1/9$. At $-1$ index directions by $1/s$ for square $s$. Cubing increments $b(s)$ by $c(s)$ without changing $c$ or the square classes of the other two points. All triples with $c\ne0$ cancel. Besides $1$, the surviving squares are $-Z,-Z\pm1$ since $Z^{13}=-1$. Their other two points are nonsquares (ratios of the conjugates of $Z$ with a minus sign). This gives $(1-3\omega)\bar z^2=z/3$. Character multiplication preserves the equations by the zero line sum. For distinct translates the Gram entry is $1/3-3/117$ by orthogonality.

## Limits

PROVED in Appendix A, not checked here, is the determinant identification with the real Albert algebra. CITED for the design interpretation is the two-moment criterion of §4.2. A flat complex vector by itself need not be a point.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. The cancellation requires a fixed phase on each product orbit, which a Wilson weight need not preserve.
- SIC existence in arbitrary dimension (2026-12-26) — ARGUED, untested. Try the idempotent equations in a Weyl basis and first test whether a stabilizer cancels whole phase orbits.
