---
name: Fox cokernel as a depth-independent rank budget
does: Transport leaf estimates for approximate representations through invariant flags and residue reductions.
use_when: Generator movement may grow on extensions even though the presentation is perfect.
kind: algebraic
field: Group representations
status: proved
checked: CHECKED by Codex via the quotient action and one-step substitution
source: https://hexagonmath.org/2612.09574v1 pp. 3–6, Lemmas 3.1–3.2, (5)–(6), Lemma 4.1
found: 2026-12-28
---

## Statement

**PROVED.** Fix a finite presentation of a perfect group with \(m\ge1\) generators. Evaluate them at invertible matrices \(A_s\) on a right division-ring space of dimension \(d\). Set \(\alpha=\sum_r\operatorname{rank}(r(A)-I)\), \(\mu=\dim\sum_s(A_s-I)V\). In column \(r\), row \(s\) of \(F\) add the suffix after each \(s\), subtract \(s^{-1}\) times the suffix after each \(s^{-1}\), and evaluate. Put \(\zeta=md-\operatorname{rank}F\).

In a finite tree allow invariant flag splits, basis change, division-ring extension, and reduction modulo the two-sided maximal ideal of a local subring with all outside elements units, containing entries of generators and inverses. Also allow same-width perturbations to invertible tuples at cost \(t=\max_s\operatorname{rank}(A_s-A'_s)\), total \(T\) over the tree. If all leaves satisfy \(\mu\le K\alpha\) with common \(K\ge0\), the root satisfies
\[
 \mu\le(1+mK)\alpha+\left(\sum_r |r|^2+mK\sum_r|r|\right)T .
\]

## Why it works

**CHECKED.** The horizontal row of generator differences times \(F\) is the row of relator differences by telescoping. Thus \(\mu-\alpha\le\zeta\). Modulo the moved space \(F\) becomes the exponent matrix with an integral right inverse by perfectness. Hence \(\zeta\le m\mu\). Triangular rank gives parent \(\zeta\le\sum\zeta_i\) while \(\sum\alpha_i\le\alpha\). A residue pivot lifts to a unit giving the same directions. Changing a word costs at most its length times \(t\) and all its suffixes at most squared length times \(t\). Induct for \(\zeta\) and add \(\alpha\) only once.

## Limits

No bound without leaf certificates. A group being perfect supplies the augmentation step only. The particular group construction and matroid gadgets were not audited.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. Infinitesimal holonomy errors can have full rank even as their norm vanishes. Compact group perfectness alone does not meet the presentation and reduction hypotheses.
