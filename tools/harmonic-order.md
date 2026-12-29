---
name: Harmonic separation from common sample order
does: Turn an order constraint on four observations into a positive mean-square error for a two-frequency cancellation model.
use_when: A quadratic frequency test vanishes at resonances but sample pairs still have to be jointly monotone.
kind: bound
field: Nonlinear control
status: proved
checked: CHECKED by the reader, the inversion pairs, Fourier terms and a separate scalar bound.
source: https://arxiv.org/pdf/2612.40107 §IV, Lemmas 2–3, pp. 7–8 and §V, Proposition 1
found: 2026-12-26
---

## Statement

**PROVED** Let $p(t)=\sum_{j\in\{\pm1,\pm3\}}a_j e^{ijt}$ be real, $d=\pi/2$, $H=2\sum|a_j|^2$. Put $U_j=p(t+jd)$, $V_j=U_j-U_{j+1}$ cyclically for $0\le j<4$. For any measurable real four-vectors $u,v$ depending on $t$ with $(u_i-u_j)(v_i-v_j)\ge0$ a.e. for all pairs,
\[
\operatorname{avg}_{[0,2\pi]}(\|u-U\|^2+\|v-V\|^2)\ge H/5120.
\]
This applies to samples of $\psi(w)$ and $w-\psi(w)$ for nondecreasing 1-Lipschitz $\psi$, even after separately centering both sample vectors.

## Why it works

**CHECKED** $U=(a,b,-a,-b)$. Rotate cyclically to $a,b\ge0$. When $a>b$, the reversed comparisons $(0,1),(2,3)$ cost together at least $\min((a-b)^2,4b^2)$ by Cauchy. For $b>a$ use $(0,2)$ at cost $2\min(a^2,(b-a)^2)$. Both dominate $2D^2$ where $D$ is distance from $(a,b)$ to the axes and diagonals.

Write $z=a+ib=Ae^{-it}+Be^{3it}$, $H=|A|^2+|B|^2$. The four lines are exactly $\Im z^4=0$. For $H>0$, set $x=|B|^2/H$. Parseval at frequencies $4,8,12$ and their negatives, dropping the constant and allowing worst phase cancellation at 4, gives
\[
H^{-4}\operatorname{avg}(\Im z^4)^2\ge
\tfrac12(1-x)^2(1-7x)^2+8(1-x)x^3+\tfrac12x^4.
\]
On $[0,1/4]$ the second derivative is $204x^2-288x+78\ge18$ and the tangent at $2/15$ is above $1/80$. On $[1/4,1/2]$ use the middle term, on $[1/2,1]$ the last. Finally $|\Im z^4|\le4|z|^3D$ and $|z|^2\le2H$.

## Limits

Continuous offsets matter. For a single cosine the four grid samples at offset zero lie exactly on the exceptional lines. Other frequency sets need new algebra. I did not verify the plant constants or the feedback continuation proof.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — Try to expose exceptional commuting configurations invisible to a quadratic test by a polynomial vanishing on them. The scalar order hypothesis fails for arbitrary color components, and there is no demonstrated two-frequency localization. Untested as an analogy only.
