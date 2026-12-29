---
name: A one-sided window from a Laplace disc
does: Find a small signed discrepancy in every sufficiently late window even with a growing multiplier.
use_when: The scale of a second cutoff is free after a coefficient has been chosen.
kind: bound
field: Analytic number theory
status: proved
checked: Codex checked the majorants and derived a linear window by hand.
source: https://doi.org/10.5281/zenodo.25654200 (Thm. 18.1, pp. 169–170 and §533.1, p. 1826)
found: 2026-12-26
---

## Statement

PROVED. Let real measurable \(E,F\) on \([0,\infty)\) have absolute value at most \(Ce^v\). Suppose both transforms \(\int_0^\infty e^{(1-s)v}E(v)\,dv\) and likewise for \(F\), initially on \(\Re s>2\), extend holomorphically to a neighborhood of \(|s-4|\le3\). For all sufficiently large \(t\), for every \(0\le X\le e^t\), some \(u\in[t,t^2]\) satisfies \(E(u)-XF(u)\le e^{-t}\).

CHECKED refinement. Choose \(3<R<4\) with the enlarged closed disc still inside that neighborhood. For any \(a>8/\log(R/3)\) and \(B>3+a\log3\), the same holds with \([t,Bt]\).

## Why it works

CHECKED. Cauchy's estimate at 4 bounds the absolute signed \(v^k e^{-3v}\) moment of each function by \(t k!R^{-k}\) once \(t\) dominates both boundary suprema. Differentiation there is justified by exponential decay. Write \(D=e^{-3v}(E-XF-e^{-t})\). Globally \(D\ge-e^{2t-2v}\) for large \(t\). If the conclusion fails on \([t,U]\), then
\[
 v^k(D+e^{7t-Rv}+e^{2t-U-v})\ge0
\]
since the added terms cover the loss below \(t\) and above \(U\), respectively. Integrate and divide by \(k! e^{-t}/3^{k+1}\). The negative constant contributes −1. The three positive bounds are
\(e^{8t}(3/R)^{k+1}, e^{3t-U}3^{k+1}, 3e^{3t}(3/R)^k\).
They all vanish for \(k=\lceil at\rceil,U=Bt\). The source uses \(k=\lceil t^2/9\rceil,U=t^2\).

## Limits

ARGUED. The point depends on the multiplier. There is no simultaneous point for a list of unrelated tests. A singularity at 1 obstructs the argument, as \(E=1,F=0\) demonstrates. Uniformity over a family requires control of the radius surplus and boundary maxima.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. One might select a passing mesh for a fixed physical side using a step function of log cutoff. First test the transform of the unsigned defect itself. A persistent positive floor gives a singularity at the critical abscissa or worse. No such continuation is known here and selecting a growing physical side would miss the target. Open.
- Dirichlet error terms (2026-12-26). PROVED use in §533.1 after the ratio of multiplicities is fixed. No independent verification of the ensuing arithmetic construction.
