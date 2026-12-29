---
name: Trading shear for matter at fixed optical transfer
does: Constructs a vacuum and a radiating plane wave with identical area history and neutral transmission.
use_when: An observable integrates a profile while a constraint fixes a squared derivative plus a positive source.
kind: counterexample
field: Inverse problems in relativity
status: proved
checked: CHECKED by Codex by hand for the profile ordering, transmission integral and signed amplitude. No global extension considered.
source: https://doi.org/10.5281/zenodo.25644562 §§1–3 pp. 1–3, Theorem 1
found: 2026-12-28
---

## Statement

**PROVED.** For every $L>0$ there are smooth metrics $-2du\,dv+dx^T h(u)dx$ on $[-L,L]\times\mathbb R^3$, $h=a^2\mathrm{diag}(e^{2\beta},e^{-2\beta})$, with identical flat end collars, identical $a>0$ and identical $I=\int_{-L}^L h^{-1}du$. One is nonflat vacuum and the other solves source-free Einstein–Maxwell with zero cosmological constant and nonzero Ricci on an open set. Thus all crossing geodesic endpoint data in this marking and all neutral scalar mode transfers at nonzero $v$-frequency coincide.

## Why it works

**CHECKED.** Integrate four ordered disjoint nonnegative smooth interior bumps of equal positive integral on $(-L,0)$, starting at zero, using signs $+ - + -$ and $+ + - -$ and a common small amplitude. Call the primitives $b,c$ and extend oddly. On the negative side $0\le b\le c$ with strict inequality somewhere, but $Q=(b')^2=(c')^2$. Solve $a''=-aQ$, $a(0)=1$, $a'(0)=0$. It stays positive by smallness. Oddness reduces $I$ to a scalar times identity. Strict monotonicity selects $s\in(0,1)$ with $\int a^{-2}\cosh(2sc)=\int a^{-2}\cosh(2b)$. Use $\beta=b,sc$. The latter leaves $R_{uu}=2(1-s^2)Q$, realized by $F=ae^{sc}\sqrt{2(1-s^2)/\kappa}\,b'\,du\wedge dx_1$ for Einstein coupling $\kappa>0$.

For $p=h\,dx/du$ and tangent norm $\eta$, the displacements are $Ip$ and $p^TIp/2-L\eta$. The scalar multiplier at frequency $(k,q)$ is $(a_-/a_+)\exp(i(q^TIq+2Lm^2)/(2k))$.

## Limits

**CHECKED.** Interior shear, charged probes or Ricci distinguish the profiles. The degenerate $k=0$ mode is outside the calculation.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED.** No direct application. Matching a scalar observable need not specify all probes, but these metrics give no counterexample to Wilson transfer identities.
