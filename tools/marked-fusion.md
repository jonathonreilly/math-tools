---
name: Root-of-unity fusion with a distinguished site
does: Determine a partially symmetric form factor by duplicating the marked variable in one alternant.
use_when: Fusion deletes two ordinary variables and contributes two factors involving the unpaired site.
kind: algebraic
field: Integrable spin chains
status: proved
checked: CHECKED by Codex on alternant deletion, degree and interpolation including the small base
source: https://hexagonmath.org/2612.07441v1 §§2–5, inhomogeneous theorem and fusion lemmas
found: 2026-12-28
---

## Statement

PROVED. Put $q=e^{2\pi i/3}$. Let $s_m(x)$ be the alternant with the first $m$ nonnegative exponents congruent to 0 or 1 modulo 3 divided by the Vandermonde in the same row order, extended polynomially at coincidences. Suppose $X_n(u;x_1,\ldots,x_{2n})$ is polynomial, symmetric in the $x$'s, of degree at most $2n-1$ in each of them, with $X_1=-(u^2+2u(x_1+x_2)+x_1x_2)$. For $n\ge2$ require
\[
 X_n(u;t,q^2t,x')=-(u-qt)^2\prod_{x\in x'}(x-qt)^2 X_{n-1}(u;x').
\]
Then $X_n=(-1)^n s_{2n}(x)s_{2n+2}(u,u,x)$.

## Why it works

In the paper a reversed polynomial state is paired with the spin-flipped state after extracting monomial factors. Exchange matrices cancel away from site one. Fusion at an unmarked pair projects to one spin channel. To solve the resulting recursion replace each numerator column of degree $3+e$ by $(x^3-t^3)x^e$. The first two rows vanish there. Vandermonde division leaves exactly $x-qt$ per remaining row, hence the two copies of $u$. The degrees add to $(n-1)+n$. The difference has $2(2n-1)$ generic roots $q^{\pm2}x_j$ in one ordinary variable, forcing zero.

## Limits

CHECKED the interpolation, including $s_4=e_2$ at the base. I did not reconstruct the cited quantum Knizhnik–Zamolodchikov vector. The finite odd-ring identity is distinct from the continuum amplitude, which requires the paper's S1–S4 scaling inputs.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. The Wilson transfer problem has no identified spectral parameters obeying this fusion and degree cutoff. Test a two-plaquette contraction before seeking a polynomial hierarchy.
