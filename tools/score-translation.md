---
name: Score moments from an upper curvature bound
does: Controls the mean norm of a Gibbs score under an arbitrary entropy tilt using only an upper quadratic model.
use_when: The Hessian can be very negative and only one-sided smoothness survives.
kind: concentration
field: Probability and variational inference
status: proved
checked: CHECKED by Codex via translations and Gaussian mixing, also for a projected score on a compact group. Particle dynamics not audited.
source: https://arxiv.org/pdf/2612.41400 Appendix, pp. 25–29, Lemmas 8–10, (19)–(26)
found: 2026-12-26
---

## Statement

PROVED (Lemma 10). Suppose \(d\ge1\), \(f:\mathbb R^d\to\mathbb R\) differentiable, \(0<Z=\int e^{-f}dx<\infty\), and for all \(x,h\)
\[
 f(x+h)\le f(x)+\nabla f(x)\cdot h + b|h|^2/2,\qquad b>0.
\]
For \(Q=Z^{-1}e^{-f}dx\) and any probability \(P\) with \(K=D(P\|Q)<\infty\),
\[
 E_P|\nabla f|\le\sqrt{bd}+\sqrt{2bK}.
\]

CHECKED extension. Let \(m\) instead be a reference measure and \(T_h\) a jointly measurable family preserving it for \(h\in\mathbb R^k,\ k\ge1\). Replace the left side of the quadratic model by \(f(T_hx)\), the gradient by a measurable \(k\)-vector \(s(x)\), and use \(Q=e^{-f}m/Z\). Then
\[
 E_Q e^{t|s|^2/b}\le(1-2t)^{-k/2}\quad (0<t<1/2),\qquad
 (E_P|s|^2)^{1/2}\le \sqrt{bk}+\sqrt{2bK}.
\]

## Why it works

PROVED. The authors step downhill by \(\eta\nabla f\) for \(0<\eta<1/b\). The inverse expands distances by at most \((1-b\eta)^{-1}\) since the two upper models added in opposite directions bound the gradient increment from above in the displacement direction. The potential drops by at least \((\eta-b\eta^2/2)|\nabla f|^2\). Balancing the resulting volume cost against this drop bounds the exponential moment.

CHECKED, independent derivation. Integrate the translated lower bound on \(e^{-f(T_h x)}\). Invariance gives \(E_Q e^{-h\cdot s}\le e^{b|h|^2/2}\). Average over \(h\sim N(0,2tI_k/b)\) and use Tonelli to get the displayed square moment. Jensen with the density ratio gives
\(t E_P|s|^2/b\le K-(k/2)\log(1-2t)\)
(first truncate). For \(r=\sqrt{2K/k}>0\) take \(2t=r/(1+r)\) and use \(\log(1+r)\le r\). At \(K=0\) let \(t\downarrow0\).

## Limits

No lower curvature or mixing follows. Fixed translations avoid a state-dependent Jacobian. A field of directions chosen from the moved variables needs a new invariance proof. A real Gaussian of precision \(b\) saturates the square exponential estimate.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED finite-volume application. On a four-dimensional periodic SU(2) Wilson lattice of side at least three with \(f=\beta\sum_p(1-\operatorname{ReTr}U_p/2)\) and \(\beta>0\), use left multiplication on each link by \(\exp(i h_e\cdot\sigma)\) with Pauli matrices \(\sigma\). Take any fixed isometric embedding of \(k\) parameters into the real link coordinates \(h_e\). Product Haar is preserved. Along the path scaled by \(t\), each differentiated link costs \(|h_e|\) in operator norm even for inverse links. A plaquette's second derivative costs at most \(\beta(\sum_{e\in p}|h_e|)^2\) since normalized trace is bounded by operator norm. Four factors and six incident plaquettes give \(b=24\beta\) by Cauchy–Schwarz and Taylor's formula. This also holds conditional on frozen links for directions on the others.
- ARGUED — Use a fixed number of normalized coarse directions, paying entropy only for the observed perturbation. The raw estimate fails as a gap test. It grows as \(\sqrt\beta\) and works unchanged for U(1). The [moment ratio test](score-mismatch.md) uses the same translation bound to disprove one bounded-error replacement. A further test is whether gauge-covariant directions with a controlled Jacobian allow cancellation *before* taking absolute values in the difference of the two tori. Open.
