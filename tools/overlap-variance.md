---
name: Variance recovery for overlapping stability tests
does: Push many lifted tests to one physical test and recover the energy of their relative directions.
use_when: The same potential acts on overlapping branches and derivatives of a partition cost too much.
kind: comparison
field: Variational PDE
status: proved
checked: Codex checked the two-branch cancellation and derived a discrete edge analogue by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/De-Giorgis-conjecture-in-dimension-eight-September-26-2026/article.pdf Part III §§8.2 and 9.2, lifted test lemma and uniform gluing proof, Claim 3
found: 2026-12-26
---

## Statement

**PROVED** Let a local diffeomorphism onto open subsets of Euclidean space carry the pullback metric and a real compactly supported Lipschitz amplitude. Write \(f_j\) for its local inverse branches, including any ordinary physical tests as additional branches. Use a common locally bounded potential \(V(x)\) and \(Q(f)=\int(|\nabla f|^2+V f^2)\). For \(F=(\sum_j f_j^2)^{1/2}\),
\[
 Q(F)=Q_{\rm lifted}-\int\min_{b\in\mathbb R^n}\sum_j|\nabla f_j-f_j b|^2 .
\]
The lifted form integrates each branch with multiplicity. If \(Q\ge0\) on physical tests, this lower bounds the lifted form by the variance integral. Any subfamily gives a valid lower bound on that integrand.

## Why it works

Compact support and local invertibility make the relevant fibers locally finite. Minimize at \(b=\sum f_j\nabla f_j/F^2\) off \(F=0\). Gradients vanish a.e. on the common zero set. Potential energies add exactly.

**CHECKED** For \(f_1=\chi q\cos\theta,\ f_2=\chi G\sin\theta\) with positive smooth \(q,G\), write \(a=\cos\theta,\ b=\sin\theta,\ A=q^2,\ B=G^2,\ D=Aa^2+Bb^2\). The pair pays back
\[
 \chi^2 AB D^{-1}|\nabla\theta+ab\nabla\log(G/q)|^2.
\]
The pure angular coefficient left after subtraction is just \(\chi^2 a^2b^2(A-B)^2/D\), by multiplying out. The paper uses one well-matched normal ray in a collar. No differentiating a choice of ray is needed. The estimates for all the distant rays were not rechecked.

## Limits

The mixed derivative terms still require control of the logarithmic mismatch and the common cutoff. One cannot spend the same variance twice on pairs sharing a branch.

## Tried on

- **CHECKED** Yang–Mills (2026-12-26), open. On an edge of a symmetric nonnegative transfer kernel the exact refund is \(2(\|u\|\|v\|-u\cdot v)\) when replacing vector endpoint values \(u,v\) by their norms in the squared difference. For constant branch profiles \(q,G\) the residual edge energy is \((A-B)^2(a_x^2-a_y^2)^2/(\sqrt{D_x}+\sqrt{D_y})^2\). **ARGUED** Try overlapping electric-sector test functions. First check the centered variance after pushdown. Opposite unit vectors collapse to the same norm, killing any unconditional transfer of a Poincaré bound. One needs independent control of this lost direction information and a Wilson-specific input. The [tripled-slab test](tripled-slabs.md) keeps both the row norms and the directions.
