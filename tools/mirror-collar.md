---
name: Mirror rotations across a kinetic cut
does: Assigns a singular cut bond to one cell with a form error controlled by physical collar width.
use_when: A sharp mesh cut has a divergent gradient penalty and the reference form controls a mass term.
kind: multiscale
field: Fermion lattice Hamiltonians
status: proved
checked: Codex checked the central rotation, both error terms and the massless obstruction.
source: https://arxiv.org/pdf/2612.39955#page=10, Definition 2.4, Lemma 2.5 and Appendix A
found: 2026-12-25
---

## Statement

PROVED (Del Vecchio–Fröhlich–Pizzo, single collar). Pair scalar complex values $v_p=(v_{r-p},v_{r+1+p})^\top$ about a bond of a mesh $\epsilon>0$, $0\le p\le m$, $m\ge1$. Let $u_p=R_pv_p$ be the real plane rotation by $\pi(1-p/m)/4$. Then $|(u_0)_2-(u_0)_1|^2/(2\epsilon^2)=|(v_0)_2|^2/\epsilon^2$. For $d=m\epsilon$, $K(v)=\sum_{p<m}\|v_{p+1}-v_p\|^2/(2\epsilon^2)$, $M(v)=\sum_{p<m}\|v_p\|^2$,
\[
 |K(u)-K(v)|\le(\pi/(4\sqrt2\,d)+\pi^2/(32d^2))(K(v)+M(v)).
\]
Use disjoint collars for simultaneous cuts.

## Why it works

CHECKED. Apply $R_{p+1}^*$ inside each norm. The new difference is the old one plus a term bounded by $\pi\|v_p\|/(4m)$. Cauchy–Schwarz on the mixed term gives $\sqrt2\pi\sqrt{KM}/(4d)$. The sum of the squares gives $\pi^2M/(32d^2)$.

## Limits

CHECKED. Fix physical width when removing the mesh. A constant nonzero pair with vanishing second entry has zero reference gradient and central term, yet the rotation varies. A pure gradient comparison fails.

## Tried on

- Yang–Mills (2026-12-25) — ARGUED, failed directly. There is no free mass term and linear combinations leave the group. Try a norm-preserving change of variables for the boundary overlap alone. An exterior marginal changing by a fixed amount rejects a narrow collar.
