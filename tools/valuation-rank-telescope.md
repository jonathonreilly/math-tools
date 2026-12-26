---
name: Transcendence costs along a valuation flag
does: Charge each disappearing rational direction and each nontrivial valuation layer to a drop of transcendence degree.
use_when: An exponential satisfies arbitrarily high Taylor estimates but no one rank-one valuation detects every direction.
kind: multiscale
field: Functional transcendence
status: proved
checked: CHECKED by hand here, coarsening, descent of the estimates and telescoping without compatible derivations.
source: https://arxiv.org/pdf/2612.39936 §§2–3, Lemmas 2.2–2.4 and 3.1, pp. 7–10
found: 2026-12-26
---

## Statement

**PROVED.** Let \(F\) be algebraically closed of finite transcendence degree \(d\) over \(\mathbb Q\) and \(w\) a valuation trivial on \(\mathbb Q\). Let \(A\subset\mathcal O_w\) be a finite-dimensional rational subspace with a group homomorphism \(E:(A,+)\to\mathcal O_w^\times\). Require \(w(E(a)-1)=w(a)\) and
\[
 w\left(E(a)-\sum_{j=0}^N a^j/j!\right)\ge(N+1)w(a)
\]
for every \(a\in A,\ N\ge0\), with infinite valuation at zero. Let \(s=\dim_{\mathbb Q}\ker(A\to Fw)\), and let \(\ell\) be the number of strict steps in the full chain of convex subgroups of the value group. Then
\(d\ge\operatorname{trdeg}_{\mathbb Q}Fw+s+\ell\).

## Why it works

**PROVED.** Rationally independent values give algebraically independent elements, so the chain is finite. Pass through successive rank-one residues. At one step take a coefficient field \(C\) and a rational basis of the disappearing directions. In a Hahn embedding the Taylor estimates determine their formal exponentials by cofinality. Weight the series monomials by an injective additive map of the value group into \(C\) to obtain a derivation with constants \(C\). **CITED** the Hahn embedding theorem and Ax's differential inequality give a transcendence cost at least the basis size plus one. If no direction disappears, an element of positive value still costs one.

## Limits

**CHECKED.** A coarsening preserves the inequalities. Equal residues of \(a,b\) imply equal residues of \(E(a),E(b)\) by applying the isometry to \(a-b\). For a surviving nonzero residue the old value lies in the residual convex subgroup. Remainders either vanish or retain the required lower bound there. The kernel dimensions telescope, as do the transcendence degrees. No common derivation is required. I did not reprove the two cited inputs. Rank-one cofinality is essential to the formal-series identification.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no use seen.** Ordinary scale decompositions give neither residue fields nor an additive invariant with this strict loss per step.
