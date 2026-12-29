---
name: Force almost all integral cubic orbits into a single pencil
does: Reduces degree-three integral points of a plane quartic to one rational projection up to finite exceptions.
use_when: The canonical system is cut by lines and exactly one puncture at infinity is rational.
kind: rigidity
field: Diophantine geometry
status: proved
checked: CHECKED by Codex — degree calculation and reduction away from three pencil directions by hand
source: https://hexagonmath.org/2612.09708v1 §§3–4, Abel map lemma and plane quartic projection, §8 application
found: 2026-12-28
---

## Statement

PROVED using CITED finiteness theorems. Let $C$ be a smooth geometrically integral plane quartic over a number field $F$. Assume the line at infinity cuts four distinct geometric points, only $P$ rational over $F$. Fix finitely many allowed places including the infinite ones. Except for finitely many affine points of exact degree three over $F$ integral outside these places, the three conjugates are the residual intersection of $C$ with an $F$-line through $P$.

## Why it works

CITED. Levin's degree-at-most-genus integrality theorem as used in §3 excludes all but finitely many orbit divisors $D$ with $h^0(D)=1$. CHECKED. In genus three Riemann–Roch now gives $h^0(K-D)\ge1$. The residual degree-one divisor is an $F$-point $Q$, and $D+Q$ is a line section by adjunction. CITED Faltings gives finitely many $Q$. If $Q$ is affine, pass to a fixed splitting field of the punctures. The four lines from $Q$ to infinity points are distinct. Away from finitely many primes the pencil parameter cannot reduce to any of these directions, since the specialized four intersections are affine, counting multiplicity. Send three forbidden directions to $0,1,\infty$. Both the parameter and its complement are units outside a fixed finite set. CITED unit-equation finiteness eliminates all but finitely many such lines.

## Limits

The exceptional list need not be effectively bounded by this proof. The source instead enumerates candidate fields and tests all active equations by separate effective finite lists. Each exceptional cubic point can spoil only its generating field, so infinitely many distinct candidates suffice. The full marker construction and external finiteness results were not verified.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — No apparent use.
- Effective Mordell problem (2026-12-28). ARGUED, open. This bypasses ineffective exceptions for a search, without furnishing their heights.
