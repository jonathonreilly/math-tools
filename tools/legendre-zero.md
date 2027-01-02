---
name: Wronskian evaluation of an averaged correction at a Legendre root
does: Evaluate a triangular reciprocal-binomial correction even when the leading Legendre product vanishes.
use_when: A truncated convolution loses its leading term in characteristic p and dividing by that term is impossible.
kind: algebraic
field: Finite-field special functions
status: proved
checked: CHECKED the degree cutoff, uniqueness at the pole and sign of the Wronskian by hand. The imported cubic evaluations were not checked.
source: https://hexagonmath.org/2612.09701v1 §5, The missing digit of the weighted convolutions, lemma on the averaged correction
found: 2026-12-29
---

## Statement

PROVED. Let $p>3$ be prime, $h=(p-1)/2$, $P=P_h$ the ordinary Legendre polynomial normalized at 1. Work over $\overline{\mathbb F}_p$. Choose $X^2+S^2=Y^2+T^2=1$, $P(X)=0$, $D=XY-ST\ne-1$, $E=SY+XT$. Put $\xi=(q+q^{-1})/2$, $w=(1-XY+ST\xi)/2$, $z=(D-1)/2$ and
$$R(w,z)=\sum_{k=0}^h\binom hk^2 w^k\sum_{d=1}^{h-k}\frac{z^d}{d\binom hd}.$$
Then $S P'(X)\ne0$ and
$$[q^0]R=-\frac{(-1)^h S^{p-2}}{P'(X)}\,\frac{E}{1+D}P(Y).$$

## Why it works

First vary both points. Rotation $\partial_\beta(Y,T)=(-T,Y)$ intertwines the averaged Legendre operator with $w(1-w)\partial_w^2+(1-2w)\partial_w+h(h+1)$ because the extra angular second derivative has constant term zero. Keep $z$ free until differentiating. Coefficient comparison gives that operator on $R$ equal to $-z\partial_z(z+w)^h$, and $R/2-z(1+z)R_z=z(P(1-2w)-(z+w)^h)$. After specialization $J=[q^0]R/(E/(1+D))$ satisfies
$$(\partial_\beta^2+(Y/T)\partial_\beta+h(h+1))J=(2\partial_\beta+Y/T)P(X)P(Y).$$
The same holds in the first angle $\alpha$.

CHECKED. Since $z/(E/(1+D))=-E/2$, the Laurent degree per angle is at most $h$. At a root the homogeneous solution is $J_0P(Y)$ with $J_0=J|_{(Y,T)=(1,0)}$. A nonzero difference vanishing there would have order $1\le r\le2h<p$ and leading equation coefficient $-r^2$. Before imposing the root, $S(P\partial_\alpha J_0-J_0\partial_\alpha P-P^2)$ has derivative zero. Oddness and degree at most $p$ leave a multiple of $S^p$. The top cross terms cancel and the squared leading polynomial coefficient of $P$ is 1 in the field, so this multiple is $-(-1)^h$. At the root the left side is $S^2 J_0P'(X)$.

## Limits

Work in the function field before specializing even when $E$ or $T$ vanishes. At degree $p$ zero derivative does not imply constancy. CITED Long and Sun enter the paper's final numerical specializations.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct use. SU(2) angular averages have similar differential operators, but the degree cutoff and the derivative kernel here are specific to characteristic $p$.
