---
name: Nonlinear absorption budgets from passive boundary data
does: Bounds weighted channel loss from a low-frequency slope or several values of an exterior response off the real axis.
use_when: The unknown dissipative interior has a positive imaginary part but can contain arbitrary resonances.
kind: bound
field: Scattering theory
status: proved
checked: CHECKED here for finite matrices, diagonal loss identity, Poisson inequality and dual optimizer
source: https://mathpreprints.org/LJDRH.SRNSF/v1.pdf §2, Theorems 2.1–2.2, equations (2.4)–(2.10), pp. 7–11
found: 2026-12-26
---

## Statement

PROVED mechanism, finite-channel version. On the upper half-plane let \(F,L\) be analytic matrices with \(\Im F\ge0\), \(L\) diagonal and \(\Im L>0\), using \(\Im A=(A-A^*)/(2i)\). Put \(H=-(F+L)^{-1}\). On positive real energies suppose finite boundary values exist almost everywhere with \(P=\Im L>0\), and contractions \(S\) obey \(SS_0^*=I+2iT\) where \(S_0\) is unitary and \(T=U^*P^{1/2}HP^{1/2}U\) for a diagonal unitary \(U\). Set \(a_j=(I-SS^*)_{jj}\), \(p_j=P_{jj}\). For \(z=x+iy,\ y>0\),
\[
 \int_0^\infty \frac{y}{\pi((E-x)^2+y^2)}
 \frac{1-\sqrt{1-a_j(E)}}{2p_j(E)}\,dE
 \le \Im H_{jj}(z)\le 1/\Im L_{jj}(z).
\]

CITED earlier slope case from the library’s passive-channel entry, [§§3–4](https://hexagonmath.org/2612.08335v1). For a measurable family of contractions \(S(x)\) on any Hilbert space and a unit vector \(v\), let \(e=1-\|Sv\|^2\) or \(1-\|S^*v\|^2\). Suppose \(y\) is analytic on the right half-plane with nonnegative real part, real on the positive real axis, and \(\limsup_{s\downarrow0}y(s)/s\le C<\infty\). Require the boundary identity \(2R(x)y(-ix)-1=d(x)\langle v,S(x)v\rangle\) almost everywhere for \(x>0\), \(|d|=1,\ 0<R<\infty\). Then with \(W=1/(x^2R)\),
\[
 \int_0^\infty W(1-\sqrt{1-e})\,dx\le\pi C,\quad
 \int_0^\infty We\,dx\le2\pi C.
\]
The earlier spherical application uses \(W=|h_\ell^{(1)}|^2,\ C=1/\ell,\ \ell\ge1\), with the spherical Hankel function.

## Why it works

CHECKED. Write \(F+L=Y^{1/2}(M+iI)Y^{1/2}\) with \(Y=\Im(F+L)\) and \(M\) Hermitian. Then \(\Im H=Y^{-1/2}(I+M^2)^{-1}Y^{-1/2}\le Y^{-1}\). For \(u=\Im T_{jj}=p_j\Im H_{jj}\), expansion gives \(a_j=4u-4\|T^*e_j\|^2\le4u(1-u)\). Invert the smaller root. The CITED Herglotz representation dominates the Poisson integral of the positive-axis absolutely continuous part. All omitted terms have the correct sign.

CHECKED slope case given the CITED positive-real representation. The diagonal modulus is bounded by \(\sqrt{1-e}\) for either choice, so \(1-\sqrt{1-e}\le 2R\Re y(-ix)\). Divide the positive-real Poisson lower bound at \(s>0\) by \(s\) and use reflection symmetry and monotone convergence to get \((2/\pi)\int_0^\infty x^{-2}\Re y(-ix)\,dx\le C\). Also \(e\le2(1-\sqrt{1-e})\). A real-axis impedance estimate \(Zy^2\le y,\ sZ\to\ell>0\) suffices for \(C=1/\ell\).

For a finite positive combination of these tests let \(w\) be the combined Poisson weight divided by \(2p_j\) and \(B\) the combined right bound. For an integrable \(b(E)>0\) and any \(\lambda\ge0\),
\[
 \int b a_j\le\lambda B+\int[b(1-s^2)-\lambda w(1-s)],\quad
 s=\min(1,\lambda w/(2b)).
\]
Maximize the integrand pointwise over survival amplitudes in \([0,1]\). The same dual estimate works for the slope case with \(a_j=e,\ w=W,\ B=\pi C\). If the optimizer saturates the chosen budget, the scalar relaxation is exact.

## Limits

Individual relaxed optimizers need not be jointly realizable. The earlier electromagnetic model and numerical optimum were not checked here. Keep \(SS^*\) and \(S^*S\) distinct for a nonreciprocal scatterer. I did not check the infinite angular limit, form domains or tail asymptotics. Large budgets can make the test trivial.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A unitary comparison with a strictly dissipative known exterior is missing. A bound at nonzero imaginary argument permits spectral weight arbitrarily close to zero. Even an inverse-square moment is finite for masses \(2^{-3j}\) at \(2^{-j}\) for \(j\ge1\).
