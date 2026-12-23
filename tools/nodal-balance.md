---
name: Balanced restrictions from independent node velocities
does: Prove generic generation and cohomology vanishing for a deformation bundle by specializing to a line arrangement.
use_when: The extension class is hard to tune globally but can be varied one component at a time.
kind: algebraic
field: Algebraic geometry
status: proved
checked: Codex checked the node interpolation threshold and simultaneous openness by hand
source: https://hexagonmath.org/2612.05695v1 §3 Lemma 1, pp. 3–4
found: 2026-12-22
---

## Statement

PROVED. Work over an algebraic closure of a finite field of characteristic \(p\). For degree-\(d\) ternary forms \(F,G,\ d\ge4\), on a smooth plane curve \(C=(F=0)\) define
\[
 E=\operatorname{coker}\big[\mathcal O_C(-d)\xrightarrow{(G,d_{\mathbb P^2}F)}\mathcal O_C\oplus\Omega^1_{\mathbb P^2}|_C\big].
\]
Set \(a=\lfloor(d-3)/2\rfloor,\ s_j=ja-(d-2)\). On a nonempty Zariski open set of pairs, \(C\) is smooth and \((\operatorname{Sym}^3E)(-s_3)\) is globally generated with \(H^1=0\). The same conclusion holds for the pullback of \(E\) by a fixed power of absolute Frobenius raising to \(m=p^r\), twisted by \(-s_m\).

## Why it works

Smooth \(\prod l_i=0\) with no triple intersections by adding \(\tau H\), with \(H\) nonzero at the nodes. Use direction \(G=\sum_i M_i\prod_{j\ne i}l_j\) with linear \(M_i\). The double dual of the cokernel over this family repairs the node ideal in the differential summand. On line \(i\), setting \(M_i=0\) lets the other \(M_j\)'s prescribe all node velocities separately. The boundary map is onto since \(H^1(T_{\mathbb P^1})=0\), so a general extension of \(\mathcal O(d-3)\) by \(\mathcal O\) occurs.

CHECKED. Balanced splitting \(a,d-3-a\) occurs by a pair of sections without common zeros. Each line imposes a nonempty open condition on the same irreducible parameter space, so impose all at once. The least twisted degree is \(d-2\), exactly enough to interpolate \(d-1\) node values. The normalization sequence gives vanishing. At a smooth point prescribe a section on its line first, then match node values elsewhere. Semicontinuity and properness transport the conclusions.

## Limits

Openness here is geometric, with no guarantee of a rational point over a given finite field. I did not independently verify the double-dual construction or the explicit height bounds for the differentiated family.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use.
- ARGUED — Poonen–Voloch type scarcity of rational points. For higher-dimensional hyperplane arrangements, test compatibility along positive-dimensional intersections first.
