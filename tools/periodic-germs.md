---
name: Gluing transported sections along a backtracking circle
does: Capture the local fundamental group of a punctured neighborhood inside a subgroup with a central winding element.
use_when: A periodic family of charts tracks an embedded circle with degree one and many returns.
kind: local-to-global
field: Geometric topology
status: proved
checked: Codex checked the interval gluing and the conjugacy qualification by hand.
source: https://hexagonmath.org/2612.07572v1 §6, central element and lifting proposition, §7.2 step 2
found: 2026-12-28
---

## Statement

PROVED — Here is the lifting proposition in its local setting. Let $C$ be a topologically embedded circle in the interior of a 3-manifold neighborhood $N$, with $M=\operatorname{int}N\setminus C$ connected. Take a ball $V$ with $a\in K\subset V$ a relatively closed knot portion, $V\setminus K$ path connected. Suppose $F:V\times S^1\to\operatorname{int}N$ is continuous, each $F_t$ an open embedding, $F_t^{-1}C=K$, and $F_t(a)$ traces $C$ with degree one. For $y\in V\setminus K$ let $\zeta$ be its track and $\Lambda=\langle (F_0)_*\pi_1(V\setminus K,y),\zeta\rangle$ in $\pi_1(M,F_0 y)$. Then $\zeta$ is central in $\Lambda$, and some open $U$ around $C$ has $U\setminus C\hookrightarrow M$ lifting to the connected cover of $\Lambda$. At each base point the induced image lies in a conjugate of $\Lambda$. Any winding character sending $\zeta$ to one survives conjugation.

## Why it works

PROVED — Sweeping a loop gives a torus, proving commutation. The whole punctured product lifts by the covering criterion. Each slice gives a section, and path lifting identifies nearby times on smaller charts. CITED — Open 3-cells remain connected after removing the knot, so germ agreement at one point propagates throughout a common cell.

CHECKED — Unroll the track to $u(t+1)=u(t)+1$. On intervals about $u(t)$ agreement and disagreement are both open on the intersection. Along a compact time segment take a finite chain of nearby-time charts, subdividing so consecutive charts agree at their common transition. Their union on the line remains an interval. Each new chart agrees on its whole intersection with the union by connectedness. Equal lifted positions give the same germ. Degree one lets one adjust the time of any return by an integer. Compactness of the time-pair torus now gives one small ball on which all slice lifts agree at coincident images.

## Limits

Containment in a group with a central element does not put that element in the image. The paper uses a winding-preserving retraction to do this. For higher winding the integer adjustment can fail. I did not verify the embedded-torus construction, the cited 3-manifold results or the formalization.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use seen. A gauge orbit loop alone supplies neither the punctured-cell connectivity nor an estimate on a transfer spectrum.
