---
name: Short residue directions and long box chords
does: Cover lattice points by lines through a sparse sublattice except near intersections of two facets.
use_when: A deterministic hitting set should supply several collinear points at once.
kind: construction
field: Incidence geometry
status: proved
checked: Codex checked the index argument, primitive division and the two-facet exception.
source: https://hexagonmath.org/2612.07591v1 §§3–4, short direction and box chord lemmas, §7 and open problems
found: 2026-12-28
---

## Statement

PROVED — Let $d\ge2$, $m$ prime, integers $0\le r_i<m$ with $\prod_i(r_i+1)>m^{d-1}$. For every $Q\in\mathbb Z^d$ there is a primitive $v$ with $|v_i|\le r_i$ and a residue $c$ such that $Q+tv\in m\mathbb Z^d$ iff $t\equiv c\pmod m$ for integer $t$. In the closed box $\prod[1,a_i]$ with integer $a_i-1\ge T_i=kmr_i$, $k\ge2$ integral, every lattice point lies on a line with at least $k$ such sublattice points in the box, except possibly points within distance strictly less than $T_i$ of an end in each of two distinct coordinates.

## Why it works

CHECKED — For $Q\not\equiv0$ the inverse image of its residue line has index $m^{d-1}$. Two points of the auxiliary box $\prod\{0,\dots,r_i\}$ give the same coset. Their difference is nonzero modulo $m$ and its gcd is invertible modulo $m$, giving $v\equiv\sigma Q$, $\sigma\ne0$. Take $c=-1/\sigma$. For $Q\equiv0$ take any allowed coordinate unit. A closed parameter interval of length $km$ catches $k$ terms. If both endpoints cut the chord shorter than this, they cannot come from one coordinate since $(a_i-1)/|v_i|\ge km$. Thus two distinct coordinates are near their ends.

For $d=k=2$, $T=2m\lfloor\sqrt m\rfloor\le n-1$, the minimum number $D_n$ of points covering the square by themselves and their secants satisfies $D_n\le\lfloor n/m\rfloor^2+4D_T$. Choose primes of order a sufficiently small constant times $n^{2/3}$ to close the induction.

## Limits

The chord statement needs closed endpoints at equality. Convexity and finitely many lattice points alone do not imply compactness, despite the wording in the general chord corollary. For example take $K=(-2,2)\times(-1/2,1/2)$, $Q=0$, $v=(1,0)$ and $k=m=2$. The chord has length four but contains just one sublattice point. The stated box version avoids this. I did not check all polygon and multiple-cover constants.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen. Hitting a direction at sparse lattice sites does not determine the intervening parallel transport.
- Alon's higher-dimensional grid domination problem — Open as posed in §15. For target exponent $\alpha=d(d-1)/(2d-1)$, a cube recursion on the exceptional set scales as $(n/T)^{d-2-\alpha}$ relative to the target. The exponent is positive already at $d=4$. An anisotropic replacement needs to beat that cost.
