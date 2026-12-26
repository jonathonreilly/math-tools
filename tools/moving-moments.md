---
name: Alternating minors for moving spectral mixtures
does: Match three nonlinear observables exactly while separating a fourth at order four and transport at order one.
use_when: An isolated moving atom drags a positive tail and normalization constraints with it.
kind: counterexample
field: Scattering amplitudes and inverse problems
status: proved
checked: CHECKED the minors, sign pattern and separating test by hand. A separate integer-multiplicity trace example is kernel-checked in this scan.
source: https://hexagonmath.org/2612.08105v1 §§5–6 on calibration and moment matching, Appendix B on determinants
found: 2026-12-26
---

## Statement

PROVED in the source for calibrated towers. CHECKED abstract version. Let \(x\mapsto\nu_x\) be probability measures on the line of finite first moment near \(x_0\). Suppose in a fixed open neighborhood of \(x_0\) each has just the atom at \(x\), of mass at least \(\eta>0\). Let \(f_j(x)=\int g_j\,d\nu_x\) be \(C^5\) there for \(1\le j\le4\), all integrals finite. Set \(f_0=1\) and \(W_m=\det(f_j^{(i)}(x_0)/i!)_{0\le i,j\le m}\). Suppose \(W_3,W_4>0\).

For all sufficiently small \(h>0\), mixtures on offsets \(h(-\sqrt2,0,\sqrt2)\) and \(h(-1,1)\) respectively have identical expectations for \(g_1,g_2,g_3\), fourth difference \(h^4W_4/W_3+O(h^5)\), and \(W_1\) transport distance at least \(\eta h/4\) (here \(W_1\) denotes Wasserstein distance). Every fixed observable with \(C^4\) response differs by \(O(h^4)\). Adding the same background with moving fraction \(\gamma\in(0,1]\) multiplies the bounds and differences by \(\gamma\).

## Why it works

Build the four-row evaluation matrix at the five sorted offsets \(r_i\), starting at \(i=0\). Use \((-1)^i\) times the minor deleting column \(i\). Expansion along a duplicate row annihilates all four rows. Divided differences give each unsigned minor as \(h^6 W_3\) times the corresponding Vandermonde plus \(O(h^7)\). Normalize the two signs separately by their common mass. The limiting weights are \(1/4,1/2,1/4\) versus \(1/2,1/2\), from inverse derivatives of \(r(r^2-1)(r^2-2)\). The appended determinant has order ten, giving the stated quotient. The 1-Lipschitz tent \((h-|x-x_0|)_+\) sees only the middle atom.

In the paper a fixed second tower balances a varying contact term after normalization, using a convex weight chosen to keep its mean at 3. The functions in the minors include every pole.

## Limits

If the jet determinants vanish or other moving mass enters the tent, the conclusion needs a new proof. The paper allows a changed massive state space. I did not verify its all-channel positivity, contour estimates or interval determinants. The obstruction concerns a fixed finite list, with constants depending on that list.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED. The related finite-difference test in [the scan](../coverage/2026-12-26.md) defeats recovery of a uniform gap from three early traces and positivity alone. It does not defeat a small full pressure defect. Test any proposed finite-data shortcut on those two spectra first.
- Truncated spectral reconstruction · ARGUED. Look for a calibrated curve preserving all imposed sum rules before claiming a Hölder exponent above \(1/4\).
