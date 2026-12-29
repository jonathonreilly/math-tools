---
name: Charging a rare hit only at the coarsest scale
does: Bounds a stationary hitting probability by one coarse equilibrium probability and summable local smoothing errors.
use_when: Direct time discretization or a union over microscopic scales costs a divergent prefactor.
kind: multiscale
field: Reversible Markov dynamics
status: proved
checked: Codex checked the projection estimate, buffer deletion and killed-semigroup bound. Conditional Ising moments are not independently verified.
source: https://doi.org/10.5281/zenodo.25646259 §4, pp. 7–9, Lemma 4.1, (4.2)–(4.9)
found: 2026-12-27
---

## Statement

**PROVED** (abstracted ramp step). Let a finite reversible continuous-time chain start in equilibrium \(\mu\), with Dirichlet form \(\mathcal E\). Let \(B\subset\mathbb R\) be closed and \(F_0,\ldots,F_J=F\) be real functions. Choose \(b_j>0\) with \(5\sum_{j=1}^J b_j\le\epsilon/4\). Let \(f_0\) be the linear ramp in distance from \(F_0\) to \(B\), one through \(\epsilon/4\) and zero from \(\epsilon/2\). For \(j\ge1\), let \(f_j\) rise linearly from zero to one on \([4b_j,5b_j]\) in \(|F_j-F_{j-1}|\), constant outside. If \(\mu(f_j>0)\le p_j,\ \mathcal E(f_j)\le c_j p_j\), then
\[
\Pr_\mu(\exists s\le T:F(X_s)\in B)\le\sum_{j=0}^J (2+Tc_j)p_j .
\]
In particular if \(c_j\le C4^j/r^2,\ p_0\le\mu(F\in B^\epsilon)+Ce^{-a n^3}\), \(p_j\le C e^{-a n^3 2^{j\delta}}\) for \(j>0,\ a,\delta>0,\ n\ge1\), this is \(O((1+T/r^2)(\mu(F\in B^\epsilon)+e^{-a'n^3}))\) independently of \(J\), for \(0<a'<a\). Here \(B^\epsilon\) is the closed enlargement.

## Why it works

**CHECKED** A hit forces at least one ramp to equal one. For each ramp \(f\) kill on \(f=1\). Positivity bounds the survival probability below by the killed semigroup tested against \(1-f\) on both sides. Use \(e^{-Tx}\ge1-Tx\) and \(\mathcal E(1-f)=\mathcal E(f)\). Only \(p_0\) needs the equilibrium probability of the target.

**PROVED** The substantive construction is to smooth a box average with a sweep \(D\) of single-site conditional expectations, \(Q=D^*D\), using \(Dg_h(Q)\), \(g_h(x)=(1-T_h(2x-1))/(2h^2(1-x))\), \(T_h\) Chebyshev, \(g_h(1)=1\). For degree bound \(\Delta\), a projection resets its residual, and only later neighbors can increase it. Cauchy–Schwarz and the telescoping squared projection losses give \(\mathcal E(Dv)\le\Delta^2\langle v,(1-Q)v\rangle\) for rate-one heat baths. The sine formula gives \((1-x)g_h^2\le h^{-2}\) on \([0,1]\). Fixed-color sweeps keep propagation \(O(h)\).

**CHECKED** Clip the smoothed terms, then omit all terms meeting one box's buffer before deciding if its update can move a ramp. If the omitted total is below a quarter of the ramp width, the enlarged activity event is measurable outside that buffer. A uniform conditional energy bound now multiplies its probability. This is the step that retains \(p_j\) in the energy bound.

## Limits

**CITED** The paper needs weighted conditional moments and a scaling exponent strictly below \(3/2\) to make clipping and the buffer deletion work in dimension three. Stationarity is essential here.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct physical gap use. Stochastic update time differs from Euclidean transfer time. Test for a proven comparison of the two generators before using this for a spectral claim.
