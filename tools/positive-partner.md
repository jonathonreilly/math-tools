---
name: Relative control of an isolated charge by a fixed opposite partner
does: Extracts a single rare weight up to a common sign and a small relative error from a positive pair and an additive remainder.
use_when: Neutrality forbids testing one charge and estimating its signed expansion absolutely loses more than its weight.
kind: comparison
field: Constructive quantum field theory
status: proved
checked: Codex checked the abstract argument below and the use of the sign on pp. 74–77. Construction of a good partner and Lean unchecked.
source: https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov, Goldstein and Guevara, Lemma 9.5 (9.7)–(9.8), Prop. 9.6 and §9.8 (9.13)–(9.14), pp. 74–77.
found: 2026-12-28
---

## Statement

Here is the comparison after cutting off crossing terms. Let $\mu$ be positive, $J$ a fixed nonzero real number, $H_x(h)\ge0$ integrable, $x=0$ a reference. Suppose
\[
 A_x=\int (H_x/J)\,d\mu+r_x,\qquad |r_x|\le e,\qquad
 |H_x-H_0|\le d(h)H_0,\qquad
 \int d H_0\,d\mu\le\delta\int H_0\,d\mu
\]
with $e,\delta,d\ge0$. The $H_x$ away from the reference may also be complex under the same modulus bound. Suppose $L\le |A_y A_z|+E$ for two allowed parameters, $L>E\ge0$. With $w=\int H_0\,d\mu/|J|$,
\[
 w\ge(\sqrt{L-E}-e)/(1+\delta),\qquad
 |\operatorname{sgn}(J) A_x-w|\le \delta w+e .
\]

## Why it works

Keep all waves touching the core until the positive product has been reconstructed. Divide by the same nonvanishing opposite partner everywhere. Integrate the pointwise variation before estimating the remainder. This gives the second inequality. Substituting its upper bound on both factors of the pair gives the first. In a neutral gas a common minus sign on odd charges cancels since the sum of integer charges is zero.

## Limits

This is the algebraic extraction. The paper must still find a quiet collar, enforce the correct divergence inside it, obtain a single usable partner and bound the pair from below independently. A small unweighted mean of $d$ alone gives no such bound.

## Tried on

- Normalized negative-trace probabilities (2026-12-28). Worked with a different positive comparison. In astra63-polyakov.md §§8.3–8.6 the partner is the Wilson law with one component filled. On the selected sequence the log odds differ by at most $a^{-4+o(1)}$ across twists. The finite deletion comparison in §§11–13 uses additional cited one-step bounds. Its identification of the tilted chain is a written argument, unverified in Lean.
- Wilson disorder insertions (2026-12-28). A reflected copy gives a positive square. The exterior can vary arbitrarily and the four-link interaction separates the two squares by a diagonal test. Worked in astra63-polyakov.md §1 for frustrated cubes. A closed period gives no local mismatch.

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
