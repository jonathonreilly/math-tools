---
name: Short weights from a completed Hilbert series
does: Replaces band-limited sums over a graded ring and its reflected canonical module by polynomial integrals.
use_when: Small stabilizers exclude every unwanted pole frequency and a sign test would force a low weight.
kind: bound
field: Graded rings and harmonic analysis
status: proved
checked: Reader checked the partial fraction continuation, sign in canonical duality, and the three-dimensional moment contradiction. Lean checked the rational fourfold margin. The stabilizer bound for the original cone was not verified.
source: §4, Hilbert identity and positivity https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-normalized-volume-gap-in-dimension-four-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-normalized-volume-gap-in-dimension-four-September-24-2026/build/paper.tex#L379-L482) | §4, short weights https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-normalized-volume-gap-in-dimension-four-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-normalized-volume-gap-in-dimension-four-September-24-2026/build/paper.tex#L483-L614)
found: 2026-12-26
---

## Statement

PROVED · Let \(T\) be a finitely generated positively integer-graded normal Cohen–Macaulay complex domain of dimension \(n\ge1\) with \(T_0=\mathbb C\). Rescale degrees by \(\lambda>0\). Suppose every nonvertex stabilizer of the grading action has order \(m\) with \(\lambda m<1\). Let \(\omega_T\) have its natural form weights. If the pole part at zero of \(\sum_y\dim T_y e^{-sy}\) is \(\sum_{j=0}^{n-1} a_j j!s^{-j-1}\), put \(P(y)=\sum a_j y^j\). For Schwartz \(F\) with Fourier support inside \((-1,1)\) in cycles per unit,
\[
\sum_y\bigl(\dim T_y F(y)+(-1)^{n-1}\dim(\omega_T)_y F(-y)\bigr)=\int F(y)P(y)\,dy .
\]
For \(n=2,3\), if a reflexive power \((\omega_T^{\otimes q})^{**}\), \(q\ge1\), injects homogeneously into \(T\) lowering weight by some \(e>0\), there is a nonzero function of weight strictly between 0 and \(5/3\).

## Why it works

PROVED · If a root of unity fixes only the vertex, a finite list of noninvariant homogeneous functions cutting it out has finite-length Koszul homology. Its Euler identity cancels that possible pole. CITED · Graded duality identifies the signed completion with the expansion at zero minus that at infinity. CHECKED · For \((1-z/\zeta)^{-l}\) this gives \({k+l-1\choose l-1}\zeta^{-k}\) for **all** integers \(k\), using the polynomial binomial. The Laurent polynomial cancels. Nonzero frequencies have magnitude at least \(1/(\lambda\,\operatorname{ord}\zeta)>1\). Poisson summation leaves precisely the zero-frequency polynomial with the lattice spacing divided out.

PROVED · The injection forces positive canonical weights and positive subleading coefficient. In dimension three write \(P=a(y^2+uy+c)\), \(a,u>0\). Take inverse transforms \(g_b\) of \(\cos^b(\pi t)\) on \([-1/2,1/2]\), zero outside. Approximate the profiles by smooth interior ones in \(H^b\) before using signs. CHECKED · Positivity tested on \(|g_1(y+u/2)|^2\) gives \(c\ge u^2/4-1/4\) by the second moment. If the interval is empty, \(y(5/3-y)|g_2(y-5/6)|^2\) pairs nonpositively. Its polynomial integral divided by \(a\|g_2\|_2^2\) is at least \((25/36-1/3)(25/36-1/4)+25/108-1/3=19/324\), using normalized second and fourth moments \(1/3\) by Plancherel. Pass only the integral inequality to the limit.

PROVED · A useful fourfold variant assumes a free canonical generator of weight \(2p\) with \(p=5/4\), and leading coefficient \(a\ge432/625\). Write \(x=y+p\). Reflection is odd in \(x\), so the polynomial becomes \(a(x^3+cx)\). Testing against \(x|g_2(x)|^2\) gives \(c\ge-1\). Put \(l=p+5/3\), \(g(x)=g_3(x-1)+g_3(x+1)\). With no weight in \((0,5/3)\), every atom except the two constant contributions at \(\pm p\) pairs nonpositively with \(x(l^2-x^2)|g|^2\). Thus for \(M_j=\int x^j|g(x)|^2\,dx\),
\[
 a[l^2 M_4-M_6+c(l^2 M_2-M_4)]\le 2p(l^2-p^2)|g(p)|^2 .
\]
CHECKED · The profile \(2\cos(2\pi t)\cos^3(\pi t)\) on the same interval has odd cosine harmonics \(1,3,5\) in units of \(\pi\), with coefficients \(1,3/4,1/4\). Thus \(M_{2j}=\tfrac12\sum_{r=1,3,5} b_r^2(r/2)^{2j}\) for those coefficients and \(j\le3\). Direct integration gives \(g(p)=1088\sqrt2/(1155\pi)<1/2\). The right side is below \(625/144\). Lean's `fourfold` checks the coefficient of \(c\) is positive and that the lower bound at \(c=-1,\ a=432/625\) beats this ceiling by \(209183/1440000\). Again use smooth approximation, now in \(H^3\).

## Limits

ARGUED · Without the injection the identity remains, but the sign test needs separate information. In dimension four the source uses odd reflection after a shift, a lower bound on the leading coefficient and a different test.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct transfer. This detects a low weight. A gap needs exclusion, and a generic heat trace lacks the dual series identity. A nonzero frequency in the proposed pass band already invalidates the quadrature.
- Spectral gap bounds by linear programming (2026-12-26) · ARGUED, untested. Seek an exact signed completion with known isolated atoms before designing a sign polynomial.
