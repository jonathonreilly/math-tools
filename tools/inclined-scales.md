---
name: Reflected inclined blockings for scale uniqueness
does: Use two descriptions of a single cutoff to eliminate rotational anisotropy and a continuous offset dependence.
use_when: An integer blocking leaves a possible log-periodic family of continuum limits.
kind: rigidity
field: Continuum field theory
status: proved
checked: CHECKED the overlap extension, irrationality tests and the forced length law by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-canonical-massive-continuum-limit-of-the-two-dimensional-O3-model-October-4-2026/massive-continuum-o3.pdf §15.1–15.2, depth and inclination relations and constancy lemma
found: 2026-12-22
---

## Statement

**PROVED.** Let \(I=(-R,R)\), \(L=2^k,\ k\in\mathbb N_{>0}\), \(\gamma>0\), \(2R-|d|>\gamma\). On \(I\) let \(\ell(s)>0\) be continuous and let \(G_s\) be a hierarchy of tempered distributions on planar point configurations continuous on every Schwartz test. Whenever both arguments are in \(I\), assume
\[
 G_{s+\gamma}=G_s,\quad \ell(s+\gamma)=L\ell(s),
 \qquad
 G_{s+d}=(O_+^{-1})_*G_s=(O_-^{-1})_*G_s,\quad
 \ell(s+d)=\ell(s)/5,
\]
where \(O_\pm\) rotate all points by \(\pm\vartheta,\ e^{i\vartheta}=(3+4i)/5\). Then every hierarchy is rotation invariant and \(G_s\) is constant.

## Why it works

**CHECKED.** The two inclinations give invariance under \(2\vartheta\) on \(J=I\cap(I-d)\). If \(\vartheta/\pi\) were rational, \(6/5\) would be a rational algebraic integer by adding a root of unity and its inverse. Dense powers and continuity imply all rotations. Extend \(G_x=G_{x+n\gamma}\), \(\ell(x)=L^{-n}\ell(x+n\gamma)\) using any representative in \(I\). Intervening steps stay in \(I\), so the definitions agree. Since \(J\) meets every class modulo \(\gamma\), the shift by \(d\) is now a global period of \(G\). Rational \(d/\gamma=p/q\) would force \(5^{-q}=L^p\), impossible. Density finishes.

An extra consistency check follows by writing \(g(x)=\log\ell(x)-x\log L/\gamma\). It is bounded and periodic. Its increment under \(d\) is constant, hence zero by iteration. Thus \(d=-\gamma\log 5/\log L\) and \(g\) too is constant.

## Limits

**PROVED** in the source using the same microscopic field with adjacent depths and the two mirrored first steps. Susceptibility and second moment remove field and length conventions. **CITED** here as input, without a fresh proof of those continuum comparisons. Arbitrary rescalings of unrelated limits give no equality. The overlap and positive finite length are essential to this argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** No direct use for opening a gap. Once a physical scale exists, try a rational rotation in each coordinate plane, scaling the other two axes by 5 in the integer embedding. Test equality of the offset shifts and common field renormalization first. Failing that, this cannot identify two phases. Too strong a prerequisite for a goal allowing one subsequential limit.
- **ARGUED · Uniqueness of the critical three-dimensional Ising scaling limit (2026-12-22), untested.** Seek two incommensurable dilations implemented on the same microscopic sequence, with a common field normalization. At criticality the massive length used here is unavailable. Replace it by the scale of a fixed normalized smear and first check that its transformation law determines the offset.
