---
name: A cubic residue test at a spectral collision
does: Forces a square of a matrix family to vanish on a divisor or a proposed simple pole to cancel.
use_when: A symmetric cubic vanishes on repeated eigenspaces and a projector seems singular.
kind: rigidity
field: Differential geometry
status: proved
checked: CHECKED by Codex by differentiating the generating cubic at zero
source: https://arxiv.org/pdf/2612.41237#page=24 (§6.3, pp. 24–25, equations (6.5)–(6.7) and Lemma 6.4)
found: 2026-12-26
---

## Statement

**PROVED (three-eigenvalue step, isolated).** Work locally at a smooth complex divisor $s=0$, with $s$ a coordinate. Let $h$ be a regular nondegenerate symmetric bilinear form, $A$ regular and self-adjoint for $h$, diagonalizable off the divisor with eigenvalues among $0,\pm a\sqrt{s}$ for constant $a\ne0$. Let $C$ be a regular symmetric trilinear form, $R,\ell$ regular covectors, $\alpha=R/s$ and $\ell=-\alpha A$. Assume off the divisor that
$$F(X,Y,Z)=C(X,Y,Z)-\sum_{\rm cyc}\{\alpha(X)h(AY,Z)+\ell(X)h(Y,Z)\}$$
vanishes whenever two arguments lie in the same eigenspace. Then at every divisor point either $R=0$ or $A^2=0$. On a patch where $R$ stays nonzero, $P=A^2/(a^2s)$ extends regularly. If $P$ has intermediate rank $m$ in dimension $d$ and $\alpha^\sharp=((I-P)/m-P/(d-m))\operatorname{div}P$ with a regular connection, that patch is impossible.

## Why it works

**CHECKED.** For $X_t=(I-tA)^{-1}X$, surviving triples in $F(X_t,X_t,X_t)$ have denominator $1-a^2st^2$. Its linear coefficient $3F(AX,X,X)$ is zero. Multiply by $s$ and restrict to the divisor. The $\alpha(AX)$ term is regular since it equals $-\ell(X)$. What remains is $-6R(X)h(A^2X,X)=0$. Cancel the linear polynomial when nonzero, then polarize. Vanishing along a patch permits division by $s$. The divergence identity then makes $\alpha$ regular, a contradiction.

## Limits

A single point of cancellation does not justify division along a divisor. For two nonzero opposite pairs the cubic can have odd coefficients. The source constructs a special vector in that case. I did not verify the full five-eigenvalue reduction or the global geometric classification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A generic Wilson transfer spectrum lacks the three branches and the repeated-eigenspace cancellation.
