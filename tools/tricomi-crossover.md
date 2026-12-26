---
name: Tricomi ratio with adjustable low-frequency power
does: Hold the inverse square-root tail fixed while varying the low-frequency exponent, with a second amplitude parameter away from the exceptional index.
use_when: A diffusion kernel gets the fast scale right but ties the slow exponent to its Bessel order.
kind: construction
field: Special functions and memory kernels
status: proved
checked: Reader independently derived real-axis asymptotics from the Laplace integral and inspected the logarithmic denominator
source: https://arxiv.org/pdf/2612.40800 §3, Propositions 3.1–3.2 and 3.6, pp. 4–7
found: 2026-12-26
---

## Statement

PROVED (positive real axis, common range). For $s,\tau>0$, $z=2\sqrt{s\tau}$, $a>1,b>1$, set
$$H=2\,U(a,b,z)/U(a-1,b-2,z),\quad
U(c,d,z)=\Gamma(c)^{-1}\int_0^\infty e^{-zt}t^{c-1}(1+t)^{d-c-1}dt.$$
At infinity $H\sim 2/z$. At zero
$$H\sim
\begin{cases}
\frac{2\Gamma(b-1)\Gamma(a-b+2)}{\Gamma(a)\Gamma(3-b)}z^{1-b}&1<b<3,\\
\frac{2}{a-1}\frac{z^{-2}}{\log(1/z)}& b=3,\\
\frac{2(b-2)(b-3)}{a-1}z^{-2}& b>3 .
\end{cases}$$
For $b=2a$, $\nu=a-1/2\in(1/2,1)$ this gives $K_\nu(z/2)/[(z/2)K_{\nu-1}(z/2)]$ by the CITED Bessel identity. For a slow power $s^{-q}$, $0<q<1$, choose $b=1+2q$.

## Why it works

CHECKED. The small-$t$ power gives $z^{-c}$ at large $z$ after scaling $t=u/z$. At infinity the integrand without the exponential or normalization is asymptotic to $t^{d-2}$. For $d>1$ compare its tail within $1\pm\epsilon$ to that power and scale. For $d=1$ integration from 1 to $1/z$ gives the log with bounded error. For $d<1$ the zero-frequency integral is a beta integral. Dividing the two evaluations gives the three regimes.

## Limits

ARGUED. At $b=2$ the slow prefactor is independent of $a$. Positivity on the real axis does not certify a Stieltjes representation away from the Bessel line (Remark 3.5). No complex zero analysis checked.

## Tried on

- Yang–Mills (2026-12-26), CHECKED. Fails as a finite positive spectral resolvent with a strictly positive threshold and finite value at one positive argument. Such a resolvent is bounded at zero by comparison of denominators, whereas every displayed response diverges.
