---
name: Completing a square at a degenerate endpoint
does: Extracts a strict parameter obstruction from a concave radius, phase current and endpoint flux.
use_when: A Riccati-type multiplier is singular at the endpoint where the radius stops moving.
kind: bound
field: Geometric PDE and general relativity
status: proved
checked: CHECKED by Codex for the sign of the phase, the endpoint estimate and the coefficient one quarter
source: https://arxiv.org/pdf/2612.41294#page=4 (Definition 2.2 and Theorem 3.1, equations (10)–(14), pp. 4–7)
found: 2026-12-26
---

## Statement

**PROVED.** On $[0,1]$ let $\Phi\in H^1_0((0,1);\mathbb C)$, $x\in W^{2,1}$, $q\in H^1$, $S$ absolutely continuous with $x,q,S$ real and $x,S>0$. For $\epsilon>0,\mu\ge0$ suppose almost everywhere
$$x''=-x|\Phi'|^2,\quad q'=\epsilon x^2\operatorname{Im}(\Phi\overline{\Phi'}),\quad S'=1-q^2/x^2-\mu^2x^2|\Phi|^2.$$
Take $x(0)=a\in(0,1)$, $q(0)=0$, $0<x'(0)S(0)\le a$, $x(1)=q(1)=1$, $x'(1)=0$. Then
$$\epsilon^2-\mu^2>
\frac{\int_0^1(|\Phi|^2/4+|\Phi|^4/16)}{\int_0^1x^2|\Phi|^2}>1/4.$$

## Why it works

**CHECKED.** Take $B=x(1+|\Phi|^2/4)-q$. Until the first zero $V_0$ of $x'$,
$$\left(\frac{B^2}{xx'}-S\right)'=
\left|\frac{B\Phi'}{x'}+(1/2+i\epsilon x)\Phi\right|^2+
(1/4-(\epsilon^2-\mu^2)x^2)|\Phi|^2+|\Phi|^4/16.$$
The current convention gives the positive imaginary cross term in $\bar\Phi\Phi'$. Concavity forces a constant terminal segment, with $\Phi=0$ there. On the preceding interval $\int_V^{V_0}|\Phi'|^2\le x'(V)/a$. Cauchy–Schwarz then bounds $|\Phi|^2$ and $|1-q|$ by constants times $(V_0-V)x'(V)$. The same holds for $1-x$ by concavity. Thus $B/x'$ vanishes at least linearly. The primitive starts nonnegative and ends strictly negative. The quartic term is nonzero since the charge changes.

## Limits

Neither terminal positivity nor the phase convention is optional in this calculation. Sufficiency requires a different construction. I did not verify the entire gluing theorem.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A monotone radius equation linking the cost to the squared derivative and a signed current has no established transfer counterpart.
