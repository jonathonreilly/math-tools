---
name: Choosing a homogeneous branch by decreasing caps on extension ranks
does: Turns finite-arity homogeneous refinements into one definable sequence by retaining ranks instead of intersecting the refinements.
use_when: Choices at each arity exist but a nested intersection may be empty and the graph of a choice sequence is unavailable.
kind: logic
field: Infinitary combinatorics in weak set theory
status: proved
checked: Codex checked the cap and uncapped cases, the one-step extension index and the finite history quantifiers.
source: https://hexagonmath.org/pdf/2612.07568v1 §§2.2–2.4, Definition 4.2, Lemma 4.3 and Proposition 4.4, pp. 6–8 and 16–19
found: 2026-12-28
---

## Statement

PROVED. A sufficient source theory has Extensionality, Empty Set, Pairing, Union, Power Set, Infinity, set Foundation, bounded Separation, transitive containment, well-orderability and the rank hierarchy through every ordinal with every set in some level. Fix an uncountable regular strong limit initial ordinal \(\kappa\), and assume every parameter-definable partial map from a member of \(V_\kappa\) to \(V_\kappa\) has graph in \(V_\kappa\). For every ordinal \(\alpha\) assume some strong limit initial ordinal \(\gamma>\kappa\) lets the order \(\alpha+\gamma\) have an ordinal type while \(\alpha+\gamma+\gamma\) lacks one.

Then there is an initial ordinal \(q>\kappa\) such that for every set coloring \(f:[q]^{<\omega}\to\kappa\) one formula, with parameters allowed to depend on \(f\), defines unique \(a_n<q\) for all internal \(n\). They increase strictly and their increasing tuples of each fixed length have the same color. The graph test and its complement on \(\omega\times q\) are strict \(\Sigma_2\) definitions with a bounded matrix. No set graph is asserted.

## Why it works

PROVED. Use the [uniquely determined block length](ordinal-block-cut.md) successively starting at zero and advancing by the successful sum. The lengths \(\gamma_n\) decrease, since a next length at least the previous one would witness the failed sum by restriction. Use only finite histories. Set \(q=\gamma_1,\ u_n=\gamma_{n+2}\).

Form the tree \(T\) of increasing tuples in \(q\) homogeneous separately at all arities. Starting with \(T_0=T\), keep at stage \(\xi+1\) nodes having a child in \(T_\xi\). Intersect at limits. A set table through \(q\) suffices. Let \(d_u(s)\) be the greatest stage \(\le u\) with \(s\) present, using a separate symbol for nonnodes.

Set \(D_0=q,\ r_0=d_{u_0}(\emptyset)\). For \(n\ge1\) color \(n\)-tuples of \(D_{n-1}\) by \((f(s),d_{u_n}(s))\). Thin from size \(\gamma_n\) to \(\gamma_{n+1}\) with constant pair, choosing the first such \(D_n\) in a fixed well-order of \(\mathcal P(q)\). Lemma 4.3 proves the finite Erdős–Rado bound \(\beth_{n-1}(\eta)^+\to(\eta^+)^n_\eta\) for \(\eta=\gamma_{n+1}\) inside the larger strong limit. Prior thinnings handle all shorter arities, so the common rank \(r_n\) is genuine.

CHECKED. If \(r_n=u_n\), the next cap is strictly smaller. Otherwise an \(n\)-prefix of an \((n+1)\)-tuple from \(D_{n+1}\) failed at stage \(r_n+1\), so that child fails at \(r_n\). Thus \(r_{n+1}<r_n\) either way. Now **leave the thinned sets**. Given \(s_n\in T_{r_n}\), it belongs to \(T_{r_{n+1}+1}\). Choose the least child in \(T_{r_{n+1}}\). This gives coherent finite histories.

PROVED. To test \(a_n=x\), provide a finite record through the cap \(\gamma_{n+3}\) including successful order isomorphisms. Well-orders, rank, strong limit and map tables bound all checks except failure of the doubled sums. One universal variable excludes all purported witnesses to those failures. Existence of a different output defines the complement by uniqueness.

## Limits

This uses induction on the model's natural numbers and never collects all the decreasing ordinals. The cap sequence is impossible as a set in a well-founded universe. Finite Ramsey thinning without the decreasing ranks does not give the conclusion. I did not formalize the weak-theory coding of the tables.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · no direct use.** Finite compatibility at every depth can occur in a tree with no infinite branch, for example the tree of strictly decreasing natural numbers. A proposed cutoff extraction would need an actual compactness or finite-branching input. The ordinal hypotheses do not supply one here.
