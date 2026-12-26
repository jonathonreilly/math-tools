---
name: Positive Fourier interpolation with a prime sieve
does: Create a probability law whose dilates carry a prescribed first harmonic and no higher harmonics on a band.
use_when: The same perturbation must transmit many normalized integer frequencies without aliases.
kind: construction
field: Harmonic analysis
status: proved
checked: Author of this entry checked normalization, positivity, discrete inversion and the sieve cutoff by hand.
source: §3 positive law and finite sieve https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-smooth-three-torus-diffeomorphism-with-simple-Lebesgue-spectrum-September-23-2026/build/sections/03-signals.tex#L67-L212 | §2 neutral refresh https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-smooth-three-torus-diffeomorphism-with-simple-Lebesgue-spectrum-September-23-2026/build/sections/02-passages.tex#L410-L487
found: 2026-12-22
---

## Statement

**PROVED.** Write \(e(t)=\exp(2\pi i t)\). Fix \(b>0\), \(d\in C_c^\infty(\mathbb R\setminus\{0\};\mathbb C)\) with \(d(-x)=\overline{d(x)}\), extended by zero. Choose \(D>b\) enclosing its support in \([-D,D]\), an integer \(L>\max(2,D/b)\), and \(P\) the product of primes at most \(L\). For all sufficiently small \(\gamma>0\) there exists one law of \((R,h)\in\mathbb R\times\{0,\ldots,P-1\}\), smooth and positive on each line, with uniform \(h\). For **all** \(B>0\) and integers \(|m|/B\ge b\),
\[
 \mathbb E e(\ell m(R/B+h/P))
 =\begin{cases}\gamma d(m/B)1_{(m,P)=1}&\ell=1,\\0&\ell=2,3,\ldots.\end{cases}
\]

## Why it works

**PROVED.** For \(0<\alpha<b/2\) average \(\alpha\,\mathrm{sinc}^2(\pi\alpha R)\), with \(\mathrm{sinc}(x)=\sin(x)/x\), over uniform shifts of length \(1/\alpha\) centered at zero. Call the result \(q_0\). Its Fourier transform is supported on \([-\alpha,\alpha]\). The averaging spans one period of the squared numerator, giving \(q_0\ge c/(1+R^2)\) by the tail bound and compact positivity. Set \(g(R)=\int d(v)e(-vR)\,dv\), \(C(h)=\sum_{u\bmod P,(u,P)=1}e(-uh/P)\). Give line \(h\) density \((q_0+\gamma C(h)g)/P\).

**CHECKED.** The perturbation is real, Schwartz and of zero integral. Take \(\gamma\max|C|\sup_R(1+R^2)|g(R)|\le c/2\). Orthogonality of residues leaves the perturbation precisely at unit characters. The baseline vanishes throughout the band. A surviving \(\ell\ge2\) would satisfy \(\ell\le D/b<L\), so a prime factor divides \(P\), impossible.

## Limits

**ARGUED.** Nonunit indices also lose their first harmonic. A separate equidistribution across residue classes recovers strength \(\gamma\varphi(P)/P\). Exact arithmetic is used at integer arguments. For a nonintegral dilation error the paper first fixes a finite set of indices. I did not audit the full stationary-phase realization on the three-torus.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct use seen. A scalar Fourier selector survives on a maximal torus, but arbitrary mode selection need not respect SU(2) character multiplication. Check the neighboring weights of spin one before using it as a positive central perturbation.
