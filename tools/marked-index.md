---
name: A genus-one twist with high index and independent marked differentials
does: Build a curve of index p to the s with equally many marked directions that survive small extensions.
use_when: An arithmetic degree obstruction and many independent cotangent constraints must hold on the same curve.
kind: construction
field: Arithmetic geometry
status: proved
checked: Codex checked the twisted action, index comparison and rank loss over finite extensions.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Blockwise-Alperin-Weight-Conjecture-September-23-2026/paper.pdf §4 translated cyclic twist and base change
found: 2026-12-28
---

## Statement

**PROVED.** Let \(\kappa=\overline{\mathbb F}_p\), \(s\ge1,\ n=p^s\). Choose an ordinary elliptic curve \(A/\kappa\), a point \(P\in A(\kappa)\) of exact order \(n\), and a nonzero invariant differential \(\eta\). In \(F'=\kappa(A^n)\) let \(t_i\) be the projections at the generic point. Define \(\sigma(t_i)=t_{i+1}-P\) cyclically and \(F_0=(F')^{\langle\sigma\rangle}\). Then \(F'/F_0\) is cyclic of degree \(n\). Descending \(A_{F'}\) by \(x\mapsto\sigma(x)+P\) gives a smooth geometrically integral projective genus-one curve \(E/F_0\) of index \(n\) with disjoint finite étale divisors \(\mathcal B,D\) of degree \(n\) splitting as \(\sum[t_i]\) and \(\sum_{j=0}^{n-1}[jP]\).

For \(1\le h\le s\) and any finite \(F/F_0\) with \(p\)-part of the degree at most \(p^h\), every divisor degree over \(F\) on \(E_F\), or on a regular integral projective curve finite dominant over it, is divisible by \(p^{s-h}\). Over \(S=FF'\), any subset \(I\) of the labels has differential rank at least \(|I|-h\) in \(\Omega_{S/\kappa}\) for the forms \(t_i^*\eta\), and likewise for \((1,-t_i^*\eta)\) in \(S\oplus\Omega_{S/\kappa}\).

## Why it works

The two translations cancel on labels. The constant orbit supplies an ample divisor for projective descent and an upper bound on the index. For a divisor of degree \(b\) take its group-law sum \(v\) after splitting, counting inseparable multiplicities. The paper proves rationality of the sum and uses rigidity of maps of abelian varieties to write \(v=c+\sum_i\beta_i(t_i)\) with constant endomorphisms \(\beta_i\). Descent says \(\sigma(v)+bP=v\). Vary the factors separately to see all \(\beta_i\) agree. The constant translation correction then equals \(\beta(nP)=0\), forcing \(n\mid b\).

**CHECKED.** Pushing a divisor back to the original base multiplies its degree by \([F:F_0]\). Also \([S:F']_p\le p^h\) by the tower formula. Both absolute differential spaces before and after extension have dimension \(n\) over their own fields. The exact sequence after scalar extension bounds kernel dimension by the dimension of relative differentials, at most \(h\) by adjoining at most \(h\) purely inseparable generators after the separable part. The original forms are a basis by the product decomposition.

## Limits

The \(n\) directions are absolute field differentials. The relative regular differential space of the genus-one curve has dimension one. The base field varies with \(s\). I did not reprove the rational-map extension and descent results behind the cycle sum.

## Tried on

- **Period–index questions (2026-12-28), worked in the paper's moving-field setting.** For a fixed arithmetic base first check transcendence degree. The construction needs \(n\) independent parameters.
- **Yang–Mills (2026-12-28), no use seen.** The divisibility is in a divisor lattice. A real logarithmic defect has no such spacing, and argument by rounding would need an independent quantization theorem.
