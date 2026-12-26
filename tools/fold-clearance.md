---
name: Smoothing a layered folding with explicit clearance
does: Convert a planar layered strip into a smooth isometric Möbius embedding while controlling aspect ratio and linking.
use_when: A candidate polygonal folding is short but finite-radius turns and jagged edges may spoil the embedding.
kind: construction
field: Geometric topology
status: proved
checked: CHECKED by Codex on the profile width, deck transformation and trimming margins
source: https://hexagonmath.org/2612.08299v1 §§2–3, smoothing lemma
found: 2026-12-26
---

## Statement

PROVED. Take an odd \(m\ge3\), a closed planar chain of lengths \(L_i>0\), unit directions \(d_i\) with consecutive directions neither parallel nor antiparallel, and distinct real heights \(z_i\), all cyclically indexed. On the width-one strip centered on edge \(i\), end the piece at the line through its final vertex parallel to \(d_i+d_{i+1}\), and start it at the preceding such line. Call the piece \(P_i\), its end crease \(c_i\), and the interval between consecutive heights \(I_i\). Require positive length along every parallel fibre of every piece. Let \(g_a>0\) be the minimum planar distance between \(c_i\) and \(P_j\) for \(z_j\) strictly inside \(I_i\), and \(g_b>0\) between distinct creases with intersecting height intervals. Empty minima are infinite.

If \(0<w<g_a,\ 3w/2<g_b,\ W=mw\le1/8\), there is a smooth flat Möbius band of aspect ratio at most \((\sum L_i+W)/(1-4W)\). Its core has the knot type of the chain at the given heights joined by vertical segments. Its linking with the boundary equals that in the polygonal surface with walls \(c_i\times I_i\).

## Why it works

Unfold the reflections and insert a rectangle perpendicular to each crease. Bend it by a unit speed plane curve with tangent angle the integral of a positive symmetric bump on \((0,1)\) of total mass \(\pi\), flat at the ends. The horizontal displacement returns to zero and never exceeds half the inserted width. Scale all heights by one factor so each inserted width is proportional to its height jump and the largest is \(w\). Adjacent sheets then join smoothly.

After a period the strip transformation is \((x,y)\mapsto(x+\sum L_i+a,b-y)\) with \(0<a\le W,\ |b|\le W\). Keep \(|y-b/2|\le1/2-2W\). Horizontal sections of this smaller strip still traverse every translated piece and rectangle in order. Straighten each bulge by a horizontal cutoff translation at each height, then isotope the core inside the trimmed strip.

## Limits

CHECKED. A cutoff radius \(\delta>w/2\) with \(\delta+w/2<g_a,\delta+w<g_b\) exists. Displacement has Lipschitz constant at most \(w/(2\delta)<1\). Translations cost at most \(W\) vertically, in addition to \(|b|/2\). The core tilt fits since \(3W/2<1/2-2W\). I did not verify the tabulated rational separations, crossing counts or knot simplifications.

## Tried on

- Yang–Mills (2026-12-26) — No use identified.
- Optimal paper Möbius bands — For a proposed number of half-twists, test positive side lengths and intermediate-layer clearance before smoothing. A zero gap invalidates this certificate.
