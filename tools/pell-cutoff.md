---
name: Output-dependent cutoff for unique Pell witnesses
does: Convert a uniquely witnessed intermediate growth function into a uniquely witnessed power graph.
use_when: A congruence singles out a recurrence index only below a cutoff and a freely chosen scale would destroy uniqueness.
kind: construction
field: Diophantine representations
status: proved
checked: CHECKED by Codex by bounding both indices before using the proposed output and checking zero exponent. Existence of the growth graph is a separate input.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Single-fold-Diophantine-representations-September-24-2026/paper.pdf §5, Pell ratio and power graph (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Single-fold-Diophantine-representations-September-24-2026/build/power.tex#L1-L281)
found: 2026-12-28
---

## Statement

PROVED. Write $\mathbb N=\{0,1,\ldots\}$. Suppose a total $g:\mathbb N\to\mathbb N$ has a polynomial graph with exactly one complete tuple of output and auxiliaries for each input. Suppose $\delta(\log u)^2<\log g(u)<u\log u$ for $u\ge u_0\ge4$, with $\delta>0$ and integral $u_0$. Fix an integer $\ell>3/(\delta\log2)$. For $b\ge2$, $n\ge0$ the following system in naturals uniquely determines $c=b^n$ and all witnesses.
$$
\begin{gathered}
u=(c+1)^\ell(n+1)(b+1)+u_0,\qquad v=g(u),\\
X^2-((bu)^2-1)F^2=1,\quad Y^2-(u^2-1)H^2=1,\quad 0<F,H<v,\\
F=n+1+(bu-1)q,\quad H=n+1+(u-1)q',\\
F=cH+r,\qquad 0\le r<H .
\end{gathered}
$$
Use one slack per inequality and sum squares of the equations.

## Why it works

CHECKED. The positive Pell ordinates for $a\ge2$ are $y_i$ from $(a+\sqrt{a^2-1})^i$, $i\ge1$, since no positive solution lies strictly between $1$ and this fundamental unit. They obey $y_0=0,y_1=1,y_{i+2}=2ay_{i+1}-y_i$, hence $y_i\equiv i\bmod(a-1)$. Consecutive ratios lie in $[2a-1,2a]$ and at $bu$ dominate $b$ times those at $u$ by the ratio recurrence. Since $v<u^u<(2u-1)^{u-1}$ (check $4$ and increasing $(2-1/u)^{u-1}/u$), both indices are $<u$ and so equal $n+1$ by congruence.

Thus $b^n\le F/H\le b^n(1+1/(2u-1))^n$. First $c\ge b^n$, then the overshoot is at most $cn/(2u-1-n)<1$ by a geometric series. Conversely for the intended $c$ both log ordinates are at most $n\log(2bu)\le3(\log u)^2/(\ell\log2)<\log v$. The quotients are nonnegative since $y_{n+1}\ge n+1$. Natural square roots, division and all slacks are unique. For $n=0$ both ordinates equal one.

## Limits

The upper growth bound gives soundness even for a wrong output, the lower one gives existence only after setting the intended output. No monotonicity is required. A many-witness definition of $g$ would propagate its multiplicity.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no use apparent. The cutoff controls arithmetic witness multiplicity. It gives no bound on the physical density of states.
