---
name: Eliminating singular drift by two pole comparisons
does: Weak spatial averages on a common clock identify a bracket and rule out singular drift before a sharper expansion is available.
use_when: A stochastic field is known only in the interior and estimates at the tip are valid almost everywhere in a smaller measure.
kind: rigidity
field: Stochastic Loewner evolution
status: proved
checked: Codex, checked both coefficient comparisons and the error powers separately
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Thermal-FK-Ising-interfaces-and-massive-SLE-October-5-2026/paper.pdf §5 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Thermal-FK-Ising-interfaces-and-massive-SLE-October-5-2026/build/sections/calculus.tex#L898
found: 2026-12-22
---

## Statement

**PROVED** (last identification step). Let a continuous semimartingale \(W=M+V\) have a positive dominating clock \(dL\), with \(dt=\tau dL,\ d[M]=|U|^2dL,\ dV=\nu dL\) and \(U\) a real Hilbert vector. At almost every clock time suppose on \(B_s=B(is,s/4)\), as \(s\downarrow0\), a complex scalar \(F\) and complexified Hilbert vector \(A\) satisfy
\[
 F^2=(\pi z)^{-1}+o_\infty(s^{-1}),\quad
 2FA=U/(\pi z^2)+o_2(s^{-3/2}),\quad
 A\cdot A=\frac{|U|^2-4\tau}{\pi z^3}
 +\frac{\nu/\pi-2C\tau}{z^2}+o_1(s^{-2}).
\]
Norms are area averages to the indicated power, with \(o_\infty\) uniform. The dot product is bilinear. Set \(C\tau=0\) at \(\tau=0\). At \(dt\)-almost every time further assume \(F^2=(\pi z)^{-1}+C+o_\infty(1)\) and mixed error \(o_2(s^{-1})\). Then
\[
 d[M]=(16/3)dt,\qquad dV=(2\pi/3)C\,dt.
\]

## Why it works

**CHECKED.** Divide the bilinear square of the mixed expansion by \(4F^2\). The reciprocal costs \(O(s)\), so the leading coefficient gives \(|U|^2/4=|U|^2-4\tau\). To compare terms of order \(s^{-k}\), rescale \(z=s\zeta\), multiply by \(s^k\) and test against a smooth function pairing nontrivially with \(\zeta^{-k}\). If \(\tau=0\), then \(U=0\). The squared weak error alone is now \(o_1(s^{-2})\) after division, forcing \(\nu=0\). Only where \(\tau>0\) use \(1/F^2=\pi z-\pi^2 C z^2+o(s^2)\). The quadratic term gives \(\nu/\pi-2C\tau=-|U|^2 C/4\).

## Limits

The common clock, simultaneous spatial versions and three expansions are essential. The paper obtains them by differentiating Green potentials in physical coordinates and controlling swallowed points, then changing charts. I did not verify those stochastic interchanges. A cubic comparison alone allows singular finite variation.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** No corresponding fermionic martingale or pair of singular coefficients is available here. A formal expansion only at ordinary times misses precisely the exceptional measure being tested.
- **ARGUED · Near-critical interface identification (2026-12-22), untested.** For other massive deformations first check whether the mixed error after the leading coefficient vanishes is strong enough to eliminate the next pole.
