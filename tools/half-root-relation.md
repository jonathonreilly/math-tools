---
name: Half a primitive relation for type D roots
does: Repairs a half-integral coefficient vector without moving its endpoint and bounds the simultaneous change in two reflection frames.
use_when: An even-sum endpoint is represented by one more signed root than the rank, with two odd components before joining.
kind: algebraic
field: Representation theory and signed graphs
status: proved
checked: Codex by hand, minor bounds, lattice condition, triangular change and fixed-vector telescope
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tensor-Saturation-for-Even-Spin-Groups-September-24-2026/Tensor-Saturation-for-Even-Spin-Groups-September-24-2026.pdf §3.1–3.3, exceptional graph, half-kernel bounds and continuation
found: 2026-12-22
---

## Statement

**PROVED.** Take \(l\ge2\) and \(l+1\) ordered roots \(\beta_i=\pm e_j\pm e_k\), \(j\ne k\), generating \(Q=\{x\in\mathbb Z^l:\sum x_j\text{ even}\}\) over the integers. Let \(m^0\in(\frac12\mathbb Z)^{l+1}\setminus\mathbb Z^{l+1}\) satisfy \(\sum m_i^0\beta_i\in Q\). For a primitive integer relation \(a\) among the roots put \(d=\pm a/2\). Define \(s_\beta x=x-(\beta\cdot x)\beta,\ p_i=s_{\beta_i}\cdots s_{\beta_1},\ p_0=1,\ \gamma_i=p_{i-1}^{-1}\beta_i\). Then
\[
 m^0+d\in\mathbb Z^{l+1},\quad
 |d_i|\le1,\quad
 \left|-d_i-\sum_{j<i} d_j\beta_j\cdot\beta_i\right|\le1,\quad
 d_i=L\cdot\gamma_i\ \text{for some }p_{l+1}L=L.
\]
Both choices of sign work. The endpoint lattice hypothesis is essential.

## Why it works

**CHECKED.** Regard \(e_j-\epsilon e_k\) up to sign as a signed edge. A connected component with consistent signs has a one-dimensional orthogonal complement. Otherwise a spanning tree changes by vertex signs to ordinary differences, and an inconsistent edge adds a vector of sum \(\pm2\), giving the even-sum lattice on that component. Hence full generation forces one connected unbalanced graph. Delete any edge. A nonsingular minor has one or two components, each unbalanced unicyclic with determinant magnitude two. Thus maximal minors have magnitudes \(0,2,4\), gcd two. Divide the cofactor vector by two to get \(a\). Subtract any integral solution from \(m^0\). The difference is a half-odd-integer multiple of \(a\) by primitivity.

The \(\gamma_i\) are also roots, related to \(\beta_i\) by a unit triangular integer change. The gap derivative in absolute values above is a unimodular transform of \(d\) and a relation in the \(\gamma\)-frame, since \(\beta_j=\gamma_j+\sum_{i<j}(\beta_i\cdot\beta_j)\gamma_i\). Apply the same minor bound. Finally
\[
 \sum_i(L\cdot\gamma_i)\beta_i=(1-p_{l+1})L.
\]
The determinant \((-1)^{l+1}\) forces eigenvalue \(+1\) by orthogonal eigenvalue pairing. Its fixed vector gives a nonzero relation since the \(\gamma_i\) span. Rescale.

**CHECKED • Example.** In order \(e_1-e_2,e_1+e_2,e_3-e_4,e_3+e_4,e_1-e_3\), the relation \((1,1,-1,-1,-2)\) converts \((1/2,1/2,1/2,1/2,0)\) to \((1,1,0,0,-1)\) over endpoint \(e_1+e_3\).

## Limits

**PROVED.** Moving along \(m^0+s d\) fixes the endpoint. Admissibility also needs ordered times and nonnegative gaps. At a collision the potential gives one time per root line. For adjacent nonorthogonal roots in an \(A_2\) diamond the time for the sum lies between the two simple times by monotonicity. Changing route at an inversion decreases the time list lexicographically. **ARGUED.** This is a continuation mechanism once a feasible local modification has been proved. I did not audit every simultaneous-switch modification in §4. No conclusion about a prescribed positive cone follows from the lattice lemma alone.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, no direct use for SU(2)).** In type D a local flux rerouting might preserve a charge constraint. Test triangle inequalities and amplitudes on the two endpoints of the line. Integer feasibility supplies no bound on their relative weights.
- **ARGUED • Simply laced tensor saturation in exceptional types (2026-12-22, exploratory).** Check maximal minors before using a half step. An odd prime in a relevant lattice index invalidates a purely parity-based repair.
