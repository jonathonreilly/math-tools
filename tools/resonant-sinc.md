---
name: Buffered sinc division and first parameter jets
does: Divide a finite Fourier truncation through rational resonances while recovering half a slanted strip per division.
use_when: A Newton equation contains two centered differences with an intervening variable coefficient.
kind: algebraic
field: Analytic dynamics
status: proved
checked: Author of this entry checked the interpolation, strip exponents and differentiated resonant identity by hand.
source: §3 domains https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/03-joint.tex#L174-L200 | §3 Fourier division https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/03-joint.tex#L436-L537 | §3 two divisions https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/03-joint.tex#L539-L654
found: 2026-12-22
---

## Statement

**PROVED.** Fix \(0<d<\min(1,s/2)\), \(0<\delta<d/100\), \(\nu=1/2\) or \(1\), \(N\ge1\) integral. Write \(D_j^\nu=\{|t|<d-j\delta,\ |\Im y|<s-j\delta-\nu|\Im t|\}\). Use fixed nonnegative integer buffers \(a\ge j_0,\ b\ge j_0+1,\ J>\max(a,j_0,b+1)\) with \(J\delta<d\). Let \(F\) be holomorphic, \(2\pi\)-periodic and mean zero in \(y\), bounded by \(M\) on \(D_{j_0}^\nu\). For \(1\le|n|\le N\), suppose \(|F_n(t_j)|\le\eta e^{-|n|(s-a\delta)}\) at \(t_j=2\pi j/n,\ 0<|t_j|<d-b\delta\), where \(F_n\) are Fourier coefficients in \(y\). Put
\[
 d_n(t)=2i\sin(nt/2)/t,\quad
 R_n(t)=\sum_j F_n(t_j)\,\mathrm{sinc}(n(t-t_j)/2),\qquad H_n=(F_n-R_n)/d_n
\]
using exactly the indicated roots, \(\mathrm{sinc}(x)=\sin x/x\), \(d_n(0)=in\), and \(H_n=0\) on other modes. With \(\partial\) the multiplier \(d_n\), there is a fixed polynomial bound \(P=C(1+N+\delta^{-1})^B\), independent of \(F,M,\eta\), such that
\[
 \|H\|_{D_J^{\nu-1/2}}\le P(M+\eta),\qquad
 \|\partial H-F\|_{D_J^\nu}\le P(\eta+Me^{-N\delta}).
\]
Norms are suprema. Real symmetry and evenness in \(t\) are preserved.

## Why it works

**CHECKED.** Distinct root differences give sinc zeros. Near each root the quotient is removable. Off disks of radius \(c\min(1/|n|,\delta)\), \(|\sin(x+iy)|^2=\sin^2x+\sinh^2y\) gives inverse decay \(Pe^{-|n\Im t|/2}\), cancelling the growth of the interpolant. Maximum modulus on the disks costs only a constant in that exponential weight. The buffers ensure their centers were included. Summation loses a geometric factor, and omitted modes gain \(e^{-N\delta}\).

**PROVED.** For a second division, compare the first quotient \(h\) for \(-E\) to a rational correction \(g=a_*\partial w\), with \(a_*\) a variable coefficient close to a nonzero constant. Use \(d_n(h_n-g_n)=-(E+\partial g)_n-R_n\). At a simple resonance the value alone tells nothing about \(h_n-g_n\). Its first parameter jet gives this difference after division by \(d_n'\), of magnitude \(|n/t_j|\). With both errors quadratic, adjusting the constant of \(h\) to make \(a_*^{-1}(h+\mathrm{constant})\) mean zero gives a second right side close to \(\partial w\), hence small at its resonances.

## Limits

**ARGUED.** The jet compatibility is an additional geometric input, not a consequence of small residual values. For \(F_n=d_n\) the first quotient is one at every resonance. The paper obtains the jets by closing stationary chains. I did not verify all Newton convergence constants.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct use seen. The divisors are from scalar translations. Test whether a proposed gauge direction has the same equally spaced simple zeros and compatible parameter jets before using this bound.
- ARGUED · Birkhoff rigidity for rational families — check whether the available periodic data control first jets when a filled collar is absent. Open as a transfer.
