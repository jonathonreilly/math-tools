---
name: Removing all moment diagonals with one pair bound
does: Promote convergence away from collisions to convergence of smeared moments using positive charges and Lee–Yang bounds.
use_when: Separate-point limits exist but no uniform multipoint asymptotic is known near coincident insertions.
kind: bound
field: Planar spin fields
status: proved
checked: CHECKED the rotation, tail constants, shell count and collision exponent. The Lee–Yang theorem and pointwise limits were not reproved.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Critical-Spin-Field-of-the-Planar-XY-Model-October-5-2026/paper.pdf §6.4 (20), §§7.1 and 7.3
found: 2026-12-22
---

## Statement

**PROVED.** For finite ferromagnetic XY spins with nonnegative couplings and all boundary angles zero, let \(W=\sum_x\lambda_x e^{i\theta_x}\), \(\lambda_x\ge0\), and \(v=E|W|^2\). Then \(\|W\|_p\le C\sqrt p\sqrt v\) for \(p\ge2\) with absolute \(C\). Every product of spins and conjugates has nonnegative expectation, repetitions allowed.

**CHECKED · Reusable consequence.** On a planar square mesh \(h\) let \(W_h(x)=a_h(x)e^{i\theta_x}\) with deterministic nonnegative factors. Suppose on every interior compact set
\[
 0\le E\,W_h(x)\overline{W_h(y)}\le C(|x-y|+h)^{-\alpha},
 \qquad 0\le\alpha<2 ,
\]
including \(x=y\). In any fixed mixed moment of the smears \(h^2\sum_x f(x)W_h(x)\) and their conjugates with bounded compactly supported tests, the absolute contribution of any collision at distance below \(d\) is \(O_m(d^{2-\alpha})\) for \(h\le d\ll1\), with constants depending on the supports and test bounds. Hence convergence of moments off all diagonals with fixed separation cutoffs extends to full moments. The paper proves the case \(\alpha=1\).

## Why it works

**CITED.** The Newman–Wu Lee–Yang theorem and product formula apply after rotating all spins and the common boundary by an independent uniform \(U\). The real part \(X\) of \(e^{iU}W\) is symmetric, with variance \(v/2\). Its Laplace transform is \(e^{Bz^2}\prod_j(1+z^2/y_j^2)\) with \(B+\sum y_j^{-2}=v/4\).

**CHECKED.** Thus \(Ee^{tX}\le e^{t^2v/4}\). The two components give \(\Pr(|W|>r)\le4e^{-r^2/(2v)}\) when \(v>0\). Integration gives the moment bound. Nonnegative Fourier coefficients of each edge interaction and the zero boundary give charge positivity. This permits dropping restrictions on *all other* points after taking absolute values of the deterministic weights.

In a square of side \(O(d)\), summing the pair kernel in shells of width \(h\) costs \(O(d^{2-\alpha})\) per first point, then \(O(d^2)\) more for that point. Cover the compact set by \(O(d^{-2})\) enlarged squares catching every close pair. For each, apply Hölder with equal exponents to two box smears and \(m-2\) full smears, using the moment bound. The box factors cost \(O_m(d^{4-\alpha})\) together. Sum boxes and pairs. Positive and negative real and imaginary parts handle complex tests. Uniform \(\sqrt p\) growth also implies determinacy of the finite-dimensional laws.

## Limits

The diagonal estimate must include the deterministic normalization. Signed correlations can invalidate enlargement of the summation domain. At the integrability threshold this argument no longer removes contact terms.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** For smoothed gauge-invariant observables, first check the absolute mixed-moment domination and the local two-point exponent. A nonintegrable diagonal in four dimensions or uncontrolled subtractions defeat this use. Even a successful extension concerns field construction, not a gap.
- **ARGUED · Critical three-dimensional Ising field (2026-12-22), untested.** If separated spin moments are available, try the same covering with positive Ising moments and a real Lee–Yang bound. In dimension three the exponent in the collision cost becomes \(3-\alpha\). First check an integrable bound all the way to one lattice step, including the normalization.
