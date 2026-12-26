---
name: Exposing a reciprocal Euler factor by cancellation of local phases
does: Convert a bound on a smoothed probe and control of its other frequency rows into a zero-free half-plane.
use_when: One transform has a tractable second moment and another has a principal double residue with a prescribed linear coefficient.
kind: bound
field: Automorphic forms and analytic number theory
status: proved
checked: CHECKED by reader for the cross-prime exponents, local correction powers and Mellin endpoint inference. Theta normalization, reflection, large sieves and zero-density estimates were not verified.
source: §7 Euler correction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/primitive-roots-all-integer-bases.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/build/sections/05-poisson.tex#L492-L699 | §8 double residue https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/primitive-roots-all-integer-bases.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/build/sections/06-zero-free.tex#L369-L460 | §8 Mellin conclusion https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/primitive-roots-all-integer-bases.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/build/sections/06-zero-free.tex#L647-L764
found: 2026-12-26
---

## Statement

PROVED · The paper obtains no zeros in \(\Re s>1-10^{-6}\) for the continued Hecke \(L\)-function of any finite-order character of a fixed cyclotomic number field containing the twelfth roots of unity. The trivial character is included, with its pole allowed. This reports the proof in the manuscript only.

CHECKED · Portable inference. Let \(L\) be meromorphic on \(\Re s>1-\epsilon,\ 0<\epsilon<1\), with no zeros on \(\Re s>1\). Let \(H\) be holomorphic and nowhere zero on that larger half-plane, and \(H/L\) bounded on every closed vertical strip in \(\Re s>1\). Fix real \(b,\alpha\). Suppose for \(Z\ge1\)
\[
 I(Z)=\frac{c}{2\pi i}\int_{\Re s=2}
 e^{(s-\alpha)^2}\frac{H(s)}{L(s)}Z^{s-b}\,ds+R(Z),\quad c\ne0,
 \qquad |I(Z)|+|R(Z)|\ll Z^{1-b-\epsilon}.
\]
Then \(L\) has no zeros on \(\Re s>1-\epsilon\). Uniform \(\epsilon\) suffices for a family even with different onset and implied constant for every member.

## Why it works

PROVED · In the sextic calculation the row and coefficient exponents \(1,-4\) combine to \(3\bmod6\) on reflection. On the Poisson side keep the Chinese-remainder units until both primes have been paired. For theta valuations \(t=e+3l,\ t'=e'+3l'\), \(e,e'\in\{0,1\}\), and auxiliary valuations \(k,k'\), the mutual exponent is
\[
 tk'+t'k+(t-k)t'+(t'-k')t+4ee'=2tt'+4ee'\equiv0\pmod6.
\]
At a principal good prime of norm \(Q\), the corrected product of two normalized Gauss phases is \(-\eta(\mathfrak p)\). Thus the first squarefree term is \(-D\), where \(D=\eta(\mathfrak p)Q^{-\xi}\). With \(V=Q^{-6z},W=Q^{-w}\), strip \((1-D)/((1-V)(1-W))\) from the local series. Its correction differs from one by
\[
 O(|VW|+|DV|+|DW|+Q|DWV|+Q^{4-6\Re\xi}|V|).
\]
CHECKED · For componentwise lower bounds on \((\Re\xi,\Re w,\Re z)\) of either \((.998,.003,.4)\) or \((.998,.95,.16)\), even decreased by \(10^{-5}\) each, the weakest decay exponent is at least \(1.00098\). Omit enough small primes so the product is nonvanishing. The \(w=1,z=1/6\) residues leave \(b=8/15,\alpha=5/6\). The reported margins give \(\epsilon=1/20000\).

CHECKED · Define \(f\) by the inverse integral without \(c\), for all positive \(Z\). Shift right arbitrarily for \(Z<1\). At infinity subtract the two bounds. The Mellin transform \(\int_0^\infty f(Z)Z^{b-s}\,dZ/Z\) is then holomorphic on the enlarged half-plane. Fourier inversion in \(\log Z\) identifies it on the line two with the Gaussian times \(H/L\). Meromorphic continuation precludes any pole of the latter.

## Limits

CHECKED · A vanishing numerator can hide precisely the pole under investigation. The sign of the squarefree coefficient, the absence of cross-prime phases and a genuine saving on every other row are necessary for this design. The short inference proves none of those hard inputs for another family.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open as a diagnostic. A zero-free disk for a vacuum-removed transfer determinant excludes near-unit eigenvalues. First check the disk radius in physical units and the trace tail separately. Arbitrary multiplicity at one subleading eigenvalue leaves the radius unchanged and can destroy the pressure bound. See coverage.
- Riemann hypothesis (2026-12-26) · ARGUED, untested. Extending this route to the critical line would require a radically larger saving and a nonvanishing correction that far left.
