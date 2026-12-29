---
name: Gaussian sampling on one characteristic branch
does: Recovers independent wave coefficients from polynomially bounded combined tests on a single null branch.
use_when: A causal ambiguity is a finite sum of derivatives of the massless commutator with unknown boundary coefficients.
kind: local-to-global
field: Microlocal analysis
status: proved
checked: CHECKED by Codex for shell scaling, sample rank and inverse power loss. The analytic contour estimates and cited hyperfunction criterion are not reverified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Scale-and-conformal-symmetry-in-four-dimensional-operational-quantum-field-theory-September-26-2026/main.pdf §8, causal ambiguity and coefficient distributions
found: 2026-12-28
---

## Statement

PROVED. Let \(\Delta_0\) in four real variables have Fourier transform a nonzero constant times \(\operatorname{sgn}(p^0)\delta(p^2)\) for the Minkowski quadratic form. Use inverse waves \(e^{ir\cdot p}\) in dual coordinates. Let \(P_1,\ldots,P_m\) be homogeneous polynomials of degrees \(d_j\), linearly independent modulo \(p^2\). Take \(\chi\) smooth compactly supported and equal to one near zero. There exist \(m\) nonzero null covectors \(k_a\) in any radially open patch of either branch for which
\[
 M_{aj}(\Lambda)=
 \langle P_j(\partial)\Delta_0,\chi(r)e^{-i\Lambda r\cdot k_a-\Lambda|r|^2/2}\rangle,\quad
 M_{aj}(\Lambda)\Lambda^{3/2-d_j}\longrightarrow c(k_a)P_j(ik_a)
\]
has invertible limiting scaled matrix, each \(c(k_a)\ne0\). The Gaussian norm is Euclidean. If the combinations \(\sum_j M_{aj}(\Lambda)u_j(\Lambda)\) are uniformly \(O(\Lambda^N)\), then \(u_j=O(\Lambda^{N+3/2-d_j})\) as \(\Lambda\to\infty\).

## Why it works

CHECKED. Write \(p=\Lambda k_a+\sqrt\Lambda q\). Volume gives \(\Lambda^2\), Fourier transformation of the Gaussian \(\Lambda^{-2}\), and restriction to the shell \(\Lambda^{-3/2}\) since \(k_a^2=0\). The surviving Gaussian integral on the tangent hyperplane has one sign. The tip and the opposite branch are exponentially far in the rescaled variables. The smooth cutoff error is exponentially small by temperedness. A polynomial vanishing on an open branch patch is divisible by the irreducible cone quadratic. Choose rows of full rank and invert after column normalization.

In §8 a causal homogeneous wave is supported in the double cone, so its time-zero data are supported at the origin. That gives the finite derivative list. The forbidden branch permits a relative contour shift with strictly negative phase. Subtracting an already tempered comparison leaves polynomial bounds on the combined Gaussian tests of the remaining variables. CITED. A local polynomial bound for the Gaussian transform of a compact analytic-functional representative at all nearby real centers and all directions on a fixed nonzero frequency sphere implies a distribution boundary.

## Limits

The estimate concerns local coefficient regularity. Global temperateness requires another argument. A fixed-radius sphere of null samples can introduce relations between degrees. Holomorphy alone gives no polynomial bound. An almost-analytic cutoff on a distributional face requires a finite inverse-height estimate.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open for field reconstruction. First isolate an actual finite constant-coefficient wave ambiguity for a mixed product. An interacting source with uncontrolled spectrum or a nonlocal remainder fails the test. This gives no infrared gap by itself.
