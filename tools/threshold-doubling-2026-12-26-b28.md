---
name: Smoothed level counts below a two-particle threshold
does: Converts a comparison at successive widths into a count with the correct volume growth, including a signed log-trace comparison with boundary terms.
use_when: Transfer traces are accurate on a time interval and taking absolute values of the boundary corrections would lose the dimension.
kind: counting
field: Statistical mechanics
status: proved
checked: Codex checked weighted convolution, the polynomial approximation cost and the doubling matrix. Wall estimates are cited inputs.
source: https://doi.org/10.5281/zenodo.25646302 §3, Lemma 3.1 and Proposition 3.2, pp. 4–5. Related wall cancellation in https://doi.org/10.5281/zenodo.25646202 §3. Earlier comparison in https://arxiv.org/html/2612.28882v1 Proposition 4.2, (31)–(36)
found: 2026-12-27
---

## Statement

**CHECKED** The earlier one-axis comparison remains useful. For nondecreasing counts \(N_w(y)\) suppose \(N_{2w}(y)\le 2(1+\epsilon_w)N_w(y+b_w)\) whenever both arguments stay below a fixed threshold. Take \(w_i=2^iw_0\) and nonnegative shifts and errors with \(b=\sum_i b_{w_i}<\infty\), \(A=\sum_i\epsilon_{w_i}<\infty\). If \(y+b\) is below threshold, iteration starting at the largest width gives \(N_{w_j}(y)\le 2^j \exp(A) N_{w_0}(y+b)\). **CITED** The earlier planar application uses a heat filter and excludes two excited children. I checked this iteration alone for that version.

The following version keeps both signs of the boundary correction through the spectral cutoff.

**PROVED** Let \(R_i(h)=1+\int e^{-hE}d\nu_i\), with positive counting measures on \([\gamma,\infty)\), \(\gamma>0\), and \(D_i(h)=2\log R_i(h)-\log R_i(2h)\). For a fixed finite list of real coefficients \(a_i\), suppose at large integer width \(w\) there is an integer \(\ell\ge1\) of order at most \(\log w\) with \(R_i(\ell)-1\le1/2\), and
\[
\left|\sum_i a_iD_i(h)\right|\le Ce^{-cw}\quad (\ell\le h\le w,\ h\in\mathbb Z).
\]
Uniform parameters give, for every fixed \(f\in C_c^\infty((0,2\gamma))\) and \(N>0\),
\(\sum_i a_i\int f\,d\nu_i=O_{f,N}(w^{-N})\).

## Why it works

**CHECKED** In variation weighted by \(e^{-\ell E}\), \(L_i=\sum_{r\ge1}(-1)^{r+1}\nu_i^{*r}/r\) has norm at most \(\log 2\). The Laplace transform of \(2L_i-(E\mapsto2E)_*L_i\) is \(D_i\). Below \(2\gamma\) this signed measure equals \(2\nu_i\) exactly. Only now approximate \(x^{-\ell} f(-\log x)\) on \([0,1]\) by a shifted Chebyshev expansion of degree \(k=\lfloor\sqrt w\rfloor\). After \(r\) integrations by parts the uniform tail is \(O_r(w^A(1+\log w)^r k^{1-r})\), with \(A\) independent of \(r\). The monomial coefficient norm costs \(O(w^A 8^{k+1})\) by the three-term recurrence. Multiplying by \(x^\ell\) restores the weight. The transform error absorbs this cost.

**PROVED** For widths \(2w,w,w/2\), coefficients \(1,-3,2\) kill every affine function. Assume the comparison on each of two spatial axes, with the other side between \(w/2\) and \(2w\), and bounded initial counts. The array of smoothed counts on the two consecutive widths in each axis evolves by \(U\mapsto DUD^t+\text{error}\), \(D=\left(\begin{smallmatrix}3&-2\\1&0\end{smallmatrix}\right)\). Eigenvalues \(1,2\) give \(O(w^2)\) along doublings. Choose \(f\ge0\) equal to one on the target interval to bound actual counts.

## Limits

**CITED** The source uses a prior gap and short-time estimates with positive walls. At \(2\gamma\) convolutions enter. A moving sharp cutoff or a transform error merely polynomial in width is not covered.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), failed as a first gap bound. Test a level \(E=o(1/\log w)\) in physical units. Its single contribution violates the half-unit trace budget. Useful after independent separation, especially to keep spatial volume growth under control.
