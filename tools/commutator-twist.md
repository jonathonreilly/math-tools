---
name: Fourth variation for a noncommuting twist
does: Convert a family of pure gradients into a bound on the curvature of a boundary twist.
use_when: Two local symmetry generators have a nonzero bracket and an entire frequency shell can test one response.
kind: bound
field: Classical spin systems
status: proved
checked: CHECKED by hand here — pairing signs, local derivative budget, both shell sums and curvature integration.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exponential-decay-in-two-dimensional-classical-On-models-September-23-2026/paper.pdf §§2–3, fourth-order rotation inequality and multiscale family
found: 2026-12-22
---

## Statement

**PROVED.** Orient a finite graph once. Put unit three-vectors at vertices with any prescribed values on \(P\), Haar probability on the other spheres and density proportional to \(\exp\sum b_e s_x^Ts_y\), \(0\le b_e\le\beta<\infty\). Write \(W(A)=Z(A)/Z(0)\) after replacing \(s_y\) on edge \(xy\) by \(\exp(A_e)s_y\). Let \(a,b,c\) generate unit rotations about the three axes, \([a,b]=c\). Use complex bilinear extension of real derivatives at zero and counting norms. Set
\[
R(h,k)=-D^2W(hc,kc),\quad S(f,g)_{xy}=(f_xg_y-g_xf_y)/2.
\]
For any finite list \(f_i:V\to\mathbb C\) zero on \(P\), put \(u_i=df_i\) (head minus tail), \(T=\sum u_i u_i^*\), \(Q=\sum S(f_i,\bar f_i)\). Then
\[
R(Q,\bar Q)\le (6\beta^2+4\beta^{3/2}+\beta)\|T\|_{HS}^2+
\beta\sum_{ij}\min\{\|f_i\|_\infty^2\|u_j\|_2^2,\|f_j\|_\infty^2\|u_i\|_2^2\}.
\]
In any nearest-neighbor subgraph of \(N\le |x|_\infty\le2N\) in the square lattice, \(N\ge2\), pin exactly the two boundary layers to \(\exp(tc)e_1,e_1\) respectively. Then \(\min_t Z(t)/\max_t Z(t)\ge1-C_\beta/\log N\), even with edges deleted.

## Why it works

**CHECKED.** Gauge out \(dF\). The logarithm of \(e^{F_x}e^{F_y-F_x}e^{-F_y}\) starts at \([F_x,F_y]/2\). Its mixed term with two \(a\)'s and two \(b\)'s is invariant under both axial half turns, hence zero. With directions \(u_i a,\bar u_i b,\bar u_j a,u_j b\), only pairings 12|34 and 14|23 survive. The latter uses \(S(\bar f_j,\bar f_i)=-\overline{S(f_i,f_j)}\), so summing gives \(D^4W\) summed equal to \(-R(Q,\bar Q)+\sum R(S_{ij},\bar S_{ij})\), \(S_{ij}=S(f_i,f_j)\). Adding or subtracting \(d(f_if_j)/2\) in the latter forms gives the minimum by single-axis gauge invariance.

Write \(H\) for the exponent increment, \(X=DH\). Of 15 partitions in differentiating \(e^H\), four sum to the expected square modulus of \(\sum_i(X_1X_2+H_{12})\). Keep its sign. Every row of \(T\) is a pinned gradient \(v\), so \(W(tvg)=1\) for real gradients and a single generator \(g\) gives \(E|X(vg)|^2\le\beta\|v\|^2\) by real and imaginary parts. The other terms cost, in units of \(\|T\|_{HS}^2\), \(4\beta^2\) for Hessian times two currents, \(2\beta^2\) for two Hessians, \(4\beta^{3/2}\) for third derivatives times currents, and \(\beta\) for fourth derivatives. Here each local differentiated coefficient costs at most \(\beta\), and the squared diagonal sum is bounded by the full squared norm.

Choose smooth \(\Theta=1\) near the inner square, zero near and outside the outer square in scaled coordinates. For \(m=1,2\) take smooth annular \(\chi_m=1\) on \(\operatorname{supp}\partial_m\Theta\). Use
\[
 r^{-3/2}(\chi_m\pm\partial_m\Theta)(x/N)e^{2\pi i p\cdot x/(16N)}/2,
\quad r=|p|_\infty=1,\ldots,N,\quad \pm p_m>0.
\]
Opposite transverse frequencies cancel. The difference of profile squares is \(\partial_m\Theta\). Thus \(Q=-i\lambda\tilde h\) with \(\lambda=N\sum_{p_1>0,\,r\le N}r^{-3}\sin(\pi p_1/(8N))\ge\sum_{r\le N}1/(2r)\) by just the face \(p_1=r\). Centered differences give \(\|\tilde h-d\Theta(\cdot/N)\|_1=O(1/N)\). Shells \(s\le r\) cost \(O(rs\,r^{-3}s^{-1})\) for the minimum. For each profile the matrix with columns \(r^{1/2}u_p\) has bounded operator norm by Fourier orthogonality on side \(16N\) and the product rule (each multiplier costs \(O(1/N)\)). Sandwiching \(\operatorname{diag}(1/r)\) costs \(O(\sum r/r^2)\) in squared Hilbert–Schmidt norm. Both losses are logarithmic.

For \(h=d\Theta(\cdot/N)\), if \(R(h,h)>0\), the current second-moment bound \(E X(hc)^2\le\beta\|h\|_2^2\) follows directly from its sign. The error current costs at most \(\beta\|h-\tilde h\|_1\) pointwise. Hence \(-Z''/Z=R(h,h)\le C_\beta/\log N\) in either sign case. Integrate twice within distance \(\pi\) of a maximum, losing at most \(\pi^2/2\) times this bound.

## Limits

The derivative is of the ratio, not its logarithm. No positivity of \(R\) is needed. The family inequality is dimension free. The logarithm uses two-dimensional mode counting. Constants grow with \(\beta\). I did not verify a uniform physical scale or an extension to matrix-valued couplings.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Test a gauge-invariant boundary response of an SU(2) slab. First differentiate after all interior links are integrated. A pure gauge change that also preserves both boundary states gives exactly zero and measures nothing. A nonzero response still needs the row gradient identity and a two-dimensional set of tests without transverse volume cost. The bracket vanishes for U(1). A raw four-dimensional shell count already loses the logarithmic estimate above. The [Wilson calculation](../work/openai/b03/wilson.md) finds a signed fixed-background curvature and a positive fourth derivative of the conditional relative entropy.
- **ARGUED · Two-dimensional principal chiral models (2026-12-22), untested.** Try the same test on an embedded rank-one subgroup, then look for a replacement for the spin-specific crossing comparison.
