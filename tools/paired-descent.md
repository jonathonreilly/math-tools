---
name: Two elliptic points per subfield with a shared denominator
does: Test descent of one hidden code to an intersection of subfields and arrange simultaneous integral lifts.
use_when: Several rank-stable curves must recognize the same tuple without iterating a witness construction.
kind: algebraic
field: Diophantine geometry
status: proved
checked: CHECKED the conjugate unit argument, formal order and disjoint pole construction by hand. Full elimination and effective curve search not replayed.
source: https://hexagonmath.org/2612.08128v1 §2, Two points for each subfield | https://hexagonmath.org/2612.08121v1 §2, A base in the intermediate field and Eliminating the field constants
found: 2026-12-26
---

## Statement

PROVED (descent step). Let \(F\) be a number field, \(K_i\subset F\), \(A=\mathcal O_F[S^{-1}]\) for finite rational \(S\). Use nonsingular integral short models \(y^2=x^3+\alpha_i x+\beta_i\) over \(K_i\) of unchanged positive rank over \(F\). Choose two distinct rational primes \(q_1,q_2>3\) outside \(S\) of good reduction everywhere above them. Write \(f_i(t)=t+\alpha_i t^3+\beta_i t^4\). Take \(k,W,A_0,B_i,X_i\in A\), \(k\equiv1\bmod q_1q_2,\ 0\ne W\in q_1q_2 A,\ B_i\ne0\) and \(\mu_S(W)>\log2+2h(k^2)\) with normalized outside-\(S\) zero mass and absolute log height. Set
\[
 a=1+WA_0,\quad t_i=WB_i/a,\quad j_i=1+WB_i,\quad v_i=t_i(k^2+t_i X_i/j_i).
\]
If \(f_i(t_i),f_i(v_i)\) are squares in \(F\) for every \(i\), then \(k^2\in\bigcap K_i\). Use [the polynomial code](height-code.md) for tuple descent.

## Why it works

Each reciprocal abscissa gives a point reducing to the identity at both primes. Equal rank makes its conjugate difference torsion, killed by simultaneous membership in reduction kernels of different residue characteristics. Thus \(t_i,v_i\in K_i\). CHECKED. Where \(W\) vanishes outside \(S\), \(t_i\) has at least that order. At conjugate places \(j_i=1+t_i a\) is a unit even if \(W\) has moved. Therefore \(k^2\) and its conjugate agree to at least the original precision. A nonzero difference would have height at least \(\mu_S(W)\).

For nonzero ordinary integer \(k,W\) as above, take reciprocal abscissas of \(P_i,[k]P_i\) over \(K_i\). At positive places of \(t_i\), the short model gives \(t=z^2+O(z^6)\), \([k]z=kz+O(z^5)\), hence \(D_i=(v_i/t_i-k^2)/t_i=O(t_i)\). Choose successive nontorsion multiples very close to zero in the formal group over the primes of \(W\) and all earlier poles of \(t_h,D_h\). The new pole sets are disjoint. CRT can now take one integral \(a\) close to 1 at \(W\) and close to \(-1/t_i\) at each exceptional place for curve \(i\). This clears \(t_i a\) and \(j_iD_i\) simultaneously.

## Limits

The full theorem transfers an integer-coefficient single-polynomial representation over \(\mathcal O_{\cap K_i}[S^{-1}]\) with \(n\ge1\) witnesses to \(n+2r+1\) for \(r\) curves. It requires ordinary integer lifts, positive degree in the last witness with nowhere-zero input-only leading coefficient, and allows one polynomial inequation. It covers unital subrings of \(A\) with fraction field \(F\). That count also needs the cited height construction, hidden-root determinant and extra congruences in the source. 08121 instead obtains a descending radix from a third point. In either version use a primitive generator of the whole field so a recovered conjugate can be undone by an automorphism.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Neither the rank condition nor the two residue characteristics has an identified analogue.
