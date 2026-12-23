---
name: Counting rational chord directions by a finite rotation group
does: Rule out seven parallel matching directions on a finite rational conic configuration.
use_when: Every point needs a second intersection in each prescribed direction.
kind: rigidity
field: Discrete tomography
status: proved
checked: CHECKED here by hand, affine involution and trace obstruction
source: https://arxiv.org/pdf/2612.31774v1 §4 pp. 6–7, Lemma 6
found: 2026-12-22
---

## Statement

PROVED (core of Lemma 6). Let $S\subset\mathbb Q^2$ be finite and affinely span the plane, contained in $Q(z)=q(z)+b(z)+c=0$ with $q$ a rational quadratic form, $b$ linear over $\mathbb Q$ and $c$ rational. Count projectively distinct rational directions $w$ with $q(w)\ne0$ such that every point $z$ of $S$ has another point of $S$ in $z+\mathbb Qw$. There are at most six.

## Why it works

For $\beta$ the symmetric polar form of $q$, the second root map is
\[
 R_w(z)=z-\frac{2\beta(z,w)+b(w)}{q(w)}w.
\]
It permutes $S$. CHECKED its linear part $M_w$ fixes the kernel of $\beta(\cdot,w)$ and negates $w$, hence distinguishes directions. For fixed $w_0$ the distinct products $M_wM_{w_0}$ preserve $S-S$ and have determinant one. The rational determinant-one stabilizer of this spanning finite set is finite by its faithful permutation action. Average an inner product to put it inside $SO(2)$. It is cyclic. A generator's rational trace is an algebraic integer of magnitude at most two. Traces $-2,-1,0,1,2$ give orders $2,3,4,6,1$.

## Limits

An isotropic direction through two points instead forces a full line component. The paper excludes that case earlier. Over the reals a regular fourteen-gon admits seven matched directions by pairing alternate colors. I did not verify the earlier reducible cubic classification.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. Wilson configurations have neither finite rational support nor this planar group restriction.
- Switching components for more directions (2026-12-22) — PROVED exclusion on a conic. ARGUED on higher curves first test whether the residual intersections even give a unique partner map.
