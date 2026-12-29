---
name: An integer winding test beyond polynomial moments
does: Distinguishes measures of closed level curves from formal solutions of all holomorphic moment equations.
use_when: A complex weighted level measure is a pushforward of a tangential derivative.
kind: rigidity
field: Geometric analysis
status: proved
checked: CHECKED by Codex — orientation, band argument and fractional counterexample by hand
source: https://hexagonmath.org/2612.09710v1 §3 A complex measure on each level and §9
found: 2026-12-28
---

## Statement

PROVED in the filling construction. CHECKED formulation. Let $M$ be a compact smooth oriented Riemannian surface with boundary, $r:M\to[0,1]$ Lipschitz with boundary values in $\{0,1\}$, $Z$ complex locally Lipschitz on $0<r<1$. For almost every $0<s<1$ use the tangent $T$ obtained by rotating $\nabla r/|\nabla r|$ through $+\pi/2$ and put $\omega_s=Z_\#(is\,dZ(T)\,d\mathcal H^1|_{r=s})$. Ignore the critical set. Then
$$\int z^j d\omega_s=0\quad(j\ge0),\qquad
(2\pi s)^{-1}\int (w-z)^{-1}d\omega_s(z)\in\mathbb Z$$
off its support. Connected complement forces the zero measure.

## Why it works

CHECKED. Coarea converts band tests into integrals of $dr\wedge dZ$. Holomorphic polynomials have primitives, so Stokes kills their moments with arbitrary compactly supported radial weights. For $w$ avoided on a closed band, a zero-integral radial test has a compactly supported primitive there. The weighted Cauchy integral is therefore constant almost everywhere after dividing by $s$. Smooth approximation uniformly and in $W^{1,2}$ preserves that integral in the limit by $L^1$ convergence of wedge products. At regular smooth levels it is $(2\pi i)^{-1}\oint d(Z-w)/(Z-w)$, an integer. Use rational bands and rational $w$ first. The level image has finite length almost everywhere, so continuity extends the integer test throughout the complement of the support. The transform vanishes at infinity and its distributional $\bar\partial$ equals $\pi\omega_s$ before normalization. This proves the connected-complement claim.

## Limits

CHECKED. Half the measure of a single circular traversal passes every polynomial test and fails the winding test. Integer winding is necessary, with no sufficiency claim. The area certificate uses only low moments and was not replayed.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — No direct use. A level of a generic Wilson action is high dimensional and has no supplied complex map producing this one-current.
- Gromov's filling area conjecture (2026-12-28). ARGUED, open. Reject optimizing measures with fractional circulation and test compatibility across adjacent levels.
