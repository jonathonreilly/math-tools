---
name: Occupation-tail threshold after rounding a density matrix
does: Convert a fractional-power exchange estimate into a sharp decay threshold against a fixed pair gain.
use_when: Small occupations can recover energy, but a positive linear penalty controls their total trace.
kind: comparison
field: Density matrix functionals
status: proved
checked: CHECKED by Codex by Schatten norm comparison and optimization of the one-variable lower bound.
source: https://doi.org/10.5281/zenodo.25652425 §6.2 P1–P6, pp. 22–24, with §4.5 on the separate neon claim
found: 2026-12-26
---

## Statement

**PROVED** (scalar step). Let $Z\ge256$, $1/2<\alpha<1$. Suppose each competing value $E$ below a reference $H$ admits $\epsilon\ge0$, $u\ge\epsilon/4$ with
\[
(E-H)/Z^2\ge u/2-(7\epsilon+5\epsilon^\alpha+7u)/Z .
\]
Then $\inf E\ge H-C Z^{-p}$ with $p=(2\alpha-1)/(1-\alpha)$, $C=5(1-\alpha)(80\alpha)^{\alpha/(1-\alpha)}$. For $\alpha=1$ the lower bound is $H$. If an exact trial has energy at most $H-g$, $g>0$, the comparison separates as soon as $CZ^{-p}<g$.

## Why it works

**CHECKED.** Round a positive trace-two contraction to its two most occupied orbitals. The tail $B$ has trace $\epsilon$ equal to the two leading holes. For $2\alpha\ge1$, $\|B^\alpha\|_{HS}\le\epsilon^\alpha$. For eigenvalues $n_i$, $\sum n_i^{2\alpha}\|\nabla\phi_i\|^2\le\epsilon^{2\alpha-1}\sum n_i\|\nabla\phi_i\|^2$ on the tail. These different powers govern cross and tail terms. The displayed hypothesis leaves $\epsilon/16-5\epsilon^\alpha/Z$ after absorption. Its minimum occurs at $(80\alpha/Z)^{1/(1-\alpha)}$. Restoring $Z^2$ gives the stated threshold.

## Limits

At $\alpha=1/2$ the loss is order one. The source uses a corrected orbital and a double excitation to obtain the independent gain. I did not verify those continuum estimates. Its separate neon conclusion assumes unavailable interval bounds. The synthetic formal model in §4.5 does not supply them.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. Try rounding a normalized transfer power to its leading projector, measuring discarded trace rather than rank. Reject if proving a small tail already requires the seed or if the comparison loses a square root at the critical exponent.
