---
name: Infinite order from separated finite detectors
does: Build continuum many independent square-zero series modulo finitely detected expressions.
use_when: Different finite probes have growing orders and can each read only one shrinking summand.
kind: construction
field: Motivic integration
status: proved
checked: Codex checked coefficient extraction and finite-intersection separation
source: https://hexagonmath.org/2612.05881v1 §15, square-zero ideal beyond the Laurent span of stacks
found: 2026-12-22
---

## Statement

PROVED (abstracted). Let $R$ be a complete Hausdorff commutative topological ring over $S=\mathbb Z((t^{-1}))$ with continuous multiplication. Let $v_j\in R$ have every subseries convergent and $v_iv_j=0$ for all $i,j$. Let $\Delta_j:R\to A_j((t^{-1}))$ be continuous $S$-linear maps for abelian groups $A_j$ with the formal series topology. Suppose $\Delta_j(v_i)=0$ for $i\ne j$ and the highest coefficient of $\Delta_j(v_j)$ has additive order tending to infinity. If each element of an $S$-submodule $M$ has only finitely many nonzero readings, there are continuum many subseries sums independent over $S$ modulo $M$, generating a square-zero ideal in $R$.

## Why it works

CHECKED. Encode distinct infinite binary strings by the sets of positive integer codes of their nonempty prefixes. Pairwise intersections are finite. In any proposed finite relation choose a nonzero scalar multiplier with leading coefficient $a$. Infinitely many indices on its branch lie on no other chosen branch. At each sufficiently large one the leading detector coefficient times $a$ survives, since its order exceeds $|a|$. This excludes membership in $M$. Multiply finite partial sums first and pass to limits. The detectors need no multiplicativity.

## Limits

The paper uses dimension-decaying Lefschetz shifts and integral ideal classes. Rational tests can lose all signals. I did not check realization of the full sequence by CM varieties.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No evident use in a real-valued pressure estimate. Positive probability weights have no analogous growing torsion orders.
