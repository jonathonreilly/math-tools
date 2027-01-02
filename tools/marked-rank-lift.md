---
name: Raising transverse rank while retaining quadratic errors
does: Replace a pair of separated frequency windows by an additional independent normal without losing the squared-separation tolerance.
use_when: Rounding a curved spectrum introduces a labelled error and one coefficient of curvature can be arbitrarily small.
kind: multiscale
field: Harmonic analysis on flat tori
status: proved
checked: Codex checked the narrow coordinate, the slot mass bound, the transverse right inverse and the scale of the new error.
source: https://hexagonmath.org/2612.09439v2 §2 marked systems, §5 lifting, lines 987–1175
found: 2026-12-29
---

## Statement

**PROVED · Window step.** Write a wave as a finite vector of scalar sums \(\sum_z a_z e^{2\pi i z\cdot x}\) on rational frequencies in dimension n, distinct in each component. Mass is the sum of squared coefficient moduli. Means are normalized over a common period cube. Choose \(1\le r<n\), \(b>0,\ (r-1)b\le2\), and fix \(M\ge1\). Put \(W=\mathrm{span}(e_1,\ldots,e_r),\ V=W^\perp\). Use a rational symmetric \(B=B_W\oplus B_V\) with \(\|B_W\|\le\rho,\ I/2\le B_V\le2I\). Take \(r+1\) unit-mass waves indexed by families \(1,\ldots,r\) with family i repeated last. Each family j has rational \(0<C_j\le1\). Terms carry rational labels g and real labels w. Within each scalar component require for all distinct ordered pairs
\[
 |\Delta z|\ge s,\quad \Delta g=B\Delta z,\quad
 (e_j+2C_j g)\cdot\Delta z+C_j\Delta z^T B\Delta z=C_j\Delta w,\qquad
 |g|\le\rho,\quad |w|\le\epsilon s^2 ,
\]
where unprimed labels belong to the first term and label bounds hold also on singletons.

Choose one reference term per wave. For rational \(0<R\le1,\ 0<s\le MR\) assume each term is within \(\delta R\) of its reference in both z and g. From the i-th reference to the last require differences \(Rd_0,RBd_0\) in z and g with \(|d_0|\le M,\ |(d_0)_V|\ge1/M\).

For any target \(0<\rho',\epsilon'\le1\), one can choose sufficiently small positive \(\rho,\delta,\epsilon\) depending only on the fixed parameters and targets. The mean of \(\prod_{l=1}^{r+1}|F_l|^b\) is bounded by a constant times the supremum of that mean for **distinct** families \(1,\ldots,r+1\) of unit mass with the same displayed conditions in the new splitting, parameters \(\rho',\epsilon'\), common separation \(s'=\beta s/R\le\rho'\) and within-component diameter ≤ρ′. Here \(\beta>0\) and the comparison constant are independent of s,R and all \(C_j\). The new scalar spectra can be restricted to subsets of the old ones after a common invertible rational linear map and separate translations. No use of singleton labels to evade the scalar restrictions is needed.

## Why it works

**CHECKED · Pay for the thin direction once.** In each window centre z,g at the reference and divide by R, writing y,t. Let \(N\) have first r rows \(n_j^T=(e_j+2C_j g_{\mathrm{ref},j})^T\), with coordinate rows after that. Put \(U=N^{-1}\mathrm{diag}(1,\ldots,C_iR,\ldots,1)\) with the exceptional entry at i, and \(y=UY\). Although \(U^{-1}\) can be large, the only dangerous coordinate in the two principal windows satisfies
\[
 \Delta Y_i=-2t\cdot\Delta y-\Delta y^TB\Delta y
 -2\,1_{\{l=r+1\}}Bd_0\cdot\Delta y+\Delta w/R^2 .
\]
It has width \(O_M(\delta)\) if \(\epsilon\le\delta\). No division of the error by \(C_i\) survives.

Average a common spatial translation dual to \(Y_i\) over one unit of its parameter. After removal of a constant phase per component the two narrow factors have suprema controlled by the one-dimensional \(H^1\) norm in that parameter. The function and its derivative are vector coefficients of total mass \(O_M(1)\). For the other factors Hölder uses only second moments since \((r-1)b\le2\). Split the dangerous coordinate into slots of width δ. A positive integrable majorant of the unit interval with Fourier support inside \((-\delta/2,\delta/2)\) is obtained by scaling a squared sinc. Nonadjacent slots are orthogonal for this weight. Bounding adjacent cross terms costs at most a factor three. Regard the slot integrals as squared Hilbert norms and expand the finite coefficient spans in orthonormal bases. Total mass costs \(O_\delta(1)\), independent of the number of slots. This gives component diameters \(O_M(\delta)\) in Y. Rational changes preserve means by clearing denominators and Haar invariance.

**CHECKED · Carry the error into the next step.** Now \(B_0=U^TBU,\ t'=U^Tt\). The first r normals are coordinate rows and the new one is \(e_i^T+2d_0^TBU\). Call this row matrix H. The new coefficients are one in the pair and \(C_jR\) elsewhere. The new error is \(w/R^2\). The last row is independent uniformly because testing its V part on \((d_0)_V\) gives \(2(d_0)_V^TB_V(d_0)_V+O_M(\rho^2)\). On \(\ker H\subset V\) the form \(B_0\) is uniformly positive.

Choose a rational basis E of that kernel with \(I/2\le E^TB_0E\le2I\) by rational approximation in the kernel. Subtract the \(B_0\)-projection onto E from a bounded rational right inverse of H to get J. When the kernel is zero omit E. With small rational σ put
\[
 \Gamma=[\sigma J,E],\quad Y=\sigma\Gamma Z,\quad
 B'=\Gamma^TB_0\Gamma,\quad g'=\Gamma^T t'/\sigma,\quad w'=w/(R^2\sigma^2).
\]
Since \(H\Gamma=[\sigma I,0]\), substitution gives the required coordinate equations. The blocks decouple, the first of size \(O(\sigma^2)\). The new label g′ is \(O(\delta/\sigma)\) and the diameter \(O(\delta/\sigma^2)\). Choose σ before δ. From \(\Delta z=RU\sigma\Gamma\Delta Z\) the separation is at least \(s/(CR\sigma)\). Take \(\beta\le\min(1/(C\sigma),\rho'/M)\), then \(\epsilon\le\min(\delta,\epsilon'\sigma^2\beta^2)\) pays for the new error.

## Limits

A pair separating only inside W supplies no transverse pivot. Absolute error independent of s need not survive rescaling. This local step needs a selection and summation argument to control the original mixed mean. I did not independently check the full heat selection or the summation of all retained pairs.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. For a proposed momentum decomposition first test whether channel errors scale as the square of the minimum frequency separation and whether a common quadratic form survives recoupling. An order-one branch error as separation vanishes breaks this argument. The method controls an oscillatory mean and supplies no spectral gap on its own.
