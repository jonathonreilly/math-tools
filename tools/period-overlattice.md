---
name: Exclude real moduli without saturating a period lattice
does: Rule out real elliptic j simultaneously for every overlattice of a specified index.
use_when: Integral cycles give a certified period ratio and intersection number but may miss primitive periods.
kind: rigidity
field: Calabi–Yau geometry
status: proved
checked: CHECKED the lattice obstruction and bounds on integer candidates by hand. No interval integration replay.
source: https://hexagonmath.org/2612.08270v1 §1 index-four test and §6 integral cycles
found: 2026-12-26
---

## Statement

PROVED for $h=4$, CHECKED for any positive integer $h$. Let $L=\mathbb Z+\mathbb Z z$, $\Im z>0$. If an overlattice $\Lambda$ of index $[\Lambda:L]=h$ has real $j$, then either $2h\Re z\in\mathbb Z$ or there exist integers
$$1\le b\le h/\Im z,\quad |c|\le h+b|\Re z|,\quad
|c+bz|=h,\quad(c+bz)\bar z\in L.$$
Thus an enclosure excluding all these alternatives certifies nonreality without identifying $\Lambda$.

## Why it works

CITED complex elliptic curve classification gives $\Lambda=u\bar\Lambda$, and equal covolumes give $|u|=1$. Since $h\Lambda\subset L$, both $hu$ and $hu\bar z$ belong to $L$. Expand $hu=c+bz$, reversing sign if needed. When $b=0$, $u=\pm1$ and the imaginary coordinate of $h\bar z$ forces coefficient $-h$ on $z$. Otherwise use the displayed bounds. In a unimodular alternating lattice of rank two the absolute pairing of two independent classes is their index by the determinant formula.

## Limits

Necessary conditions only. In the paper $|z-(401+5951i)/10000|<2\cdot10^{-5}$ gives $b\le6$, $|c|\le4$. CHECKED the error in each candidate squared length is below $0.002$ by $2|c+bz_0|b\varepsilon+b^2\varepsilon^2$ with $|c+bz_0|<8$. Direct integer enumeration of all 54 pairs in work/checks.py gives minimum distance $1747601/50000000$ from 16 at the centre. Also $8\Re z$ lies strictly between 0 and 1. I did not check the interval periods or resolution. A non-unimodular or higher-rank pairing requires separate index information.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use for a torus pressure or a spectral gap. The ambiguity here is finite index in a rank-two period lattice.
