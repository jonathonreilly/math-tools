---
name: Detecting pure commutator dependence by polynomial shifts
does: Force every occurrence of a free letter into a positive iterated commutator through finitely many infinitesimal tests.
use_when: A noncommutative expression is invariant when a letter is shifted by a function of a second letter.
kind: rigidity
field: Free Lie algebras
status: proved
checked: CHECKED by Codex using formal coefficients over arbitrary fields and a check at a degenerate matrix spectrum. The preceding shift symmetry for pentagon solutions was not verified in full.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Deligne-Drinfeld-conjecture-September-23-2026/paper.pdf (§5, image bound after polynomial shifts) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Deligne-Drinfeld-conjecture-September-23-2026/build/sections/05-image.tex#L243-L385
found: 2026-12-26
---

## Statement

**PROVED** For the characteristic-two application the paper has all polynomial shifts. **CHECKED** The following finite test works over any field \(k\). Let \(f\) be an ordinary Lie polynomial in the free Lie algebra on \(C,B\), homogeneous of positive \(B\)-degree \(r\). Then
\[
 [\lambda]f(C,B+\lambda C^j)=0\quad (0\le j<r)
 \quad\Longleftrightarrow\quad
 f\in\operatorname{Lie}\langle (\operatorname{ad} C)^jB:j\ge1\rangle .
\]
Substitute in the free associative algebra with central formal parameter \(\lambda\). The indicated generators are free. The conclusion gives exact invariance under any polynomial shift.

## Why it works

Encode \(C^{i_0}BC^{i_1}\cdots BC^{i_r}\) by \(\prod s_a^{i_a}\) and call the image \(P\). Replacing the \(a\)-th \(B\) merges the two adjacent powers. Identifying their variables gives \(R_aP\) in \(r\) remaining variables \(t_0,\ldots,t_{r-1}\). The tests are \(\sum_a t_{a-1}^jR_aP=0\). The Vandermonde is invertible over the rational function field even in characteristic two. Thus every \(s_{a-1}-s_a\) divides \(P\), and so does their product.

Write \(g_j=(\operatorname{ad} C)^j B\), temporarily allowing \(j=0\). These generate the ideal of \(B\) by stability under bracketing with \(C\). The encoding of \(g_{j_1}\cdots g_{j_r}\) is \(\prod_a(s_{a-1}-s_a)^{j_a}\). These are independent since the differences and \(s_r\) form a coordinate system. Divisibility excludes all occurrences of \(g_0\). The free Lie retraction killing \(g_0\) now fixes \(f\). Conversely each positive adjoint kills the added shift.

## Limits

Formal tests cannot be replaced by a few scalar shifts over a finite field, or by tests after matrix identities or trace cyclicity. Ordinary Lie membership is used. In characteristic \(p\) primitives can include associative \(p\)-th powers. There is no uniform spectral separation built into the differences.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), worthwhile as a selection rule before trace and representation quotients. In a Wilson expansion test invariance under the displayed substitutions on the actual connected word. This kills the abelian specialization. **CHECKED** For \(C=\operatorname{diag}(it,-it)\) the off-diagonal adjoint eigenvalues are \(\pm2it\), while every diagonal mode survives in the kernel. The rule alone cannot yield a uniform gap. See [the two-loop test](../work/openai/b34/yang-mills.md#2-two-loops) for a positive bound at low interaction order and an invariant counterexample to automatic low order.
