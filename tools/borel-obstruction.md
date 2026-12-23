---
name: A common Borel pole invisible to several differences
does: Produce a formal series outside an analytic subring all of whose prescribed twisted differences belong to it.
use_when: A class must vanish to arbitrary finite order while remaining nonzero in a quotient.
kind: counterexample
field: Noncommutative algebra
status: proved
checked: Codex checked the Borel transform, common cancellation, and filtration argument. Idealizer noetherianity and the presentation were not independently verified.
source: https://arxiv.org/pdf/2612.17947 §§3 and 7, equations (3)–(4), Proposition 7.1 and (15)
found: 2026-12-22
---

## Statement

**PROVED** For $f=\sum_{n\ge0}a_nt^{n+1}$ over $\mathbb C$ put $\mathcal B f=\sum a_nz^n/n!$. Let $B$ consist of constants plus inverse transforms of functions holomorphic on the open unit disc. For $\sigma_a f=f(t/(1-at))$ put $\Delta_a=\sigma_a-e^{a/4}I$. The series $G$ defined by $\mathcal B G=z/(z-1/4)$ belongs to $t^2\mathbb C[[t]]\setminus B$, yet $\Delta_a G\in tB$ for every $a\in\mathbb C$. Each $\Delta_a$ preserves every $t$-adic filtration level and is injective if $e^{a/4}\ne1$.

For any linear map $\eta$ on such admissible series killing $t^2B$ but not $G$, if order at least $dn+1$ implies image in $I^nM$ for all $n\ge1$ and some fixed positive integer $d$, then $\eta(G)$ is nonzero in every $I^nM$.

## Why it works

**CHECKED** Expanding the substitution on $t^{n+1}$ gives multiplication by $e^{az}$ on the transform side. The twisted multiplier removes the only pole. Division by $t$ corresponds here to differentiating the transform, so the difference lies in $tB$. The leading coefficient is multiplied by $1-e^{a/4}$. Subtract the Taylor polynomial through degree $dn$ from $G$ without changing its class.

**PROVED** Fang and Bell use three commuting differences at $a=\sqrt1,\sqrt2,\sqrt3$. Their alternating row times a relation matrix lands in a right ideal by commutation. The next relation identifies zero classes exactly with $t^2B$. They place the tensor of the right and left ideals in the upper corner of a triangular ring, so the persistent class survives all radical powers.

## Limits

Completeness could put the missing series back in the ring. The filtration inclusion and finite generation on both sides are essential and do not follow from pole cancellation. A pole at a point at or beyond the unit circle fails the nonmembership test.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use. It is a warning for formal recurrences that compare only finite jets, without analytic control.
- Jacobson radical separation (2026-12-22) — PROVED for this two-sided noetherian counterexample. For a more restricted class of algebras first test whether the quotient is already separated by completeness.
