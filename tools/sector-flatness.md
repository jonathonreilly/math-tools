---
name: Exponential improvement on a sector by correcting the source
does: Upgrade weak exponential decay on an interior ray using faster decay of the antiholomorphic derivative.
use_when: Lateral approximants agree to all orders but an initial exponential rate cannot distinguish a jump.
kind: bound
field: Complex asymptotics
status: proved
checked: CHECKED by Codex by optimizing the tilt and checking the Cauchy integral and boundary estimates.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tangent-flow-uniqueness-2026-09-24/paper.pdf §4, ray estimate for the antiholomorphic error (arrays.tex, line 1063 onward)
found: 2026-12-22
---

## Statement

PROVED, in the following smooth setting. Let $R>0$, $0<\delta<\pi/2$, $D,c>0$, $M\ge0$. On $|w|>R$, $|\arg w|<\pi/2+\delta$, suppose $e$ is $C^1$ and
$$
 |e|\le C e^{-c|w|},\qquad |\partial_{\bar w}e|\le C(1+|w|)^M e^{-D|w|/6}.
$$
Then $|e(ir)|\le C' e^{-Dr\sin(\delta/2)/8}$ for $r>R$. Even $\delta\gtrsim D^{-1/2}$ suffices for arbitrarily large rates as $D$ grows, with $D$ fixed before $r\to\infty$.

## Why it works

Tilt by $A=(D/8)e^{-i\delta/2}$. Use the smaller sector centered on $\delta/2$ of half-angle $\pi/2-\epsilon$, with $0<\epsilon<\delta/2$ and $D\sin\epsilon/8<c$. Then $H=e^{Aw}e$ is bounded on its sides. Extend only $\partial_{\bar w}H$ by zero outside the smaller sector cut off at radius $2R$. Its modulus decays with exponent $D/24$ up to a polynomial. Subtract the Cauchy transform of that extension to obtain a holomorphic function of at most exponential growth. The opening is strictly less than $\pi$, so Phragmén–Lindelöf bounds it inside.

CHECKED. Splitting the Cauchy kernel at distance one bounds the correction by $2\|Q\|_\infty+\|Q\|_1/\pi$ for extended source $Q$. On the target ray $\Re(Air)=Dr\sin(\delta/2)/8$. The same argument works with any fixed tilt magnitude below $D/6$, by choosing $\epsilon$ again.

## Limits

Constants can deteriorate sharply with the sector and $c$. At zero excess angle the claimed positive gain disappears. Extending the function itself by zero would introduce boundary sources. I did not check the PDE construction of the arrays.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no current use. For a complex coupling one would first need the sector and uniform control near zeros of both partition functions. Even a single zero there breaks the logarithm argument. Real-axis asymptotics supply neither input.
