---
name: Three-point obstruction to a common distance law
does: Exclude an atomless or atomic random center with prescribed constant distances along an open edge.
use_when: Almost-sure distance equalities are known separately for each target and the common metric may be truncated.
kind: rigidity
field: Geometric group theory
status: proved
checked: Finite intersection and the two-gate distance formula (Codex, by hand)
source: https://hexagonmath.org/2612.08171v1 §2 Proposition 2.3 and Theorem 2.4 pp. 5–6
found: 2026-12-26
---

## Statement

PROVED in a Tits component. CHECKED metric form. In a length space let $J$ be an open isometric edge interval of length $\ell$, with closure an isometric segment and boundary exactly its two ends. For three distinct $p_i\in J$ there is no probability law of $Z$ with $d(Z,p_i)=\theta$ almost surely for each $i$, for a common finite $\theta>\ell$. More generally, on an isometrically embedded open region with $m$ boundary gates, a common sphere centered outside cannot contain more than $m$ points if the distances from each gate to the candidates are pairwise distinct for that gate.

## Why it works

Intersect only the finitely many full-measure events. The center lies outside the segment. Parametrizing by length, the distance equals $\min(d(Z,a)+t,d(Z,b)+\ell-t)$ by the last entry of an approximating path and the triangle inequality. Each affine branch can hit the level once. For several gates choose a minimizing gate for each point and use the pigeonhole principle.

## Limits

In the source one must first prove the support has Tits path diameter at most $\pi$. Equality of the angular distance $\min(\pi,d_T)$ at $\pi$ would not suffice. CITED boundary dynamics and the real-analytic wall description were not checked. The argument needs an actual open edge, not merely a geodesic in a larger space.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. Gauge orbit space provides no such open interval with two mandatory entrances.
