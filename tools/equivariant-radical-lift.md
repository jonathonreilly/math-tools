---
name: Equivariant lifting through the radical
does: Lift maps prescribed on simple tuples uniquely to equivariant maps of separately exact functors.
use_when: A symmetry fixes the simple objects and scales the successive radical layers away from weight one.
kind: local-to-global
field: Finite tensor categories
status: proved
checked: CHECKED by Codex on the filtration length argument, the fixed section, uniqueness and a resonance counterexample.
source: https://hexagonmath.org/pdf/2612.08191v1 pp. 23–25, proof of Proposition 5.1, especially (5.2) and the lifting argument
found: 2026-12-26
---

## Statement

PROVED within the argument of Proposition 5.1. Use finite left modules over a finite-dimensional basic complex algebra \(\Lambda\) with radical \(J\), one projective cover \(p_a:P_a\to S_a\) per simple. Let \(T\) be a complex-linear autoequivalence with a natural identification \(\lambda:T\cong1\) on semisimple objects. Assume \(\phi_a:TP_a\cong P_a\) lifts \(\lambda_{S_a}\) along \(p_a\), inducing \(t^{-m}\lambda_{D_{a,m}}\) on \(D_{a,m}=J^mP_a/J^{m+1}P_a\), with \(t>1\).

Let \(G,G'\) be complex-multilinear functors of \(n\ge1\) such modules to a finite semisimple complex-linear category, exact separately. Give them natural isomorphisms \(d_X:G(X)\to G(TX)\) and \(d'_X\) respectively, applying \(T\) in all slots. Assume \(G(\lambda)d_S=1\) on every simple tuple and likewise for \(G'\). Then any maps \(G(S)\to G'(S)\) on representative simple tuples extend uniquely to a natural transformation \(a\) with \(d'_Xa_X=a_{TX}d_X\). Isomorphisms extend to isomorphisms.

## Why it works

For a tuple of covers put \(C=G(\phi)d_P\). Filter \(G(P)\) by sums of images \(G(J^{m_1}P_1,\ldots,J^{m_n}P_n)\) of total degree \(m\). The corresponding direct sum of \(G(D_{1,m_1},\ldots,D_{n,m_n})\) surjects onto the graded piece by separate exactness. CHECKED. Summing lengths on the left by successive filtrations in each slot gives the full length of \(G(P)\), so every surjection is an isomorphism. Normalization gives \(C=t^{-m}\) on degree \(m\). Consequently \(1-C\) is invertible on \(\ker G(p)\), and each lift of a top element has a unique correction there to a fixed lift. Write \(s:G(S)\to G(P)\) for this section.

For arbitrary \(X\), sum over tuples of labels the maps
\[
 \left(\bigotimes_j\operatorname{Hom}(P_{a_j},X_j)\right)\otimes G(S)
 \longrightarrow G(X),\qquad f\otimes u\longmapsto G(f)s(u).
\]
They give an isomorphism on simples, hence everywhere by projectivity and induction on lengths. Under \(d\) the multiplicities transform by \(f_j\mapsto T(f_j)\phi_{a_j}^{-1}\). Act on \(G(S)\) by the prescribed map. Equivariance forces preservation of the unique sections, so naturality forces exactly this formula. In the paper equality of two equivariant composites can thus be tested on simples.

## Limits

One needs the layer action. In the paper the normalized action on extension classes is scalar \(t\). Duality with \(J/J^2\) gives the inverse factor, and multiplication onto \(J^m/J^{m+1}\) gives its powers. I did not audit the vertex-algebra arguments supplying the extensions. CHECKED failure at resonance. For modules over \(\mathbb C[\epsilon]/(\epsilon^2)\), take \(T=1\), the forgetful functor to vector spaces and trivial equivariance. Multiplication by \(\epsilon\) is a nonzero natural transformation vanishing on simples.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No current use. In a finite semisimple compact-group representation truncation the radical vanishes from the start. The lifting argument supplies no quantitative decay in a transfer operator.
- Logarithmic Kazhdan–Lusztig correspondences (2026-12-26). PROVED use in the source's construction of tensor comparisons. For another category, first compute the symmetry on all degree-one extension blocks. A positive-degree return to weight one removes the uniqueness argument.
