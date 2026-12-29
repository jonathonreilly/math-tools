---
name: Eliminating transported defects by moving tents
does: Turn sublinear increments of a potential into tightness in a sublinear tube and rule out faster defect measures.
use_when: Only second derivatives converge as measures and no first moment is controlled.
kind: rigidity
field: Nonlinear waves and weak limits
status: proved
checked: Codex checked the kernel identity, the two-limit order and the moving-mass contradiction by hand. The defect decomposition in the application is imported.
source: https://doi.org/10.5281/zenodo.25653650 (p. 8, §5, Lemma 4 and equations (20)–(22))
found: 2026-12-26
---

## Statement

PROVED in the source for \(\alpha=2/3\), CHECKED here for \(0<\alpha<1\). Suppose continuous \(F\) has \(F_{xx}(t,\cdot)=\mu_t\) distributionally on every slice, where the \(\mu_t\) are nonnegative finite measures of common mass \(M\). Assume for all \(s,x\) and \(r\ge1\)
\[
 |F(s+r,x+cr)-F(s,x)-\ell r|\le Cr^\alpha.
\]
For \(|t|\ge1,\ 0<B<A\),
\[
 \mu_t\{|x-ct|>A\}\le \mu_0\{|x|>B\}+
 (BM+4C|t|^\alpha)/A .
\]
Thus the mass outside radius \(|t|^b\) about \(ct\) tends to zero at both ends of time if \(\alpha<b<1\). If \(\mu_t\) dominates a fixed positive measure translated by \(vt\) for all \(t\), with \(v\ne c\), that measure is zero.

## Why it works

CHECKED. At distance \(A\) the second difference \(F(x+A)+F(x-A)-2F(x)\) integrates the tent \((A-|y-x|)_+\). Use the increment estimate at all three points with the earlier time first. The affine term cancels and the total absolute coefficient is four. The initial tent collects at least \((A-B)\mu_0([-B,B])\). The final tent collects at most \(A\) times the mass in the tube. Fix \(B\), let \(|t|\) grow and only then take \(B\) to infinity. A compact set bearing positive mass at a different speed eventually exits the tube.

PROVED source mechanism. Translate one solution along a track \(y(t_i)=ct_i+o(t_i)\). For every fixed increment compare its slope to two enclosing, forward-oriented segments of duration \(t_i/2\), one sharing each endpoint. Both long slopes approach the same number by Lipschitz continuity and convergence along the ray. Initial and terminal chord comparisons give the two sides of the estimate after passage to the limit. The resulting constants are independent of the translated spatial point.

## Limits

CITED. The application uses a separate description of lost derivative energy as positive measures traveling at speeds \(\pm1\). Strictly subluminal \(c\) eliminates both. The argument concerns mass retained by the limit. It cannot restore energy already lost at spatial infinity, and signed errors may cancel.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Test a candidate continuum compactness argument on two positive packets with distinct velocities. If the asserted increment bound also holds for their sum, its derivation has failed. Multiplicity in a Euclidean trace does not itself supply a transported positive defect, so this does not close the trace problem.
- Soliton resolution (2026-12-26). ARGUED. Try after isolating one timelike profile in an energy-critical wave limit. Radiation with no fixed translated positive submeasure requires a separate escape argument.
