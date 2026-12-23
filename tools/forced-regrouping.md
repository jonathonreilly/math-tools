---
name: Corner saturation for forced regrouping
does: Certify that every tiling by dissection pieces uniquely reconstructs its parent tiles even with partial edge contacts.
use_when: A special corner counts the children forced by a core and a distinguished edge identifies their owner.
kind: rigidity
field: Discrete geometry
status: proved
checked: Codex checked the forced contacts and local saturation count against Figure 2
source: https://arxiv.org/abs/2612.35182 Figure 2, Lemmas 2–5 and Propositions 6–7, pp. 3–7
found: 2026-12-22
---

## Statement

PROVED. Write \(\ell=\sqrt{55-24\sqrt3}\) and take the angle \(\theta\in(90^\circ,120^\circ)\) with cosine \((4-3\sqrt3)/\ell\). In degrees the convex pentagon in cyclic order \(v,w,x,y,z\) has outgoing sides \(4,2,\ell,3,3\) and angles \(90,120,\theta,210-\theta,120\). The heptagon in order \(7,8,P,12,Q,R,S\) has outgoing sides \(4,\ell,2,\ell,\ell,\ell,6\) and angles \(120,60+\theta,180-\theta,60+\theta,360-2\theta,2\theta-60,180-\theta\).

In every plane tiling by congruent copies (reflections allowed), each heptagon owns exactly four pentagons along the directed edges \(Q\,12,QR,SR,P8\), with \(x\) first and \(y\) second. These clusters partition the tiles uniquely, so every translation symmetry descends to the parent tiling.

## Why it works

The paper excludes rational degree measures for the angle because the primitive irreducible polynomial of \(2\cos(2\theta)\) is not monic. Hence a straight or full angle has zero total coefficient of \(\theta\). Straight contacts allow only \(vv,xP,xS\). CHECKED. At \(Q\) one needs two \(x\)'s, at \(R\) two \(y\)'s. At an \(x\) or \(y\) against length \(\ell\), using the shorter side ends with \(w\) or \(z\) on a straight contact, impossible. This fixes three children. At \(12\) the remaining \(v\) extends past \(P\) since both incident lengths exceed 2. The straight contact at \(P\) forces the fourth.

No child has two owners across the same \(xy\). At any vertex containing \(x\) the angle list forces \(\#x=\#P+\#S+2\#Q\). The already forced children exhaust this count. This last step excludes stray pieces without a density argument.

## Limits

The numbers matter for both straight contacts and overhang. The parent tile's aperiodicity is CITED. I did not reprove it or certify the full dissection from coordinates.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. Local occupancy equalities in this construction have no probabilistic error tolerance.
- ARGUED — the single convex aperiodic prototile question. A dissection would have to encode core and child roles using identical shapes. Test uniqueness of the distinguished owner edge first.
