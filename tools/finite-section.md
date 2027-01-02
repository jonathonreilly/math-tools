---
name: Forcing a section through a finite locus
does: Recover one geometric section from local point data confined to a fixed finite subscheme.
use_when: A cover of the curve maps to a target where abelian descent already controls rational points.
kind: local-to-global
field: Anabelian geometry
status: proved
checked: CHECKED the two compactness arguments and the direction of the coset action by hand.
source: https://arxiv.org/pdf/2612.37200v1 §2, Lemmas 2.1–2.3 and Props. 2.4–2.5, pp. 3–4
found: 2026-12-28
---

## Statement

PROVED using CITED finite descent. Let $C$ be a smooth projective geometrically connected curve of genus at least one over a number field $k$. Let $s$ be a continuous splitting of $\pi_1(C)\to G_k$, up to conjugation by $\Delta=\pi_1(C_{\bar k})$, such that each local restriction is induced by $x_v\in C(k_v)$. If some finite closed subscheme $D\subset C$ contains $x_v$ at every finite place, $s$ is induced by a point of $D(k)$. In particular, if a nonconstant $k$-map to a smooth projective geometrically connected positive-genus curve sends the section to that of a rational point, use its finite fiber for $D$.

## Why it works

On each connected finite étale cover defined by an open subgroup containing $s(G_k)$, local conjugators give fixed cosets and hence lifts of the local points inducing the lifted section. Pull each finite abelian torsor back by that section and subtract the resulting global class. Its local restrictions cancel the fiber classes, so the lifts survive finite abelian descent. CITED Stoll's finite-subscheme theorem gives a rational point on the cover above $D$.

CHECKED. For characteristic open $K\subset\Delta$ use the covers for $Ks(G_k)$. Their rational images in the finite set $D(k)$ have the finite intersection property by refinement, so one $x$ works for every $K$. Fixed cosets give nonempty closed sets of $\delta\in\Delta$ conjugating $s_x$ to $s$ modulo $K$. Intersect again by compactness. These $K$ are cofinal by finite topological generation, so one conjugator works exactly.

## Limits

A rational point on one cover does not suffice. The mapping variant needs local injectivity of the point-section map at finite places. I did not reprove the local section theorems or Stoll's input.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen.
- Grothendieck section conjecture over number fields (2026-12-28) — ARGUED. Open as a general strategy. Seek a section-dependent cover mapping to a positive-genus descent target. A constant map or an infinite uncontrolled fiber kills this route.
