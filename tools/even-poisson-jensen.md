---
name: Symmetrized Poisson–Jensen bound
does: Lower-bounds a weighted count of zeros from two real readings and a growth bound on a larger disk.
use_when: Real growth beats the quadratic remainder of an even Poisson kernel.
kind: counting
field: Complex analysis and random-cluster models
status: proved
checked: Codex checked the even-kernel constant and two-radius subtraction by hand. No proof replay.
source: https://doi.org/10.5281/zenodo.25650021 Lemma 4.1 and pp. 10–11
found: 2026-12-26
---

## Statement

**PROVED.** Let $F$ be entire with $F(0)=1$, $M(R)=\log\max_{|z|\le R}|F(z)|$ and $J(R)=\sum_{|a|\le R}\log(R/|a|)$ over zeros with multiplicities. For $0<r\le R/2$,
$$
 0\le J(R)\le M(R),\qquad
 \frac{\log|F(r)|+\log|F(-r)|}{2}\le J(R)+\frac{16}3(r/R)^2 M(R).
$$
At zeros take $\log 0=-\infty$. For $0<u<R$, $N(u)\log(R/u)\le J(R)-J(u)\le N(R)\log(R/u)$ with $N$ the closed-disk count.

## Why it works

**CHECKED.** The boundary log modulus has mean $J$ and mean absolute value at most $2M$. The zero-free quotient after removal of inner Blaschke factors gives a harmonic majorant. Averaging the two Poisson kernels leaves a nonconstant series of norm at most $2(r/R)^2/(1-(r/R)^2)$. Take a limit from larger radii at boundary zeros. Subtraction caps the contribution per zero.

## Limits

**CHECKED.** A quadratic profile can come from the zero-free Gaussian exponential. To use a large fixed ratio $R/r$, look for growth exponent strictly below two and control at a still smaller radius. This counts multiplicities, with no sign cancellation.

## Tried on

- Yang–Mills mass gap (2026-12-26). **ARGUED · open.** For centered action moment transforms the maximum is at a real endpoint. Test the real growth before trying a sparse zero count. A large count needs separate evidence of distinct locations and failure of matching between volumes. The meromorphic volume ratio does not meet the hypotheses.
