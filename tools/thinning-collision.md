---
name: Exact parity collisions under unknown thinning
does: Reduces indistinguishability under calibration uncertainty to a three-atom moment extremum.
use_when: A nuisance parameter forms an injective semigroup and the target is a sign.
kind: counterexample
field: Quantum statistics
status: proved
checked: Codex checked both extremal supports and the opposite direction
source: https://hexagonmath.org/2612.05847v1 §§5.1–5.3, equations (U2)–(U6)
found: 2026-12-22
---

## Statement

PROVED · Let \(T_r\) retain each of a random nonnegative integer number of objects independently with probability \(r\). For input laws of mean at most 1 let \(\Pi(p)=\sum(-1)^np_n\). Fix \(0<\kappa\le1\) and one unknown fixed detection rate in \([\eta_-,\eta_+]\subset(0,1)\). The sets of complete observed laws from \(\Pi\le-\kappa\) and \(\Pi\ge\kappa\) intersect iff \(M(1-\eta_-/\eta_+)\ge\kappa\), where
\[
 M(u)=\begin{cases}
 -\kappa+2u-3(1-\kappa)u^2+2(1-\kappa)u^3 &u\le1/2,\\
 -\kappa+(1+\kappa)u&u\ge1/2.
 \end{cases}
\]

## Why it works

CHECKED · By injectivity on generating functions, equality forces the higher-rate input to be \(T_{1-u}\) of the lower-rate one, with \(1-u\) the ratio of rates. For \(x=1-2u\ge0\) maximize \(E(-x)^N\) with odd mass \(a\ge(1+\kappa)/2\). Put even mass at 0. The secant of \(x^n\) at 1 and 3 lies below all odd lattice values. Thus use masses \((3a-1)/2,(1-a)/2\) there, and minimize \(a\). For \(u\ge1/2\) use 0 and 1. Both maxima increase with \(u\). In reverse, the even secant at 0 and 2 and odd mass at 1 give a lower bound \(u^2+\kappa(1-u)^2\) for \(u\le1/2\), and nonnegativity afterwards.

## Limits

Only equality of complete laws is tested. Strict separation does not set the sample cost. Additional absolute calibration breaks the model. I did not verify the critical-layer statistics.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No use seen. Wilson blocking has no established injective thinning semigroup on a parity statistic.
