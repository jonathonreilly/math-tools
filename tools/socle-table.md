---
name: Division-free lift of a short Gorenstein algebra
does: Lift a split local Gorenstein algebra through socle degree three over any discrete valuation ring with the given residue field.
use_when: Symmetrizing an inverse system would require division by two or three.
kind: construction
field: Commutative algebra
status: proved
checked: Codex checked associativity, the socle test and survival of unit minors
source: https://hexagonmath.org/2612.05874v1 §10, A table valid in residue characteristics two and three, lemma and corollary
found: 2026-12-22
---

## Statement

PROVED. Let $B$ be a finite-dimensional commutative local Gorenstein algebra over a field $L$ inducing its residue field, with maximal ideal $\mathfrak m$, $\mathfrak m^4=0$. For any DVR $S$ with residue field $L$ there is a finite free $S$-algebra reducing to $B$ with local Gorenstein generic fibre of the same Hilbert function and residue field $\mathrm{Frac}(S)$.

In degree three use $B=L1\oplus V\oplus U\oplus Lz$, $V=X\oplus W$, $U=X^\vee$, $X\ne0$. Choose a symmetric trilinear $T$ on $X$ inducing a surjection $\mathrm{Sym}^2 X\to U$, and a symmetric bilinear $b$ on $V$ nondegenerate on $W$. The table is
\[
 vv'=T(v_X,v'_X,-)+b(v,v')z,\quad vu=u(v_X)z,\quad U^2=z\mathfrak m=0 .
\]

## Why it works

PROVED. Choose $Lz=\mathfrak m^3$, $U$ complementary inside $\mathfrak m^2$, and $V$ complementary to the square. Multiplication $V\times U\to Lz$ has zero right kernel by the socle test. Take $W$ its left kernel. Symmetry of triple products forces the $U$ part to factor through $X=V/W$ after splitting. A radical vector for $b|_W$ could be corrected by an element of $U$ to annihilate $\mathfrak m$, impossible unless zero.

CHECKED. Lift one coefficient per permutation orbit, retaining $b$ even on cross terms. Triple products are $Tz$ or zero, hence associativity holds integrally. Surviving unit minors force the square and cube dimensions. Testing a socle candidate against $z,U,W,X$ successively kills every component except $z$. In degree two lift the nonsingular symmetric product matrix on $\mathfrak m/\mathfrak m^2$ into the socle. Degrees one and zero give dual numbers and the base ring.

## Limits

No coefficient-field descent is included. The quartic case has new associativity constraints. I did not replay the separate auxiliary cubic certificate for quartic universality.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No use apparent for Wilson pressure or the continuum gap.
