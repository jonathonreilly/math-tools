---
name: Momentum cell obstruction to bounded tensor rearrangement
does: Force a growing Hilbert–Schmidt pairing after regrouping a nontrivial translation-invariant contraction.
use_when: A bounded two-particle operator is being recoupled into continuous maps on two different pairs of legs.
kind: bound
field: Scattering theory
status: proved
checked: CHECKED by hand, cell counting and positivity in Eqs. 156–161
source: https://arxiv.org/pdf/2612.35730v2 v2 Theorem 8, PDF pp. 20–21
found: 2026-12-26
---

## Statement

PROVED ([Theorem 8](https://arxiv.org/pdf/2612.35730v2#page=20)). On a pair of positive-energy massless scalars in \(3+1\) dimensions, let \(S\ne I\) be contractive and commute with simultaneous spacetime translations. Extend by identity on antisymmetric states for identical bosons. Write \(T=I-S\). For positive finite-rank operators \(X=\sum_i|u_i\rangle\langle u_i|\), \(Y=\sum_j|v_j\rangle\langle v_j|\), put
\(B_T(X,Y)=\sum_{ij}\langle u_i\otimes v_j,T(u_i\otimes v_j)\rangle\).
There are two fixed separated angular patches with compact momentum ranges away from zero and a \(c>0\) such that for every large \(n\), smooth \(X,Y\) on the respective patches of ranks at most \(n\) attain
\[
 |B_T(X,Y)|\ge c n^{1/3}\|X\|_{HS}\|Y\|_{HS}
\]
with both norms nonzero.

## Why it works

CHECKED. \(2B=T+T^*\ge T^*T\). Choose a separated product \(g\) with \(\langle g,Bg\rangle>0\) by density. Its total four-momentum has bounded density since the two velocities differ on compact supports (the sum map has rank four). Write \(g=h^3\sum w_{ij}\) with \(w_{ij}\) products of bounded-norm packets in cells of width \(h\), bounded overlap and \(O(h^{-3})\) cells per leg. Each total support has volume \(O(h^4)\). Insert its spectral projection on \(g\) and apply positive-form Cauchy–Schwarz to get
\(|\langle w_{ij},Bg\rangle|^2\lesssim h^4\langle w_{ij},Bw_{ij}\rangle\).
Summing costs \(h^6 O(h^{-6})\) in the squared pairing. Thus the sum of diagonals is at least order \(h^{-4}\), while bounded overlap makes the two frame sums have Hilbert–Schmidt norm product \(O(h^{-3})\). Choose \(h=Cn^{-1/3}\).

## Limits

Hard separated patches and translation spectral dimension are essential. This is a bound on a regrouping, not on the original operator norm. I did not check sharpness for every kernel class.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED diagnostic for a proposed replica cut. Check first whether a positive crossed contraction conserves four continuous components on two three-dimensional packets. A spatial lattice slice only has three momentum constraints, erasing this power gain. No Wilson obstruction established.
