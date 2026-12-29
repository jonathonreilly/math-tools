---
name: Preserving code marginals under overlapping linear constraints
does: Enforces many local codes simultaneously while leaving the exact uniform marginal on each one.
use_when: Each finite cluster of constraints has an outer member with a small union of overlaps.
kind: construction
field: Combinatorics and harmonic analysis
status: proved
checked: CHECKED by Codex for elimination with a fixed target, extension of linear functionals and the trace cancellation. Existence of the labeled expander tower not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Irrational-Trace-Counterexample-to-Reduced-Baum-Connes-September-23-2026/paper.pdf §4, coordinate relations and marginals, §§5–6, projection trace
found: 2026-12-28
---

## Statement

PROVED. On a countable coordinate set \(X\), take a family of finite sets \(P\) and linear codes \(C_P\le\mathbb F_p^P\), \(p\) prime. For every finite subfamily containing a specified target \(P\) and at least one other member, suppose some \(Q\ne P\) meets the union of the others in fewer coordinates than the minimum nonzero support size of \(C_Q^\perp\) (infinity for the zero dual). Require this for every target. With zero extension let \(W=\sum_Q C_Q^\perp\subset\mathbb F_p^{(X)}\). Then
\[
 W\cap\mathbb F_p^P=C_P^\perp .
\]
Haar measure on the closed subgroup of \(\mathbb F_p^X\) satisfying all the local codes restricts on \(P\) to the uniform law on \(C_P\).

## Why it works

In a finite sum representing a vector supported on \(P\), combine terms for each member, discard zero terms and include the target. A nonzero outer term has a coordinate that cannot cancel, impossible. The intersection formula follows. Each \(a\in C_P\) therefore defines a linear functional on the image of \(\mathbb F_p^P\) in the quotient by \(W\). Extend by a vector-space basis. This gives an admissible global word. Surjective homomorphisms send Haar measure to Haar measure.

CHECKED application. Suppose valid components of type \(i\) are isolated copies of size \(n_i\), validity is one prescribed word of a \(k_i\)-dimensional code, exactly \(n_i\) candidate copies meet the root, and validity events there are disjoint. If a projection is onto constants on valid components and zero elsewhere, its expected root diagonal is \(\sum_i n_i p^{-k_i}/n_i=\sum_i p^{-k_i}\). For \(p>2\), strictly increasing positive \(k_i\) with gaps tending to infinity give an irrational value by nonperiodicity. The paper's primal distance forces many missing incidences for an invalid word, supplying the local deficit before cycle charging.

## Limits

Independence is unnecessary and generally false. The outer member must be selectable away from the target. Pairwise overlap bounds alone miss cancellations among many checks. An isolated zero band needs a separate uniform gap.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Test center-valued plaquette constraints on the boundary of a cube. Product constraints can become redundant around closed collections, violating the elimination premise. No direct application to nonuniform Wilson weights.
