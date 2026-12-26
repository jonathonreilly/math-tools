---
name: Nested residue kernels for joint determinant tails
does: A codimension count of slow modes absorbs a quadratic exponential loss when several integration variables escape together.
use_when: Entrywise decay fails at large fixed minor size and the two ends need different column bases.
kind: bound
field: Six-vertex row determinants
status: proved
checked: Codex, checked the pole count, layer integral, basis dimensions and decay surplus
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026.pdf §3 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026/build/sections/03-thermodynamic-kernels.tex#L770
found: 2026-12-22
---

## Statement

**PROVED** (determinant step). Fix \(k\) and a row \(W(p)\) acting linearly on \(\mathbb C^k\), \(p\) real or restricted to a node set. For each sign separately assume nested subspaces \(F_1\supseteq\cdots\supseteq F_k\), \(\operatorname{codim}F_j\le j-1\), and increasing rates \(\beta_j>2j-2\) with
\[
 |W(p)c|\le C_j e^{-\beta_j|p|}\|c\|_2\quad(c\in F_j,\ p\text{ on that side}).
\]
Use common lower rates if they differ between sides. With \(\epsilon=\min_j(\beta_j-2j+2)>0\),
\[
 e^{(k-1)\sum_i|p_i|-\sum_{i<j}|p_i-p_j|}
 |\det(W(p_i))_{i=1}^k|\le C_k e^{-\epsilon\sum_i|p_i|}.
\]
Uniform total variation per unit interval of each integrating measure then gives an exponential tail for \(\max |p_i|\).

## Why it works

**CHECKED.** The exponent in front is the integral over \(t>0\) of \(n_+(n_+-1)+n_-(n_--1)\), where \(n_\pm=\#\{i:\pm p_i>t\}\). Expand by row sign first. For each resulting \(r\)-column coordinate space the intersections have dimensions at least \(r-j+1\). Choose orthonormal column vectors backwards from \(j=r\) to one. The least decay pairs the largest absolute argument with the smallest rate. The first \(n\) rates sum to at least \(n(n-1)+n\epsilon\). Integrating this at each end proves the claim.

**PROVED** in the source by shifting a Fourier contour. Subtract slow exponential polynomials globally so convolution preserves their finite-dimensional span. Solve the faster weighted equation **before** requiring the subtracted residues to cancel. The discrepancy maps into that span, so only its rank matters. Weighted uniqueness identifies its kernel with the space of solutions of that decay, giving nesting. At rates below \(2j-1\) the two lists \((2k-1)/\eta,2k/(1-\eta)\) for \(k\ge1,\ 0<\eta<1\) contribute at most \(j-1\) poles combined, counting multiplicity. Indeed if both counts are positive add \(2n_1-1<\eta(2j-1)\) and \(2n_2<(1-\eta)(2j-1)\). If one vanishes the nonzero count is individually at most \(j-1\).

## Limits

The constants depend on minor size and the source needs uniform weighted inverses in its dense region and a separate estimate for restoring the sparse end. I did not verify the finite Bethe formulas or those inverse estimates in full. Truncating the residue functions to a half-line can destroy finite rank under translation.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** A determinant expansion with a bound on the dimension of slow tail directions would be needed. Test two coinciding large representation labels first. A character expansion without alternating minors gives no basis-change saving.
