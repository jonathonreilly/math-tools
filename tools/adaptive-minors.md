---
name: Deleting a random test from an adaptive rank filtration
does: Bound the fraction of selected tests spoiled by objects constructed from those same tests.
use_when: Adding a test nests evaluation kernels until the first rank change, and few tests spoil any fixed output.
kind: concentration
field: Determinant method
status: proved
checked: CHECKED by reader for the coupling, mixed-radix bound and finite-pool correction. The affine point count beyond selection was not verified.
source: §3 adaptive paths https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026/manuscript.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026/build/sections/03-affine-counting.tex#L236-L348 | §3 cumulative products https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026/manuscript.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026/build/sections/03-affine-counting.tex#L349-L404
found: 2026-12-26
---

## Statement

PROVED · The paper uses prime pools. CHECKED · Here is the finite form. For subsets \(S\) of a pool of size \(N\) have a deterministic output \(P(S)\) with at most \(b\) bad pool elements and an integer \(R(S)\in[0,B]\). Under adding one element the record cannot increase, and equality implies identical output. These conditions need only hold at the sizes compared. Choose \(t\) uniformly in \(\ell,\ldots,\ell+T-1\), \(1\le\ell,\ 1\le T,\ \ell+T-1\le N\), then a uniform \(t\)-subset \(S\). Then
\[
 \mathbb E\frac{|S\cap{\rm Bad}(P(S))|}{t}
 \le B/T+\frac{b}{N-\ell-T+2}.
\]
The same proof works for separate independent pools by freezing all other choices, with a union bound over pools. For a probability distribution on input points independent of sampling, integrate the estimate and apply Markov to get one choice with few bad points.

## Why it works

CHECKED · Delete a uniformly selected \(q\in S\). Its complement \(S'\) in \(S\) is a uniform \((t-1)\)-subset. If \(F(t)\) is mean rank, the probability of a change is bounded by \(F(t-1)-F(t)\), which telescopes. Given \(S'\) and \(t\), the omitted element is uniform outside \(S'\). Charge spoilage either to a record change or to spoilage against \(P(S')\). **Do not condition on stability** when bounding the latter.

PROVED · For a fixed point the paper tracks through every stage the entire space of degree-bounded polynomials vanishing on the current patch in its cumulative residue class. Record codimensions \(r_i\le M_i\) by \(\sum_i r_i\prod_{j>i}(M_j+1)\). On equal earlier stages, adding a prime shrinks the class, enlarges the kernel and can only decrease codimension. Equality gives the same space and hence the same next deterministic patch. Thus \(B=\prod_i(M_i+1)-1\) works even if later ranks reset. Nonzero path minors of product at most \(X^C\) have at most \(C/\zeta\) distinct prime divisors above \(X^\zeta\).

## Limits

CHECKED · Complete even the paths that would stop early. Arbitrarily choosing one equation in the kernel can change the next patch with no rank change. A fixed sample size can fail at a single rank jump, for instance output the entire chosen set at size one and a constant at every larger size.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open. Try selecting several cuts to expose the span of low modes of one fixed periodic transfer operator. Within a bounded spectral window use rank of the remaining kernel. A uniform count of cuts bad for the frozen subspace is indispensable. Test on a mode invariant under every cut, and reject a window whose rank grows as fast as the cut pool. See the finite-dimensional test in coverage.
- Higher-degree squarefree values (2026-12-26) · ARGUED, untested. Check that the needed Hilbert exponents leave room for a block of consecutive sizes. Selection alone cannot improve the exponent.
