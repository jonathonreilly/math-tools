---
name: Obstructing iterative roots by ends of a periodic locus
does: Force odd root order and a uniform displacement from an exchange on a noncompact family of periodic states.
use_when: Periodic states form a continuum so counting finite cycles fails.
kind: counterexample
field: Discrete dynamics
status: proved
checked: CHECKED by Codex by classifying the periodic pairs and separating the two ends.
source: https://github.com/arivero/navstokgap/blob/ab8ff1d1bbcee18c21a6dc4c9c8af14a35e405a3/notes/newton-polygon-cannot-be-halved.md §§1–2 Proposition 1, Theorem 2 and corollary
found: 2026-12-26
---

## Statement

PROVED. In the plane take \(\det(x,y)>0\), or in three dimensions \(x,y\) linearly independent. On this state space set \(S(x,y)=(y,g(|y|)y-x)\) for continuous real \(g\) on positive radii with exactly one zero \(r\). If \(R\) is a continuous self-map and \(R^N=S\) for a positive integer \(N\), then \(N\) is odd. Some pair of radius \(r\) at angle \(\pi/4\) or \(3\pi/4\) changes its angle by at least \(\pi/4\) under \(R\).

## Why it works

CHECKED. \(R\) commutes with \(S\) and has inverse \(R^{N-1}S^{-1}\). For a four-periodic sequence, \(x_0+x_2=g_1 x_1=g_3 x_3\). If \(g_1\ne0\), then \(x_3\parallel x_1\) and \(x_1+x_3\parallel x_0\), hence \(x_3=-x_1\), contradicting \(g_3=g_1\). Rotate the argument. Thus \(\mathrm{Fix}(S^4)\) consists exactly of pairs on the radius-\(r\) circle or sphere, parametrized by a rotation and \(\theta\in(0,\pi)\). The compact connected rotation factor leaves two ends. \(S\) sends \(\theta\) to \(\pi-\theta\), so \(R\) exchanges ends and \(N\) is odd. If both angle slices moved less than claimed, the image of the first slice would lie below \(\pi/2\). Its large-angle complementary component would contain the image of the second slice, although end exchange puts that image in the other component.

## Limits

The invariant locus and its two ends matter. Adding a clock or dropping continuity may change the conclusion. No check of the semiclassical extension.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Failed for positive Euclidean transfer operators. Spectral calculus gives positive roots for any order. Their action need not be a continuous deterministic map of the classical phase space.
