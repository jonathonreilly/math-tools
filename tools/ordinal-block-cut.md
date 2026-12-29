---
name: Encoding a descending scale by failure of a second ordinal sum
does: Converts a termwise descent through strong limits into an initial rank segment that detects each block length in pure membership.
use_when: An expanded structure can construct each finite history but cannot collect the entire descending sequence.
kind: logic
field: Weak set theories
status: proved
checked: Codex checked the strong-limit recoding, size of every finite tail and uniqueness of the length inside the cut.
source: https://hexagonmath.org/pdf/2612.07568v1 §§3.4–3.6, Lemmas 3.2–3.3 and Proposition 3.4, pp. 12–15, and §4.3
found: 2026-12-28
---

## Statement

PROVED, stated for the cut itself. Work internally in \(M\) satisfying ZFC without Power Set, with full pure Separation, Collection and well-orderability. An expansion admits induction on its \(\omega\) for formulas of the expanded language. Fix an uncountable regular strong limit \(\kappa\). Assume a rule in the expansion defines, by unique histories of every internally finite length, strictly decreasing strong limit cardinals \(\gamma_n>\kappa\). Here strong limit includes existence of the power sets of smaller ordinals and that each injects into an ordinal below the cardinal. Assume \(\gamma_0^+<d\) and a hierarchy through \(d\) exists in \(M\).

Put \(b_0=0,\ b_{n+1}=b_n+\gamma_n\), and take \(W=\bigcup_{n\in\omega^M}V^M_{b_n}\) as a definable domain. For every ordinal \(\alpha\) of \(W\) there is a unique strong limit initial ordinal \(\gamma>\kappa\) in \(W\) such that the order on the concatenation \(\alpha+\gamma\) has an ordinal type there and the order on \(\alpha+\gamma+\gamma\) does not. For \(b_n\le\alpha<b_{n+1}\) the answer is \(\gamma_n\). The tagged ordered sets themselves exist in both cases.

## Why it works

CHECKED. Each nonempty finite sum has cardinality \(\gamma_0\), hence its endpoint is below \(\gamma_0^+\). There is room above each cut element for any fixed finite rank overhead. If \(\alpha=b_n+\xi\) with \(\xi<\gamma_n\), then \(\xi+\gamma_n=\gamma_n\). The first sum ends at \(b_{n+1}\), with its isomorphism present. Every finite tail beyond that endpoint has cardinality at most \(\gamma_{n+1}\), so has type strictly below \(\gamma_n\). The second sum in \(M\) therefore passes every endpoint. An isomorphism in \(W\) would still be one in \(M\). Two candidate cardinals \(\gamma<\rho\) cannot work since two copies of \(\gamma\) fit as an initial segment of \(\rho\). Restriction of the successful larger sum contradicts the smaller failure.

PROVED source of the rule. In the paper a membership isomorphism \(j\) onto a transitive subset-closed image fixes \(V_\kappa\) pointwise. Start from a moved ordinal \(d\) with hierarchy through \(d+\omega\cdot4\) and use a well-order of that level. For moved \(x\), pick from \(x\setminus jx\) or pull back a point of \(jx\setminus x\). Only the two individual sets are needed as parameters. To make cardinalities drop, for moved \(e\le d\) take least cardinal \(\kappa\le u\le |e|\) with
\[
 B(u)=\left|\bigsqcup_{m<\omega}\mathcal P^m(u)\right|\ge|e|.
\]
This is strong limit by moving one power-set level up. Encode the order of \(e\) on a subset of the sum. Its field or relation moves by uniqueness of order type. A moved coordinate and finitely many member selections give moved \(e'<u\). Its cardinality exceeds \(\kappa\), since a well-order on a subset of \(\kappa\) is fixed. Minimality gives \(B(|e'|)<|e|\). Start the displayed descent two iterations down to obtain room for \(\gamma_0^+\).

## Limits

CHECKED. This is an internal construction in a weak, externally ill-founded setting. A **set** of the decreasing values would have a least ordinal. Neither a first moved ordinal nor Collection with \(j\) is licensed. In ordinary ZFC both ordinal sums exist. I did not reverify the entire prior stratified graph interpretation producing \(j\). For the consumer see [truncated ranks](truncated-branch.md).

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · no use identified.** Ordinary integer cutoffs have no analogous failure of a second sum. The construction gives no common physical bound or subsequence of passing Wilson tori.
