---
name: Overlap components and a product-preserving cycle
does: Control permutation averages by forcing a character relation on most pairs of arrangements.
use_when: Copied factors share block products, and an unrestricted diagonal estimate is exponentially expensive.
kind: counting
field: Additive combinatorics
status: proved
checked: CHECKED by Codex by counting balanced components and projecting on a cycle including parallel edges. Arithmetic idealization and quartet estimates unverified.
source: Tree comparison, cycle reduction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/build/sections/06-tree.tex#L127-L176 | Cycle estimate https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/build/sections/06-tree.tex#L637-L683 | Bad arrangements https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/build/sections/09-conclusion.tex#L10-L68 | Symmetrization https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/build/sections/09-conclusion.tex#L308-L386
found: 2026-12-26
---

## Statement

PROVED components of the comparison. First split \(rm\) distinct positions into \(r\) labeled rows of \(m\) positions, \(4\mid r,\ r\ge4,\ m\ge1\). Compare two permutations by joining rows on opposite sides whenever they contain the same item, once per item. For \(e,D\ge0\) and Hilbert vectors \(v_\pi\) suppose \(\|v_\pi\|^2\le D\) and \(|\langle v_\pi,v_\sigma\rangle|\le e\) whenever the graph has at most \(3r/4\) components. Then
\[
 \|\operatorname{avg}_\pi v_\pi\|^2\le e+D\min\{1,\,
 r^{2r}r!\,(m!)^r\exp((rm/4)(1+\log r))/(rm)!\}.
\]
CHECKED explicit overcount version.

Here is the projection that can supply the off-diagonal estimate. Take \(r\) independent uniform elements of a nontrivial finite abelian group on each side, coupled by equality of products on corresponding component sets. More precisely draw independent uniform totals and conditionally independent uniform fibers on both sides. On side one also group the \(r\) entries into quartets. If there are \(b\le3r/4\) component sets, a nontrivial action preserving all component and quartet products exists. For square-integrable tests \(W_i\) on their respective sides and \(P\) averaging this action,
\[
 |E W_1\overline{W_2}|\le\|PW_1\|_2\|W_2\|_2 .
\]

## Why it works

Degree \(m\) on both sides forces equal component sizes \(a_i\). The partitions and pairing have at most \(r^{2r}r!\) possibilities. For fixed components there are at most \(\prod(a_i m)!\) arrangements. Use \((am)!\le(m!)^a a^{am}\), \(a\log a\le(a-1)(1+\log r)\) and \(\sum(a_i-1)<r/4\) on bad pairs. Average the squared norm.

For a good pair draw the incidence multigraph on side one between components and quartets, one edge per entry. It has \(r\) edges and at most \(r\) vertices, hence a cycle. Multiply alternate edges by \(z,z^{-1}\). This preserves conditional uniformity given totals. Apply conditional Cauchy–Schwarz. For the marginal norm on side one, drop conditioning on the component totals. Given quartet products and held entries, one moving variable per visited quartet is free and uniform, independently between quartets. For a product of functions of these variables the projected squared norm is
\[
 \sum_{\prod\chi_j^{\pm1}=1}\prod_j|\widehat f_j(\chi_j)|^2
 \le \max_\chi|\widehat f_1(\chi)|^2\prod_{j>1}\|f_j\|_2^2
\]
using probability Fourier coefficients. Two parallel edges force the trivial character on one quartet. The paper averages majorants of these squared coefficients before taking the supremum.

## Limits

Count with distinguishable positions. For fixed \(r\), the leading saving for large \(m\) has log at most \((-\tfrac34\log r+O(1))rm+O_r(1)\). This does not by itself prove decorrelation. The joint fiber law, small coefficient energy, and symmetry of whatever is paired with the average must be justified separately. A plain alternating action can change an ordered product in a nonabelian group.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, open). Compare two wirings of replicated slabs. First compute the stabilizer of the ordered products along one incidence cycle. If transporting a rotation around the cycle leaves only a common centralizer, averaging over all of SU(2) is invalid. Check also whether neutral modes are fixed. See the [ordered calculation](ordered-cycle.md) and its obstruction to a uniform redraw.
- Inverse large sieve (2026-12-26, ARGUED, untested). Seek a cycle in moment diagrams with complementary residue restrictions. Without coverage of primes the paper's supply of useful local spectra is missing.
