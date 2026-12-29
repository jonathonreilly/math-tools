---
name: Common fibers of quadratic maps by central character descent
does: Force a large simultaneous fiber whose shared value annihilates its arguments without dividing by two or three.
use_when: Two errors have equal polarization, a symmetric difference and a cyclic commutator identity.
kind: algebraic
field: Finite group theory
status: proved
checked: CHECKED by Codex by tracking the two indices and the terminal character cost
source: https://hexagonmath.org/2612.09558v1 pp. 3–5, (8), (10)–(15), Lemma 3
found: 2026-12-28
---

## Statement

**PROVED.** Let \(L,Z\) be finite abelian groups and \(V_i\le\operatorname{Hom}(L,Z)\). Maps \(\alpha,\beta:L\to V_1,V_2\), respectively, vanish at zero and have the same biadditive polarization \(U(f,g)=\alpha(f+g)-\alpha(f)-\alpha(g)\). Assume \(u(f,g,h)=U(f,g)(h)\) sums to zero over cyclic permutations and \(\Delta=\alpha-\beta\) satisfies \(\Delta(f)(g)=\Delta(g)(f)\). Some \(v\in V_1\cap V_2\) has at least \(|L|/(|V_1||V_2|)\) inputs with \(\alpha(f)=\beta(f)=v,\ v(f)=0\).

## Why it works

**CHECKED.** Put \(I=V_1\cap V_2,\ M=\Delta(L),\ K=I\cap M\). Start at \(F=\ker\Delta,\ J=I\). Symmetry makes \(K\) vanish on \(F\). While \(J(F)\ne0\), choose a character of \(Z\) detecting an evaluation. Take left and right kernels \(J',F'\) of the resulting pairing on \(J\times F\). For \(r=[J:J']>1\), character duality gives \([F:F']\le r\) and \(K\subseteq J'\). For \(f,g\in F',h\in F\) cyclic cancellation makes \(U(f,g)\in J'\), since the other two evaluations vanish under the character. Thus \(\alpha\bmod J'\) on \(F'\) is additive. Take its kernel at cost at most another \(r\). Repeat inside \(J'\), retaining the original domain of each functional. At termination pigeonhole by value. Total index times number of values is at most \(|M||I|^2/|J|\le |I||M+I|\le |V_1||V_2|\).

## Limits

The source obtains the cyclic relation from class-three Jacobi and then counts factorizations in a single coset. Higher commutators can invalidate it. I did not replay the full formal group proof.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. The lower central series of SU(2) does not terminate. A center quotient alone loses the needed commutator structure.
