---
name: Excursion scaling for weakly bent rods
does: Collapse the relative packing loss by scaling a small bending angle by the aspect ratio.
use_when: A small change in arclength disrupts line contacts well before alignment is lost.
kind: comparison
field: Granular mechanics
status: tested-only
checked: CHECKED by Codex only for the geometric expansion and a failure example, without simulation replay.
source: https://arxiv.org/pdf/2612.41056v1 — §II.A, §III.A–B, (5)–(6), Figs. 3–6
found: 2026-12-26
---

## Statement

ARGUED and tested only. For the paper's sequential gravity deposition of aligned tapered rigid rods with freely rotating chains of equal-length segments, use mean arclength $S$, mean base diameter $D$, and mean of the individual arclength-to-chord ratios $\tau$. Compare the wall-corrected solid fraction $f$ with the straight-rod baseline $f_0$ under matching conditions. The empirical rule is
$$x=(S/D)\sqrt{\tau-1},\qquad f/f_0\approx \exp[-k x_c\,(x/x_c)^{b(x)}],$$
where $b(x)=1$ below $x_c$ and $0.550$ above it, $x_c=0.91$, $k=0.304$. The reference simulations vary slenderness from 5 to 50 and tortuosity up to about 1.3. The source reports one absolute residual over 0.04 among 456 tortuous conditions. This is a pooled fit.

## Why it works

CHECKED. In the chord frame $L/S=\langle\cos\theta\rangle$ along one rod, so $S/L-1=\langle\theta^2\rangle/2+O(\|\theta\|_\infty^4)$ at small angle. A coherent excursion is therefore of order $S\sqrt{\tau-1}$. Test the scaling by changing arclength at fixed diameter and then diameter at fixed arclength. Separately count contact points per contact and distinct neighbors to distinguish fragmentation from loss of alignment.

## Limits

The angle energy does not bound the excursion from below. A planar tangent angle $\epsilon\sin(2\pi m s/S)$ gives the same tortuosity for every positive integer $m$ and excursion of order $S\epsilon/m$. Correlation length matters. The source sees systematic residuals larger than statistical errors. A missing threshold at simulated resolution does not exclude one.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no use seen. Local small plaquette angles do not determine the excursion of a parallel transport over many correlated steps.
