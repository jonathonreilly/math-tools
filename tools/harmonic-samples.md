---
name: Uniqueness of a reflected potential from sparse samples
does: Extends exact zeros on a ray to a whole connected chart even when the potential has isolated singularities.
use_when: Two log determinants agree on an arithmetic progression and only area growth of their difference is known.
kind: rigidity
field: Complex analysis and arithmetic geometry
status: proved
checked: CHECKED by hand here for the stated generalization, including the growth and zero sum. The arithmetic construction of the potentials is an input.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L9012-L9071 (§15, uniqueness from real samples)
found: 2026-12-27
---

## Statement

**PROVED for progressions. CHECKED extension.** Set \(\phi(t)=t-1+\sqrt{1+t}-\sqrt2\) with the principal root, or take \(\phi(t)=t\). Put \(O=\phi(\Re t>1/2)\) and \(U=\phi(\Re t>\sigma)\), \(\sigma\ge1/2\). Let a real locally integrable \(h\) on \(O\) be harmonic off a relatively closed locally finite set, harmonic on \(U\), and invariant under complex conjugation there. Assume
\[
 \int_{U\cap\{|z|<R\}}|h|\,dA\le C(1+R)^N\qquad(R\ge1).
\]
If its harmonic representative vanishes at a strictly increasing sequence \(x_j\in U\cap(0,\infty)\) tending to infinity with \(\sum_j1/x_j=\infty\), then \(h=0\) in local \(L^1(O)\). On the regular set this is pointwise.

## Why it works

**CHECKED.** Rolle gives \(h_x=0\) at some \(\xi_j\in(x_j,x_{j+1})\). Symmetry gives \(h_y=0\) there, hence true complex zeros of the holomorphic derivative \(h_x-i h_y\). Pull back this derivative at \(\phi(t+\sigma+1)\), \(\Re t>0\). The square-root chart's divided difference is \(1+1/(\sqrt{1+s}+\sqrt{1+t})\), of real part greater than one. The chart is injective and disks of radius \(1/2\) about these images lie inside \(U\) by applying the boundary distance bound to a unit disk in the source. Interior harmonic estimates and linear growth of the chart at infinity bound the pullback by a polynomial in \(1+|t|\). Divide by \((1+t)^m\) with \(m\) large.

The real preimages \(t_j\sim \xi_j\) map to disk zeros with boundary distances \(2/(1+t_j)\) eventually. Their sum diverges by comparison with \(1/x_{j+1}\). Jensen's formula forces the bounded function to vanish identically. A sample fixes the additive constant. Removing a locally finite set leaves the chart connected, so harmonic continuation finishes.

**CITED.** The strong BSD paper uses discrepancies \(\log|L^S(1+z)|-\Phi_S(z)/2\) and their real linear combinations. §§3–15 supply the regular region and reflection. The companion *Periods, heights and regulators* [IV], Prop. 86.4 supplies area control, also giving decay on the real ray by disk averaging. Decay is needed to create samples by [arithmetic freezing](arithmetic-freezing.md), not to fix a constant once exact samples exist.

## Limits

**CHECKED.** The imaginary part of \(z\) defeats the conclusion without reflection. The real part of \(\sin(\pi z)\) defeats it without growth control. Exponentially accurate samples still allow \(\Re e^{-z}\). Equality in local \(L^1\) alone assigns no value at a singular mark.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open.** For a normalized positive transfer, complexify the power of the transfer on each box. A simple isolated largest eigenvalue gives an eventual zero-free half-plane at fixed cutoff by bounding the absolute tail. Test whether an independent comparison gives exact identities on integer powers with reflection and area control. An inequality, or zeros omitted from the chart without proving local finiteness, defeats this transfer. Exact continuation by itself distinguishes no gauge group.
- **ARGUED · Special values of motivic L-functions (2026-12-27), untested.** Try comparing an independently constructed potential with a log Euler product on a progression of weights. The first obstruction is uncontrolled singular support on the far-right chart.
