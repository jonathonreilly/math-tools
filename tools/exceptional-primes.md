---
name: All-characteristic exclusion by short localization certificates
does: Turns a rational obstruction with denominators into a finite list of prime checks while enforcing nondegeneracy with selected factors.
use_when: An incidence problem has finitely many layouts and rational elimination discards precisely the possible exceptional characteristics.
kind: computation-to-proof
field: Incidence geometry
status: proved
checked: Codex checked the specialization implication and the two residual scalar calculations. The layout enumeration and certificate archive were not replayed.
source: https://hexagonmath.org/pdf/2612.03837v1 §§5–8, Theorem 5.4, pp. 7–8
found: 2026-12-22
---

## Statement

PROVED. Suppose a realization over a field $K$ gives a tuple $x$ satisfying $F_i(x)=0$ and $N_j(x)\ne0$ for integer polynomials. An identically zero required $N_j$ excludes every field. Otherwise pick any factors $\phi_l$ dividing required $N_{j(l)}$ over $\mathbb Z$, and put $M=\prod_l\phi_l$. If for an integer $D\ge1$ there is an identity
\[
 \sum A_i F_i+C(1-wM)=1
\]
over $\mathbb Z[1/D][x,w]$, only positive characteristics dividing $D$ can occur. Any one of these primes with such an identity over $\mathbb F_p$ is excluded too. The local identities may use a different choice of factors, still justified by the required nonzeros.

## Why it works

CHECKED. Each selected factor is nonzero at a realization. Evaluate at $w=M^{-1}$ after mapping coefficients into the field. The left side vanishes, impossible. Clear denominators for exact integer verification, factor the clearing integer, then check fresh local identities. Recompute the equations and every factor division from the incidence layout. If a local certificate fails, restore omitted factors before treating the prime as plausible. The paper needed this restoration in characteristic two.

CHECKED the two surviving scalar eliminations. Substituting $3t=-2$ into $9(t^2+t+1)$ gives $4-6+9=7$. Substituting $7t=-2$ into $49(t^2+3t+1)$ gives $4-42+49=11$. These multiplied identities involve no division in the exceptional characteristics.

## Limits

An uncovered prime does not establish existence. One must construct points, verify all nonincidences, and prove the parameter plans cover all layouts. CITED the source’s separate orbit count and Lean enumeration. A rational certificate reduced modulo a denominator prime has no force without a new local verification.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use for an analytic estimate. For a finite polynomial obstruction, test that gauge fixing preserves all nondegeneracy conditions.
- Orchard planting problem (2026-12-22) — ARGUED suitable for excluding candidate incidence types over all fields. Kill a proposed chart if it divides by a coordinate that can vanish in an admissible realization.
