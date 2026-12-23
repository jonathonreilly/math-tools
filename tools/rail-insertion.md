---
name: Visit-preserving insertion of path periods
does: A scalar cut matches the complete visit list of every site after stretching a periodic segment.
use_when: A path drifts through a cut and the local update depends on every earlier visit.
kind: construction
field: Lattice dynamical systems
status: proved
checked: Clamped shift, endpoints and lap descent by Codex (hand check)
source: https://hexagonmath.org/2612.05796v1 §§3–6, Lemmas 1–4 and Proposition 4, pp. 3–6
found: 2026-12-22
---

## Statement

PROVED. On a discrete path with labels, on times $[A,B]$ let labels repeat with period $T$ and positions satisfy $p(s+T)=p(s)+u$ wherever both indices belong to the segment. Let $g$ be linear with $e=g(u)>0$. Require $g(p(s))<c$ for **all** times $s<A+T$ and $g(p(s))\ge c+e$ for **all** $s>B-T$ of the passage. Insert $N$ copies of a period, translating the suffix by $Nu$. At site $z$ the new ordered label list equals the old one at
$$z-ku,\qquad k=\min(N,\max(0,\lfloor(g(z)-c)/e\rfloor)).$$

## Why it works

CHECKED. The interval $[A+kT,B+kT]$ matches by translation. For $k>0$ earlier inserted visits lie below the required slab, as does the old prefix relative to $z-ku$. For $k<N$ the suffix lies above it. At the two clamps extend the match over the unchanged prefix or translated suffix.

PROVED application. If each site's visits from lap one onward match those of a single predecessor site with indices reduced by one, and lap zero is disjoint from laps $\ge K$, check alternation through $K$ and white first reads on $K$. Pull any successive pair back until the earlier lap is zero. Pull late first reads back to $K$. Thus only finitely many initial black marks are needed for a flip rule.

## Limits

Cuts for overlapping passages must give the same predecessor wherever both can contribute. Net displacement must also close. I checked the slanted displacement cancellation $4(5,1)+5(-4,0)+(0,-4)=0$, not all seed words or region cases.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Inserting lattice slices must account for the entire distribution on the cut.
- Langton's ant (2026-12-22) — PROVED use for non-square spirals. A collision between unmatched passages is a quick falsifier for proposed new shapes.
