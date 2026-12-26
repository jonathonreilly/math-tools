---
name: Flattening a Heisenberg fundamental region around a ball
does: Replace intersecting period faces by paired graphs with only four isolated contacts.
use_when: Cusp translations shear the vertical coordinate and a fundamental region cuts through a spinal sphere.
kind: construction
field: Complex hyperbolic geometry
status: proved
checked: Codex checked the seam and all four contacts and corrected a boundary-only overlap assertion.
source: https://arxiv.org/abs/2612.40158 §5.1 pp. 15–18, (5.1)–(5.2) and Lemma 5.1
found: 2026-12-26
---

## Statement

PROVED. Set $a=\sqrt2$. In $(x,y,t)\in\mathbb R^3$ take commuting translations $A:(x,t)\mapsto(x+2a,t-4ay)$ and $P:t\mapsto t+4$, with other coordinates fixed. On $|x|\le a$ set
\[
b=0\quad(x^2+y^2\le2),\qquad b=2x(x^2+y^2-2)/y\quad(x^2+y^2>2).
\]
Then $|x|\le a,\ |t+b|\le2$ is a closed fundamental region with disjoint translated interiors. It contains $B=\{(x^2+y^2)^2+t^2\le4\}$ with boundary contacts only at $(\pm a,0,0),(0,0,\pm2)$. No nonidentity translate of $B$ meets the interior.

## Why it works

CHECKED. The outer formula costs at most $2a|y|$ near $y=0$. Its side values $\pm2ay$ absorb exactly the translation shear. Reduce $x$ first and then reduce $t+b$ modulo four. Uniqueness holds in the open strips. On the ball projection the correction vanishes. A horizontal translate can touch the strip only at an extremal horizontal coordinate, and a pure vertical translate can touch only at an extremal height.

## Limits

The closed intervals for vertical reduction can share endpoints. On p. 17 the inference $n=0$ for a closed overlap with $m=0$ needs the interior qualification, as $(0,0,2)=P(0,0,-2)$. This leaves the stated tiling intact. I did not audit all face pairings in the octahedral assembly.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A scalar shear with an exactly adjustable side trace does not describe noncommuting Wilson holonomies. No open-problem transfer identified.
