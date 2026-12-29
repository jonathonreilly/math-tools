---
name: Cancel cyclic cubature aliases with a polynomial remainder
does: Turns one low-degree congruence at quadrature nodes into a short complex sum of powers.
use_when: A roots-of-unity average leaves just two opposite unwanted angular harmonics.
kind: construction
field: Symmetric tensor rank
status: proved
checked: CHECKED by Codex for node compatibility, top interpolation coefficient and the equator count. Hypergeometric zero proof and formalization not replayed.
source: https://doi.org/10.5281/zenodo.25652781 §2 pp. 3–4 Lemma 2.1 and equations (7)–(13), §§3–5 for nodes
found: 2026-12-26
---

## Statement

PROVED. Fix \(s\ge3\), \(m=\lfloor s/2\rfloor,\ \rho=s-2m\). Let \(d,e\in\{0,1\}\), with \(e=0\) if \(s\) is odd. Take \(P\) of degree \(n\) with \(n-e\) simple roots in \((0,1)\) and \(e\) at 1, denoted \(u_i\). Assume \(\ell=n-m-2\ge0,\ n+d-1\le s\). For \(d\mu=du/(2\sqrt{1-u})\) assume exact quadrature through degree \(s\) with weights \(\lambda_i\ne0\) at these roots and \(\lambda_0\) at zero, the latter zero if \(d=0\). Set
\[
B(z)=\int u^d\frac{P(z)-P(u)}{z-u}\,d\mu(u),\qquad
R=z^{s-2d}(1-z)^\rho B^2\bmod P .
\]
If \(\deg R\le2\ell\), then the complex Waring rank of \((XY+Z^2)^s\) is at most \(s(n-e)+se/2+d+2\).

## Why it works

CHECKED. Exactness gives \(B(u_i)=\lambda_i u_i^dP'(u_i)\). Split \(4^{-s}R=A_+A_-\) over \(\mathbb C\) with degrees at most \(\ell\). Put \(c_i=\sqrt{1-u_i}\) and choose \(a_i^s=u_i^d A_+(u_i)/(c_i^\rho B(u_i))\), \(b_i=u_i/(4a_i)\), taking \(c_i^0=1\). The congruence forces the same formula for \(b_i^s\) with \(A_-\).

Average \((c_iZ+a_i\zeta^q X+b_i\zeta^{-q}Y)^{2s}\) over \(0\le q<s\) for a primitive \(s\)-th root. Weight by \(\lambda_i\), add \(\lambda_0 Z^{2s}\), subtract the two pure \(X,Y\) powers with their resulting coefficients. Exponent differences \(\pm s\) have coefficient sums proportional to
\(\sum_i A_\pm(u_i)(u_i/4)^j(1-u_i)^{m-j}/P'(u_i)\).
These vanish by Lagrange interpolation since the numerator degree is at most \(n-2\). The balanced terms integrate by the beta integral to the target divided by \(2s+1\). At 1 the opposite phases duplicate each power.

PROVED example. Use \(e=1-\rho,\ d=1_{s\bmod6\in\{4,5\}},\ h=\lfloor(s+1+e)/3\rfloor,\ M=s+1-h\) and \(P=(1-z)^e\,{}_3F_2(-M,h+1/2,2M+d+e\,;\,1+d,s+1\,;\,z)\). The paper linearizes the remainder via the Laurent expansion of the moment transform, uses terminating differences and obtains interlacing via a positive adjoint solution. Solve the interpolatory weights at the indicated nodes, including zero when \(d=1\).

## Limits

A high-degree remainder defeats this factor split. Positive radial weights do not imply real angular forms. This is a construction, without a matching general lower bound.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, untested. For finite harmonic integrals try identifying the two surviving phase modes after a cyclic average. If the cancellation requires complex nodes off the group, positivity of a Wilson transfer rule is lost. No estimate for omitted representations follows.
- Waring rank of powers of quadrics (2026-12-26), CITED, worked for ternary upper bounds. More variables bring coupled angular modes whose simultaneous factorization needs a separate check.
