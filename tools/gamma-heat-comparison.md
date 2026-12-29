---
name: A gamma tail in place of a pointwise heat bound
does: Bound a normalized Riesz mean by a heat trace divided by a gamma survival probability.
use_when: A high moment has a monotone Weyl normalization and individual exponential bounds lose a growing factor.
kind: bound
field: Spectral inequalities
status: proved
checked: Codex verified the normalization by integrating one eigenvalue and the shortened-time margin
source: https://mathpreprints.org/LTHJV.NZZDV/v1.pdf §§2.2–2.3, equations (2.3)–(2.4), pp. 3–4
found: 2026-12-26
---

## Statement

PROVED. For a nonempty bounded open \(S\subset\mathbb R^p,\ p\ge1\), Dirichlet eigenvalues \(\lambda_i\), \(q\ge2,\ t,T>0\), define
\[
 M_q(z)=\frac{\sum_i(z-\lambda_i)_+^q}{L_{q,p}|S|z^{q+p/2}},\qquad
 L_{q,p}=\frac{\Gamma(q+1)}{(4\pi)^{p/2}\Gamma(q+1+p/2)}.
\]
Then with \(G\) gamma of shape \(q+1+p/2\) and unit rate,
\[
 M_q(T)\le\frac{(4\pi t)^{p/2}\sum_i e^{-t\lambda_i}}{|S|\,P(G\ge tT)} .
\]

## Why it works

PROVED. The coordinate commutator inequality of Yang gives \((2+p/2)R_2(z)\le z R_2'(z)\), where \(R_q\) denotes the numerator. This is monotonicity of \(M_2\). Integrating against \((z-u)^{q-3}\) expresses \(M_q(z)\) for \(q>2\) as a fixed positive average of \(M_2(vz)\). CHECKED. Integrate one term after translating \(z\) by \(\lambda_i\). The gamma density cancels \(z^{q+p/2}\) and contributes \(\Gamma(q+1)t^{-q-1}e^{-t\lambda_i}\) before its normalization. Thus the normalized heat trace is exactly \(E M_q(G/t)\). Keep only \(G\ge tT\). For large shape \(b\) set \(tT=b-b^{3/4}\). Chebyshev gives discarded probability at most \(b^{-1/2}\).

## Limits

An arbitrary spectrum need not have the monotonicity. The source combines this with CITED operator-valued Lieb–Thirring bounds on sections and separate estimates of the averaged heat trace. No high-dimensional numerical constant was checked here.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. A single isolated level gives \(M_q(z)\) eventually decreasing for positive dimensional normalization. Test that obstruction before importing this comparison into a transfer spectrum.
- Dirichlet Pólya conjecture (2026-12-26) · ARGUED open. The heat trace needs a deficit large enough to absorb both the gamma tail and the conversion back to counts.
