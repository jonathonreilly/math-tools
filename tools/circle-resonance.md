---
name: Phase-independent test for a doubled Fourier frequency
does: Uses third and sixth moments to distinguish a two-to-one resonance even at zero skew.
use_when: Two frequencies are isolated, their powers are known and their ratio lies strictly between three halves and three.
kind: rigidity
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by enumerating frequency balances and deriving the sixth-order coefficient.
source: https://hexagonmath.org/2612.08188v1, Sections Finite certification of a marked circle and An exact sixth-moment resonance test
found: 2026-12-26
---

## Statement

PROVED. For uniform angle $\theta$, let $f=A\cos(n\theta+\phi)+D\cos(m\theta+\psi)$ with $A,D>0$, integer $1\le n<m$, $3/2<m/n<3$. Put $u=A^2,v=D^2$ and
\[
J=\tfrac53(E f^3)^2-E f^6+
\frac{5(u^3+v^3)+45(u^2v+uv^2)}{16}.
\]
Then $J=15u^2v/32$ if $m=2n$, zero otherwise.

For a continuous real sensor on a stationary Brownian circle with generator $\partial_\theta^2/(2R^2)$, a way to certify the premise is to take centered covariances $K_j$ at lags $j\tau$ ($\tau>0$, $0\le j\le4$). Require $K_0K_2>K_1^2$ and zero determinant of $(K_{i+j})_{i,j=0}^2$. Solve $\int p=\int xp=0$ with moments $K_j$ for monic quadratic $p$. Its roots $a>b$ give $m/n=\sqrt{\log b/\log a}$ and $u=2(K_1-bK_0)/(a-b)$, $v=2K_0-u$.

## Why it works

CITED positive Hankel support test. The zero Schur complement is the integral of $p^2$ against the nonnegative heat spectrum, forcing just two nodes. CHECKED the only reduced nontrivial balance through degree six in this open ratio interval is $1:2$. After rotating the first phase away, the third moment is $3A^2D\cos\psi'/4$. The extra sixth-order term chooses two second harmonics and four opposite first harmonics in $2\binom62$ signed ways out of $2^6$, giving $(15/32)u^2v\cos(2\psi')$. Double-angle cancellation removes phase.

## Limits

Endpoints permit other balances. The statistic alone does not certify two-mode support, and exact covariances do not identify an integer covering degree. I did not check the full robust certificate with observation error.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct gap test. A single observable supplies its spectral weights and can miss nonzero sectors. Equal decay-rate ratios alone do not imply the circle frequency rule.
