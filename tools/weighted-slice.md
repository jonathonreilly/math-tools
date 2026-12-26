---
name: Resolving small exceptional intervals under a response weight
does: Convert short Lebesgue length into small relative mass for a vector rational response.
use_when: An exceptional set is much shorter than both the parameter interval and the minimum denominator scale.
kind: concentration
field: Resolvent estimates and polynomial inequalities
status: proved
checked: Derived an explicit constant by projection onto one maximizing direction and tested the scale (Codex, by hand)
source: OpenAI 261 [§5, weighted slice and corner exceptions](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. On a compact interval $I$ of length at least $\ell>0$, let $N$ be a Hilbert-valued polynomial of degree at most $d$. Suppose $z:I\to\mathbb C$ is $C^1$, $|z|\ge c_0a>0,\ |z'|\le C_0$. Set $W=\|N\|^2/|z|^2$, $b=\min(\ell,c_0a/C_0)$, interpreting the quotient as infinite when $C_0=0$. CHECKED explicit bound for measurable $E\subset I$,
$$
 \int_E W\le |E|\sup_I W\le \frac{4(d+1)^2 |E|}{b}\int_I W .
$$

## Why it works

CHECKED. At a maximizer $s_0$ project $N$ onto the unit vector in the direction of $N(s_0)$, unless the weight vanishes identically. On a subinterval of length $b$ containing that point, $|z|\le2|z(s_0)|$. Expand the scalar projection in orthonormal Legendre polynomials there. CITED classical bound $|P_j|\le1$ on the standard interval for $P_j(1)=1$. The sum of squares of the rescaled basis at $s_0$ is at most $\sum_{j=0}^d(2j+1)/b=(d+1)^2/b$. Cauchy–Schwarz gives the claim, even for an endpoint.

PROVED application. Condition on all remaining parameters and use the estimate in a few corner coordinates of a Schur complement. The exceptional set must be small relative to the *weighted* integral because a lower transmission bound later divides by the same integral.

## Limits

CHECKED. Take $I=[-1,1],N=1,z=s+ia$. The interval $[-a,a]$ retains asymptotically half the weight as $a\downarrow0$. A short unweighted exception alone is insufficient. I did not verify the corner-by-corner scale choices.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, diagnostic only. A one-link minor can have degree growing with the representation cutoff. Test whether a common bounded-degree numerator remains after gauge projection and whether its pole distance exceeds the exceptional width. No such estimate is available here.
