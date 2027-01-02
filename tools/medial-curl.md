---
name: Realizing tree exchange by a medial surgery with one curl
does: Implement a change of contracted edge on a fixed marked surface without moving to a higher surgery level.
use_when: Two one-vertex spines have a common two-vertex expansion and a move may reconnect only two edge intervals.
kind: construction
field: Embedded graph topology
status: proved
checked: Codex checked the complement test and the cyclic order splice including a valence-one endpoint.
source: [Disk surgery on four-valent graphs and a sharp three-face threshold](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.13/disk-surgery.pdf) · §2 Lemma 4 and Proposition 5, §§4–5 Lemma 9, Figure 2 and Proposition 10
found: 2026-12-29
---

## Statement

PROVED. Let $B$ be a two-vertex graph cellularly embedded with one disk face on a closed oriented surface of genus $g\ge1$. Its medial graph $M(B)$ has edge midpoints as vertices joined around consecutive incidences at each vertex. For any nonloop edge $e$, one rectangle surgery takes $M(B)$ to $M(B/e)$ with one curl (a transverse crossing enclosing a monogon), up to ambient isotopy. Surgery replaces the two opposite rectangle sides lying on edge interiors by the other two sides. Thus for nonloops $e,f$, suitable curled medials of $B/e,B/f$ connect in two moves via $M(B)$, all at three faces.

## Why it works

CHECKED. Cut the compact source face between the attachments. The operation then adds a band between the two incidences on their backs. Precisely when these are now in distinct disks, it joins disks and is reversible. Counting components minus Euler characteristic of the compact complement shows the first Betti number cannot decrease in forward disk surgeries, even through noncellular graphs.

Use the short white corner between successive black sectors at the midpoint of $e$. Its backs are in the two different vertex disks. In cyclic orders $(h,U),(k,W)$ starting at the ends of $e$, the switch joins the adjacent half-strands into a monogon. Smoothing it for identification splices the last of $W$ to the first of $U$ and the last of $U$ to the first of $W$. With an empty list it closes the other list. This is the order $(U,W)$. The two stars and $e$ thicken to a disk. Matching its boundary ports gives isotopy relative to the exterior. A spanning tree exchange reduces to this picture by contracting the common forest.

## Limits

Smoothing is only a way of reading the result. The curl stays in the surgery graph. The two-face checkerboard case has no different back disks. I did not rederive the global marked spine connectivity input.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. Connecting embedded moves does not control the probability of the intermediate states or congestion through them.
