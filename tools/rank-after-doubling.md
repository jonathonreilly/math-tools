---
name: A sharp finite rank test after time doubling
does: Reduce a small excited trace to one sum of leading eigenvalues using a rough purity bound one half-period earlier.
use_when: Spectral multiplicities grow under refinement but a shorter-time pressure estimate is uniform.
kind: decay-and-gaps
field: Spectral theory and lattice statistical mechanics
status: conditional
checked: CHECKED by Codex by a tail split and a matching family of spectra. Lean verifies the ordered-ring inequalities and the four-axis budget.
source: Derived here. Inspiration only from https://arxiv.org/abs/2612.39963 §6 proof of Proposition 1.2 p. 22 and https://github.com/david44hello/paper_3d-ising-ordered-phase-mass-gap/blob/b81e481f44bcdc27baa104565f934244045b46ac/paper/3d_ising_ordered_phase_mass_gap_v3.pdf Appendix C.2 pp. 50–51
found: 2026-12-26
---

## Statement

CHECKED by hand. Let \(A\ne0\) be positive semidefinite self-adjoint and trace class. Order \(x_j=\lambda_j(A)/\|A\|\) decreasingly, with multiplicity, padding by zeros. Suppose
\[
 h=\log\frac{(\operatorname{Tr} A)^2}{\operatorname{Tr} A^2}\le B.
\]
For \(0<\eta<\varepsilon\) take an integer \(k\ge e^B(1+\varepsilon)/(4(\varepsilon-\eta))\). Then
\[
 L=\sum_{j=2}^{k}x_j^2\le\eta
 \quad\Longrightarrow\quad
 Y=\sum_{j\ge2}x_j^2\le\varepsilon,\qquad
 \log\frac{(\operatorname{Tr} A^2)^2}{\operatorname{Tr} A^4}\le 2\varepsilon .
\]
For \(\eta=\varepsilon/2\) the coefficient of \(e^B\) is asymptotically best possible given only these two inputs.

## Why it works

CHECKED. Write \(u=\sum_{j\le k}x_j,\ v=\sum_{j>k}x_j,\ r=x_{k+1},\ t=Y-L\). Then \(kr\le u,\ t\le rv\). Hence
\[
 4kt\le4uv\le(u+v)^2\le e^B(1+Y).
\]
This uses the mass on both sides of the cut, saving a factor four over summing the pointwise bound \(x_j\le(u+v)/j\) after squaring. Substitute \(Y=L+t\) and solve the linear inequality. The last log is at most \(2\log(1+Y)\) since \(x_1=1\).

CHECKED. To test the leading sum without a chosen vacuum vector, on the antisymmetric \(k\)-fold tensor space put \(H_k=\sum_{\ell=1}^k(A^2)_\ell\), the restriction of the sum of one-slot actions. Pad the space by a null summand if needed. Wedges of distinct eigenvectors diagonalize this sum, so \(\|H_k\|=\|A\|^2(1+L)\). Equivalently, for each \(w\) in a dense set require a finite \(C_w\) with
\[
 \langle w,H_k^q w\rangle\le C_w(1+\eta)^q\operatorname{Tr} A^{2q}
 \quad(q=1,2,\ldots).
\]
Indeed \(\|A\|^{2q}\le\operatorname{Tr} A^{2q}\le\|A\|^{2q-2}\operatorname{Tr} A^2\). Any spectral mass above the desired bound eventually contradicts the inequality. The constants may depend on the mesh if powers go to infinity at each mesh first. This is a sum on antisymmetric tensors. The tensor product alone measures a product of eigenvalues.

## Limits

CHECKED. Take one weight 1 and \(N\) copies of \(\sqrt{y/N}\), for fixed \(y>\varepsilon\) and large \(N\). At \(B=h\), \(e^B=(1+\sqrt{Ny})^2/(1+y)\). For \(k=\lceil c e^B\rceil\) with \(cy/(1+y)<1\), the tested sum tends to \(cy^2/(1+y)\). If \(c<(1+\varepsilon)/(4(\varepsilon-\eta))\) and \(\eta=\varepsilon/2\), choose \(y\) just above \(\varepsilon\). Then \(L<\eta\) eventually despite \(Y>\varepsilon\). The sharpness claim concerns this half-budget split. With no short-time bound, even \(x_2\to0\) allows \(Y=1\) by taking \(y=1\).

The test is finite in rank, with a potentially enormous cost. Controlling finitely many preselected observables does not control the supremum over all rank-\(k\) subspaces. No rank bound follows for the original operator.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED implication, ARGUED input open. For a common positive rectangular transfer representation invariant under axis permutations, fix \(d\) with \(16\log Z(d^4)-\log Z((2d)^4)\le S\), where \(d^4\) denotes four sides of length \(d\). Take \(D=2d,\ \varepsilon=1/3000,\ \eta=1/6000\). At stage \(i=0,1,2,3\) fix \(i\) spatial sides \(2D\), the others \(D\), and use \(A=T_i^d\). Let \(h_i\) be the short log above and \(p_i\) the log at twice that time. Then \(h_0\le S\) by doubling the time axis last and using nonnegativity of every earlier cost. Also \(h_{i+1}\le 2h_i+p_i\). To see this, on the two varying axes write \(f(a,b)=\log Z(a,b)\), keeping the other two fixed. The difference \(2h_i+p_i-h_{i+1}=2[2f(d,D)-f(d,2D)]\) is nonnegative by spatial transfer.
- Consequently use \(B_i=2^i S+2(2^i-1)\varepsilon\), \(k_i=\lceil3001e^{B_i}/2\rceil\). If all four leading sums pass, induction gives \(h_i\le B_i,\ p_i\le2\varepsilon\), and the desired defect at \(D\) is \(8p_0+4p_1+2p_2+p_3\le1/100\). One short bound suffices. No second bound at the target size is assumed.
- Quick rejection. For any \(m\le k_i\) orthonormal physical trial vectors, a sum of their \(A^2\) expectations above \((1+\eta)\|A\|^2\) disproves the test by the eigenvalue sum principle. An upper bound on \(\|A\|\) suffices for rejection. An argument with an extra loss exponential in \(q\) must include it in the threshold. The algebra also holds for U(1). The necessary group-specific estimate remains open.
