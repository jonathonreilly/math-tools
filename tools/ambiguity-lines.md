---
name: Parallel lines of centers for ambiguous observations
does: Bound the mass of nearly diametric error pairs by minimax decoding risk with a dimension-dependent power saving.
use_when: Many pairs can share a unit ball but using a separate estimate at every center is too expensive.
kind: concentration
field: Minimax estimation
status: proved
checked: CHECKED by Codex by recomputing the nested sections, the transverse correction and the scale balance
source: https://hexagonmath.org/2612.09476v2 Lemmas 4, 25–27 pp. 3, 13–14
found: 2026-12-29
---

## Statement

PROVED. Observe \(x+Z\) with \(\|x\|\le1\) in \(\mathbb R^d,\ d\ge1\). Let P be the law of Z, centered, supported in the radius L ball with \(1<L<2\). A Borel rule taking values in the unit ball has worst expected squared error at most \(R>0\). For unit e set \(a=(L-2)e,\ b=Le\). Take closed balls A,B of radius \(0<\epsilon\le1/32\) about a,b. Assume \(\int_A\|x-a\|^2dP,\int_B\|y-b\|^2dP\le R\). With \(\mu=P|_A\otimes P|_B\) unnormalized and \(p=(d-1)/(d+1)\),
\[
 \mu\{\|y-x\|\le2-s\}\le(2+16\cdot100^d)R s^{-p}\quad(0<s\le1),
 \quad
 \int(4-\|y-x\|^2)_+\,d\mu\le
 \frac{4(2+16\cdot100^d)}{1-p}R(2\epsilon)^{1-p}.
\]

## Why it works

For S in a unit ball about c, swapping errors z,w and signals \(w-c,z-c\) gives the same observation. Integrating yields \(\int_{S^2}\|z-w\|^2dP^2\le4P(S)R\). For centers on any line parallel to e where both balls contribute, the A section decreases and B section increases along the line, since their e-coordinates are separated by at least one. One section has mass at most \(8R\) at each center by the swap bound. The two nested unions of small sections therefore cover all such pairs at cost \(16R\), even for atoms.

Put \(D=s^p\). Outside the two radius \(\sqrt D\) neighborhoods pay \(2R/D\). For the remaining midpoints M take a transverse \(\sqrt s/8\)-net about the reference midpoint, costing at most \(100^d/D\) lines since \((D/s)^{(d-1)/2}=1/D\). For transverse correction u, put \(h=u-e\langle u,y-x\rangle/\langle e,y-x\rangle\). Then \(h\perp y-x,\ \|h\|\le3\|u\|\), so M+h covers both points. Sum and integrate the tail for \((4-\|y-x\|^2)_+/4\le2\epsilon\).

## Limits

Dimension enters exponentially. Separation along a fixed axis gives nesting. A generic pair of clouds need not have it. I did not audit every optimizer or the final sharp asymptotic.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen for full lattice fields. With one coordinate per link the covering constant already explodes. A fixed-dimensional group-valued reduction would need a replacement for additive interchange.
