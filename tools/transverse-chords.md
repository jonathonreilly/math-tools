---
name: Transverse chord error as a Fourier coercivity bound
does: Turn an excess of maximal odd-star perimeter into a quantitative distance of a convex body from a disk.
use_when: A reference chord calibrates the linear part and small changes perpendicular to it survive phase averaging.
kind: bound
field: Convex geometry
status: proved
checked: CHECKED the chord identity and the minimizing Fourier residue classes by hand. The perturbative upper estimate was not independently verified.
source: https://hexagonmath.org/2612.09678v1 §§1–3, global bound and Fourier lemma
found: 2026-12-29
---

## Statement

PROVED. For compact convex $K\subset\mathbb R^2$ with interior, diameter $D$, let $h$ be its support function on the circle, $\rho$ its normalized average, and $u$ what remains after removing modes $0,\pm1$. For odd $q=2m+1\ge3$ let $L_q$ be the supremum of $\sum_j|x_{j+m}-x_j|$ over $q$ distinct boundary points in cyclic order. Put $a=m\pi/q$, $s=\sin a,c=\cos a$. Then
$$D(L_q-2qs\rho)\ge A_q\langle |u'|^2\rangle,\qquad A_q=\frac{q^3\sin^2(\pi/q)}{2(q+1)^2},$$
with normalized angular average. Equality of the perimeter to the disk value forces a disk. The best constant lies between $A_q$ and $A_q/s^3$.

## Why it works

Take support contacts at equally spaced normals with a common phase. At regular angles $x=hN+h'N'$ for unit normal $N$. Contacts are weakly ordered and repeated ones are allowed by approximation. The projection of each chord onto its reference direction sums to $2s\sum h$. Its perpendicular component is
$$Th=c(h(\phi+a)-h(\phi-a))-s(h'(\phi+a)+h'(\phi-a)).$$
CHECKED. Squaring that component costs at most $2D$ times length minus projected length, by difference of squares. Averaging yields $q\langle|Th|^2\rangle/2$ on the right after multiplication by $D$. The multiplier divided by $|n|$ in absolute value is $2|c\sin(na)/n-s\cos(na)|$. For positive $n\ge2$ congruent to $\pm1\bmod q$ it is $2sc(1\mp1/n)$. Otherwise $|\cos(na)|\ge2c$ and $|\tan(na)|\le s/c$. The minimum occurs at $q+1$. Parseval gives the bound. The paper perturbs the support function by that harmonic for the upper estimate.

## Limits

The coefficient decays like $1/q$. The proof needs the odd grid and removes translation modes.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. A comparable chord test for a long holonomy loop would lose a factor of its lattice length and also applies to circle-valued data. It fails both filters as a direct mechanism.
