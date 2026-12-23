---
name: "Weighted projection against a random denominator"
does: "Upper-bound a normalized second moment by recovering the contribution of selected numerator moments."
use_when: "Bounding a local partition function by its minimum makes a positive expansion too large."
kind: "bound"
field: "Spin glasses"
status: "proved"
checked: "Scan author checked the projection argument including the singular Gram case and the Gaussian specialization."
source: "Pei, https://hexagonmath.org/pdf/2612.06266v1#page=2, Lemma 2 and equations (2)–(4). The arbitrary-probe formulation is a hand deduction."
found: 2026-12-23
---

## Statement

For a probability law with real numerator $P\in L^2$, finite $d>0$, constant $c$ and $w=c-d^{-2}>0$ almost surely, take any real finite column $\psi$ with $E\|\psi\|^2/w<\infty$. Put $A=E[\psi\psi^\top/w]$ and $b=E[\psi P]$. Then $E(P/d)^2\le cEP^2-b^\top A^\dagger b$ with the Moore–Penrose inverse.

## Why it works

Project $\sqrt w P$ onto the span of the components of $\psi/\sqrt w$. A null direction of $A$ is orthogonal to $b$. In the source, Jensen first replaces $d^{-2}$ by the average of squared hyperbolic secants at fixed signs. The probe vector of deleted Gaussian couplings splits into parallel and transverse directions. The parallel inverse-weighted second moment is bounded by the transverse one by opposite monotonicity.

## Limits

When $d\ge1$ the gain must exceed $(c-1)EP^2$ just to beat ignoring the denominator. Symmetry can make every proposed moment zero. The inequality alone supplies no iteration.

## Tried on

- Yang–Mills mass gap (2026-12-23). Open. Integrate one Wilson link and test a centered numerator against closed plaquette contractions. An isolated open entry gives zero against a gauge-invariant numerator by a central sign.
