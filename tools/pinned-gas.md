---
name: Cluster decay with Gaussian pins and inflated local integrals
does: Turns summably small integrated cluster bounds into exponential decay for two arbitrarily large insertions.
use_when: Bad regions delete variables or impose hard cutoffs, so pointwise smallness and differentiability of the factors fail.
kind: decay-and-gaps
field: Constructive field theory
status: proved
checked: Codex checked the density and factorial bounds, tree budgets and coefficient extraction by hand against the PDF and compared the Lean signature. No kernel replay.
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §2.2, Theorem D and Appendix A, pp. 7–9, 55–60. https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/lean/ShipMain.lean#L1352-L1382 and lines 2664–2675.
found: 2026-12-22
---

## Statement

**PROVED** (paper constants). On a finite cubic three-torus with four real labels per cube take symmetric precision $\mu I\le Q\le I$, $C=Q^{-1}$, $|C_{uv}|\le K e^{-\nu d_1(u,v)}$. Distances between labels use their cubes. All five parameters $\mu,K,\nu,\kappa,\eta$ are positive. Use periodic distances. Set
\[
 S_b=\sum_{z\in\mathbb Z^3}e^{-b|z|_1},\quad
 \tau=\min(1/4,\eta/4,\kappa/24),\quad
 C_1=\sup_{r\ge0}4(2r+1)^3 e^{-\nu r/8}.
\]
Choose integer $D\ge0$ so $4KS_{\nu/2}e^{-\nu D/2}\le\tau$ and $KC_1^2\tau^{-2}e^{-\nu D/4}\le1$. Put $m=\min(\nu/4,\kappa)$ and
\[
 \epsilon=\frac{\kappa}{8(e^{mD}(2D+1)^3+16S_{\nu/4})}.
\]

A finite set of ordinary pieces and two marks $a,b$ have nonempty cube supports $U_p$, nonnegative prices $w_p$, and optional sets of labels to pin to zero inside their supports. Mark supports are disjoint. Ordinary supports admit a connecting graph of total $d_\infty$ length $\le l_p$ (nonnegative integer, extra vertices allowed). Require
\[
 \sup_z\sum_{p\ {\rm ordinary},\ z\in U_p}
 w_p e^{\kappa(|U_p|+l_p)}\le\epsilon .
\]
For **every subset** form components by joining supports within $d_1\le D$. For each possible component $c$ let $W_c$ be all labels on its union, $H_c$ the union of its pins, and $g_c$ a fixed bounded measurable complex function of $W_c\setminus H_c$. Require for $1\le\lambda\le1+\eta$
\[
 \int |g_c|\,p_{\lambda C[W_c,W_c]}(x)\big|_{x_{H_c}=0}\,dx_{W_c\setminus H_c}
 \le\prod_{p\in c}w_p ,
\]
where $p_B$ is the normalized centered Gaussian density with covariance $B$. Keep its original normalizing constant when pinning.

For $B\subset\{a,b\}$ sum over all subsets of ordinary pieces with precisely marks $B$ adjoined. Each summand integrates $\prod_c g_c$ against $p_C$, setting the union of pins to zero and integrating the rest. Call the sum $Z_B$. Then $Z_\varnothing\ne0$ and at mark separation $g=d_\infty(U_a,U_b)$,
\[
 \left|\frac{Z_{ab}}{Z_\varnothing}-\frac{Z_a Z_b}{Z_\varnothing^2}\right|
 \le \epsilon^{-2} w_aw_b
 \exp\{5\kappa(|U_a|+|U_b|)/4-mg\}.
\]

## Why it works

**PROVED** Interpolate cross-covariances between components by the forest formula. Differentiate the Gaussian density before setting pins. The off-diagonal block row sums are at most $\tau$, and the block diagonal $C_0\ge I$. Cauchy differentiation on circles of radius $\tau$ costs $\alpha!\tau^{-|\alpha|} e^{3\tau|W|}$ against the product density inflated by $(1+\tau)/(1-\tau)$. This leaves discontinuous factors untouched.

**CHECKED** A tree using one label $k$ times reaches $k$ different opposite components. The $i$th closest opposite label has $i\le4(2d_i+1)^3\le C_1 e^{\nu d_i/8}$. Multiply over both ends and use the choice of $D$ to retain $e^{-\nu d/2}$ per bridge. Joining within components costs $e^{mD}$ per short edge. Charging lengths leaves the long-edge kernel $e^{-\nu d/4}$. With mark fugacity radii $\epsilon e^{-\kappa|U_i|}/w_i$, the site sum at most doubles. The two tree sums (rooted trees then hard-core expansion) fit because $12\tau+2(\kappa/4)\le\kappa$. A connected term containing both marks spans $g$. Extract their mixed coefficient in the logarithm. Zero prices follow by continuity from above.

## Limits

**CHECKED** The displayed Lean theorem gives a ratio estimate with existential constants. Nonvanishing here comes from the paper's hard-core argument. I did not audit the entire formal cluster library. A bound on each individual factor does not verify the component integral. A small extensive error in $\log Z$ still grows as volume. The mass scale is in the covariance input.

## Tried on

- **ARGUED · Pure SU(2) Yang–Mills (2026-12-22), open for fluctuations only.** Try on constrained high modes with rough exceptional regions. Recompute label counts and $S_b$ in four dimensions. Kill a proposed final-scale use immediately if a transverse low mode makes $\mu$ vanish or if inflated integrals lose a factor per fine site. There is no full-field gap from the constrained estimate.
- **ARGUED · Three-dimensional continuum nonabelian Higgs gap (2026-12-22), untested.** A fully broken model with a uniformly massive reference is a closer target. Test the pin price at a scalar zero first.
