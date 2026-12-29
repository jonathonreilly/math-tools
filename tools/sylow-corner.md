---
name: Removing a large prime-to-p kernel while preserving Sylow factors
does: Reduce an unbounded crossed order to bounded grading groups without losing the marked multiplication on Sylow subgroups.
use_when: A matrix corner gives projective implementing operators and scalar errors over a Witt ring may contain principal units.
kind: local-to-global
field: Block theory
status: proved
checked: Codex checked normalization of the twisted algebra, the determinant correction, the inverse scalar sign and the finite restriction kernel.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integral-Donovan-Finiteness-over-Witt-Vectors-September-25-2026/main.pdf §4 scalar comparison and §6 integral kernel removal and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Donovans-Conjecture-over-Algebraic-Closures-of-Prime-Fields-September-24-2026/main.pdf §9 projective transports and scalar comparison
found: 2026-12-28
---

## Statement

**PROVED** in the integral paper. Let \(\mathcal O=W(\overline{\mathbb F}_p)\), and fix an indecomposable basic \(\mathcal O\)-order \(R\) Morita equivalent to a finite-group block, and a finite subgroup \(F\le\operatorname{Out}_{\mathcal O}(R)\). Consider crossed orders \(A=\bigoplus_{q\in Q}Ru_q\) with homogeneous units, \(u_1=1\), \(u_q u_t=a_{q,t}u_{qt}\), \(a_{q,t}\in R^\times\), over varying finite groups \(Q\). Suppose

- the index of the largest normal prime-to-\(p\) subgroup \(O_{p'}(Q)\) is bounded,
- conjugation induces outer actions with image in \(F\),
- for each abstract \(p\)-group the restrictions to subgroups of that type, after identifying labels, give finitely many graded isomorphism classes by maps fixing \(R\) pointwise.

Then all block summands of these orders have finitely many \(\mathcal O\)-linear Morita classes.

## Why it works

Set \(K=O_{p'}(Q)\cap\ker(Q\to F)\). Its index is at most \([Q:O_{p'}(Q)]|F|\). Change its units to centralize \(R\). Split central units as scalar Teichmüller lifts \(\mathcal T\) times \(U=1+\operatorname{rad} Z(R)\). Hensel lifting makes prime-to-\(p\) powers invertible on \(U\), so the principal part of the \(K\)-cocycle is removable. The remaining twisted group algebra is normalized by all homogeneous units since any residual principal discrepancy under conjugation is a homomorphism \(K\to U\), necessarily trivial.

**CITED.** Splitting via a finite prime-to-\(p\) central extension gives matrix factors of sizes \(n\) prime to \(p\). Take one full corner per orbit. Its stabilizer modulo \(K\) is bounded. Strip off the matrix factor by taking its centralizer. To recover Sylow labels lift a Sylow subgroup \(S\) of this quotient by Schur–Zassenhaus, keeping original factors \(a_{s,t}\).

**CHECKED.** Matrix conjugations form a true action because \(a_{s,t}\) centralizes the matrix factor. Normalize implementing matrices \(c_s\) to determinant one using \(n\)-th roots of units. Now \(c_sc_tc_{st}^{-1}=\gamma(s,t)I\) implies \(\gamma^n=1\), hence \(\gamma\in\mathcal T\). Correcting a unit to \(c_s^{-1}u_s\) changes its product factor to \(\gamma^{-1}a_{s,t}\). Since the \(|S|\)-power map on \(\mathcal T\) is invertible, the scalar cocycle is removable. This preserves the actual marked restriction.

For fixed automorphism representatives, ratios of multiplication factors are central cocycles modulo coboundaries. Restriction on \(H^2(-,U)\) is injective by corestriction and invertibility of the Sylow index. On \(\mathcal T\) the whole cohomology is finite by the group-order power sequence with finite kernel. Thus each restriction has finite fibres.

## Limits

One cannot cancel an arbitrary principal-unit cocycle on \(S\). In the field companion the scalar argument uses perfectness in characteristic \(p\). The integral proof must first force the error into \(\mathcal T\). I did not verify the geometric operators supplying the initial comparisons, or reprove the block reductions.

## Tried on

- **Yang–Mills (2026-12-28), no use seen.** Determinants of continuous unitary transports can leave a genuine projective obstruction. There is no Sylow index or indicated contraction estimate. Test a central sign before attempting to remove phases.
