---
name: Recovering a boundary response by an analytic adjugate
does: Turn a quadratic unitary boundary observable into an analytic scalar with the same boundary modulus.
use_when: A common phase closes many channels and their total leakage is small.
kind: bound
field: Scattering theory and complex analysis
status: proved
checked: Derived the central lower bound and tested it against many equally leaky directions (Codex, by hand)
source: OpenAI 261 [§3, common phase and §9, analytic trace](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED for the paper's weighted trace. CHECKED bounded-matrix form. Let $S(z)$ be a finite square rational matrix analytic in the disk, unitary on the circle away from finitely many exceptional points. Put $A=S(0)$, $AA^*=I-TT^*$, $K=\|T\|_{\rm HS}^2<1$. For fixed matrices of the same size set

$$
 H(X)=\sum_{\nu=1}^m\operatorname{Tr} W_\nu(F_\nu-XF_\nu X^*),\qquad L=\sum_\nu\|W_\nu\|_{\rm op}\|F_\nu\|_{\rm op}.
$$

For every $p>0$, with normalized circle measure,

$$
 \left(\int |H(S(z))|^p\,dm(z)\right)^{1/p}
 \ge \left[\sqrt{1-K}\,|H(A)|-K L\right]_+ .
$$

A source of such families is a symmetric unitary block matrix with blocks $A,T,T^\top,B$. Feed the last outputs back with one phase to get $S(z)=A+Tz(I-zB)^{-1}T^\top$.

## Why it works

CHECKED. Replace $X^*$ by $\operatorname{adj}X$ and the first $F_\nu$ by $F_\nu\det X$. This polynomial expression $h$ at $X=S(z)$ equals $\det S(z)\,H(S(z))$ on the boundary. A genuine rational pole there contradicts bounded boundary entries. Apply submean to $|h|^p$. The eigenvalues $\delta_j$ of $TT^*$ satisfy

$$
 |\det A|^2=\prod_j(1-\delta_j)\ge1-K,\qquad
 \|A^{-1}-A^*\|_1=\|A^{-1}TT^*\|_1\le K/\sqrt{1-K}.
$$

Thus $h(0)/\det A$ differs from $H(A)$ by at most $LK/\sqrt{1-K}$. This keeps the matrix size out of the error.

PROVED application. For diagonal real data and weights restricted to the inner ports, the internal trace splits into a squared-difference energy and a nonnegative row deficit. The paper controls large exterior data separately with a barrier and uses fractional moments to discard a short arc.

## Limits

CHECKED. Taking $S(z)=(a+z)(1+az)^{-1}I_n$, $0<a<1$, gives determinant $a^n$ at the center even with arbitrarily small fixed operator leakage. The raw bound can be vacuous when $L$ grows. A positive mean alone gives no positive measure estimate without an upper tail. I did not verify all probabilistic bounds for the good barrier event.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, diagnostic only. This could obstruct a proposed uniform small response to a boundary twist. Measure total leakage on a growing cut first. Growth proportional to the area kills this determinant bound. The argument supplies a lower bound and cannot by itself establish suppression.
