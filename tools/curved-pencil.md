---
name: Exposing a curved boundary with the commutator of a matrix pencil
does: Certify a nonpolyhedral feasible set by isolating a quadratic spectral block and proving slack on its complement.
use_when: A pencil has noncommuting coefficients but other positivity constraints might hide its curvature.
kind: algebraic
field: Quantum information and convex geometry
status: proved
checked: CHECKED by Codex by hand and by rebuilding the six-site matrices with permutation-module characters and exact integer arithmetic in work/check_pencil.py.
source: https://doi.org/10.5281/zenodo.25645065 Main 99-page note §14, Theorem 14 and §14.1, pp. 65–67.
found: 2026-12-28
---

## Statement

**PROVED** with the following certificate. For finite Hermitian matrices put \(C=[M,N]\) and \(P=C^*C/20\). Require \(P^2=P\ne0\), \(P\) commuting with \(M,N\), and
\[
 PM^2=P,\quad PN^2=6P,\quad P(MN+NM)=2P,\quad
 \operatorname{Tr}(PM)=\operatorname{Tr}(PN)=0.
\]
Assume \(M+P\succeq0,\ \|N+I\|_{\rm op}\le40\). The distinguished constraint is \(M+s(N+I)+tI\succeq0\). Allow any finite list of other constraints \(A_i+sB_i+tI\succeq0\) with Hermitian \(A_i\succeq0,\ \|B_i\|_{\rm op}\le40\). In \(|s|\le1/100,\ 1/2\le t\le3/2\), simultaneous feasibility is equivalent to
\[
 t\ge\sqrt{1+2s+6s^2}-s.
\]
Consequently the feasible set is not polyhedral.

## Why it works

**CHECKED.** The commutator identifies a reducing subspace on which the square of \(M+sN\) is scalar. Both square roots occur by trace zero. On its complement \(M\) is positive semidefinite and all remaining tests have slack at least \(1/2-40/100=1/10\). The boundary crosses \((0,1)\) with second derivative \(5(1+2s+6s^2)^{-3/2}\), precluding finitely many linear inequalities.

**CHECKED application.** On \((\mathbb C^3)^{\otimes6}\) use the trace-one central blocks
\(\Omega_\lambda=\sum_{\pi\in S_6}\chi_\lambda(\pi)U_\pi/(720\dim V_\lambda)\)
with tensor permutations \(U_\pi\), symmetric-group characters \(\chi_\lambda\) and corresponding \(U(3)\) modules \(V_\lambda\). In order \(6,51,42,411,33,321,222\), take \(A=20\sum v_\lambda\Omega_\lambda\) with \(v=(2,15,27,20,10,64,7)\), \(B=400\Omega_{411}\). Subscript \(i\) denotes matrix transpose on the first \(i\) factors. Use \(M=A_3,\ N=B_3-I\), other cuts \(i=0,1,2\). Symmetry and full transpose cover all cuts. Normalization by positive trace preserves the tests. Polyhedrality on normalized states would homogenize to linear inequalities in this plane.

The independent reconstruction used invariant subsets, the exterior square of the standard representation, sign twists and the regular character. Grouping by differences of symbol counts across a cut reduces exact elimination to blocks of size at most 93. [Log](../work/pencil.log) and [script](../work/check_pencil.py) confirm rank \(P=64\), all displayed identities, \(\|B\|_F=40\), and positive semidefinite ranks \(681,621,656\) for \(A_1,A_2,M+P\). Partial transpose preserves Frobenius norm. This is an exact calculation in Python, without a Lean certificate.

## Limits

Noncommutation alone is insufficient. The projection equations, both spectral signs and the slack on every competing constraint matter. The calculation covers this example, leaving the paper's separate minimality argument unchecked.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, no direct gap use. If a finite positivity relaxation is replaced by facets, a curved plane section could falsify that replacement. Check whether the candidate commutator square is proportional to a reducing projection. Failure defeats this certificate only.
