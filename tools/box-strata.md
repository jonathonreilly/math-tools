---
name: Eliminating modal variables by strata of true boxes
does: Construct a uniform interpolant with a single-exponential shared formula graph.
use_when: Transitivity makes obligations monotone along paths but height remains unbounded and equal strata may repeat.
kind: logic
field: Modal logic
status: proved
checked: CHECKED by Codex by hand for strict witnesses, the reflexive case and inherited same-stratum constraints. No Lean replay.
source: https://doi.org/10.5281/zenodo.25656971 §§4–7, pp. 5–9, Thms 5.1, 6.1 and 7.3
found: 2026-12-26
---

## Statement

PROVED for validity on all finite strict partial orders (GL) or all finite reflexive partial orders (Grz) with arbitrary propositional valuations. For a modal formula φ built from variables, bottom, implication and box, let m count distinct subformulas. For finite vocabulary σ there is a formula χ using only variables of φ in σ with at most \(2^{10(m+1)}\) distinct subformulas. It follows from φ and implies every consequence ψ of φ whose variables in common with φ lie in σ.

## Why it works

PROVED recipe. Enumerate all subsets t of the subformulas respecting bottom and the truth table for implication, also \(\Box a\in t\Rightarrow a\in t\) in Grz. Group by true boxes B and work downwards by their number. Let l(t) assert the retained atomic literals, and A be the disjunction of already built formulas for strictly larger box sets containing B and satisfying every body in B. In Grz that body requirement is automatic. Use empty conjunction true and empty disjunction false.

In GL let W require for every missing box \(\Box a\) a diamond to an A-type containing \(\Box a\) and omitting a (filter the disjunction before applying diamond). Set \(C_t=l(t)\land W\). Define \(S_B\) as the disjunction of those \(C_t\) in the stratum whose types contain the bodies of B. Output \(\chi_t=C_t\land\Box(A\lor S_B)\).

In Grz require witnesses only for missing boxes whose bodies are true in t. First build \(D_t=l(t)\) conjoined with each such diamond to an A-type omitting the body. Put \(P_t=D_t\land\Box(A\lor D_t)\). Now form \(C_t\) as for \(D_t\), allowing inside each diamond also any \(P_u\) from this stratum omitting the body. Use the same \(S_B,\chi_t\) as above. In either logic take the disjunction over types containing φ.

CHECKED. A maximal counterexample to a box on a strict order gains that box. In a reflexive order every strict successor of a maximal counterexample gains the box, since all its successors satisfy the body. Thus a counterexample still in B qualifies for the special P stage. Transitivity passes the outer boxed constraint to a same-stratum successor without recursively mentioning its full formula. For the converse the paper attaches disjoint realizations for successor coverage and missing-box witnesses to a fresh root. The map back preserves retained variables and lifts all outgoing edges, hence preserves ψ. Sharing the previously constructed formulas adds only the new connective nodes in each type’s lists.

## Limits

The bound is for a DAG. Expanding copies into a tree loses this accounting. Reflexive clusters of distinct mutually reachable worlds break strict induction. I did not audit the formal model assembly or the exact constant in the size count.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct application. A candidate blocking rule would first need a finite set of monotone obligations and a witness for strict progress. Wilson blocking supplies neither here.
