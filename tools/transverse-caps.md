---
name: A shared transverse frequency defeats angular separation
does: Build separated cap kernels with arbitrarily many vanishing moments whose pairing stays large.
use_when: A proposed small interaction uses only directions, moments and mean-zero boxes.
kind: counterexample
field: Harmonic analysis
status: proved
checked: Codex checked the harmonic moments, one-period test and localization by hand.
source: https://arxiv.org/pdf/2612.36484v1 Appendix B.3 pp. 24–25, Proposition B.3
found: 2026-12-28
---

## Statement

PROVED, with inessential positive scalar factors removed. For \(n\ge3\), any integer \(L\ge1\), any nonzero nonnegative \(\zeta\in C_c^\infty((1/2,2))\) and all \(0<\delta<1/8\), there are smooth real \(a_i\) supported in radius-\(\delta\) caps about \(e_n,e_2\), bounded by reciprocal cap measure and orthogonal to all polynomial restrictions of degree \(\le L\). Write \(K_i(x)=a_i(x/|x|)\zeta(|x|)|x|^{1-n}\). There exist a finite disjoint tiling of a bounded region by axis boxes \(P\) of side \(1/2\) along \(e_n\), \(\delta/2\) otherwise, \(b=\sum b_P\), each supported on \(P\), mean zero and \(\|b_P\|_1\le |P|\), and nonzero \(b'\in L^1\) with
\[
 |\int(K_1*b)(K_2*b')|\ge c(n,L,\zeta)\|b'\|_1,\qquad c>0.
\]
Complex inputs suffice. The time factor of the paper is common to both kernels with fixed positive squared integral.

## Why it works

CHECKED use tangent coordinates \(w\) on the unit ball at each pole \(p\), with first axis \(e_1\). Push forward a smooth radial bump times \(\Re(w_1+iw_2)^{L+1}\) by \(p\sqrt{1-\alpha^2\delta^2|w|^2}+\alpha\delta w\). Divide by a fixed constant for the cap bound. Angular orthogonality in the first two tangent variables kills degree \(\le L\), whereas the \(w_1^{L+1}\) moment is positive. At frequency \(2e_1/\delta\) the phase depends only on \(2\alpha r w_1\), identically at both poles. Taylor expansion gives a nonzero multiplier for small fixed \(\alpha>0\). Take the positive plane wave on boxes touching the ball of radius 6 and the opposite wave on the unit ball. Each box spans a period. On the support of the second convolution the first sees the whole wave, giving the multiplier product.

## Limits

In the plane the two poles have no common transverse direction. This is an \(L^1\) pairing obstruction, compatible with decay estimates in other norms. No uniformity in \(L\) is asserted.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED a warning for estimates using transverse momentum separation alone. No positive gap estimate seen.
