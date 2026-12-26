---
name: Identification of invariant limits by contracting convolution
does: Transfer convergence of varying reference measures to invariant probabilities whose smoothed densities have an integrability gain.
use_when: Singular invariant measures become absolutely continuous after averaging along stable leaves.
kind: comparison
field: Hyperbolic dynamics
status: proved
checked: Reader checked the moving-measure duality step and removal of smoothing. Geometric density identity and spectral gain not rederived.
source: https://arxiv.org/pdf/2612.40056v1 §7, Lemmas 7.1–7.3, pp. 33–35
found: 2026-12-26
---

## Statement

PROVED in the horospherical setting. CHECKED abstract version. Let X be locally compact second countable Hausdorff, with continuous flow F_t and continuous right action of a second countable locally compact group U. Suppose \(F_t(xu)=F_t(x)c_t(u)\) with \(c_t(u)\to e\) for each u as t→∞. Suppose positive Radon measures \(m_j\to m\) vaguely, and \((F_t)_*(g m)\to M\) vaguely for every probability density g with respect to m, with M a fixed probability. Let invariant probabilities ρ_j be tight, and probabilities κ_j on U converge in total variation to κ. If
\[
 \rho_j*\kappa_j=h_j m_j,\qquad \sup_j\|h_j\|_{L^r(m_j)}<\infty\quad(1<r<\infty),
\]
then ρ_j converge weakly to M. Here convolution is the law of xu under the product law.

## Why it works

CHECKED. At a weak limit ρ, replace κ_j by κ and use bounded convergence in u. For every compactly supported continuous f the limit of the smoothed integrals is bounded by \(C\|f\|_{L^{r/(r-1)}(m)}\) since the corresponding powers of |f| are compactly supported. Duality gives a probability density. Push forward by F_t. Mixing gives M while invariance gives the average of \(f(xc_t(u))\), tending to ρ(f). Tightness rules out missing mass. In the paper the smoothing density on \(\mathbb R^{d-1}\) is proportional to \((1+|u|^2)^{-s}\), s>(d−1)/2. The square of an eigenfunction becomes a single factor against the new reference, leaving r=p−1 from p>2.

## Limits

An L¹ bound alone allows approximate atoms. The contraction acts after moving the base point by the flow. No uniform continuity at infinity or quantitative mixing rate follows.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. For uniqueness of a limiting phase one would need stable directions and mixing against a reference measure. Pure gauge averaging leaves every gauge-invariant observable unchanged.
