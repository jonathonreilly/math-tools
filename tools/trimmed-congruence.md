---
name: A two-trace bound after discarding positive directions
does: Controls a quadratic trace score after a congruence from separate trace allowances on its factors.
use_when: A few uncontrolled positive eigenvalues survive while the test matrix can concentrate on the remainder.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex — scalar tangent and min–max comparison by hand
source: https://hexagonmath.org/2612.09714v2 §4 index lemma and §7 trace tests
found: 2026-12-28
---

## Statement

PROVED in the trace test argument. CHECKED finite form. Let $G$ be Hermitian. Keep its strictly positive part except for the $b$ largest positive eigenvalues (or all removed if fewer), calling the retained matrix $P$ with range projection $\Pi$. Suppose $\operatorname{rank}P,\operatorname{tr}P\le k$, $Y\le B^*GB$ Hermitian and $\operatorname{tr}(\Pi BB^*)\le kv$ for $2/3\le v\le1$. Then
$$\operatorname{tr}(2Y-Y^2)\le b+kv(2-v).$$
For $G=S+Q$ with $S\ge0$, $n_+(Q)\le b$, one may take $k\ge\max(\operatorname{rank} S,\operatorname{tr} S)$. The other input may use any Hermitian $J$ via $\operatorname{tr}(\Pi J)\le r\mu+\sqrt{r(d-r)}\sigma$ for $r=\operatorname{rank}\Pi$, dimension $d$, eigenvalue mean $\mu$ and population deviation $\sigma$.

## Why it works

CHECKED. The increasing function $U(t)=1-(1-\max(t,0))_+^2$ dominates $2t-t^2$. By min–max, at most $b$ positive directions of $G-P$ remain after pullback. Charge them one each and compare the remaining eigenvalues to those of $B^*PB$. The same comparison with $S$ proves the proposed $k$. On the retained space diagonalize $\Pi BB^*\Pi$ with eigenvalues $y_i$ and let $x_i$ be the diagonal of $P$ there. Concavity on the positive axis and diagonal averaging give an upper bound $\sum U(x_i y_i)$ after cycling the factors into a positive sandwich.

For $x,y\ge0$,
$$U(xy)\le 2v(1-v)x+2(1-v)y+v(3v-2).$$
For $v<1$ maximize the left minus its $x$ term to get $(1-v(1-v)/y)_+^2$ for $y>0$, zero at zero. Its tangent at $v$ dominates on the concave region $y\ge3v(1-v)/2$ and dominates the convex remainder by the endpoint test. At $v=1$ use $U\le1$. Sum the budgets. The deviation bound is Cauchy–Schwarz after centering both matrices.

## Limits

At $v<2/3$ the proposed tangent fails at zero. The rank and trace of $P$ alone cannot bound concentration of $B$. Unchecked inputs include mollified moments and numerical trace limits.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Open for signed sector comparisons only. First bound the positive index of unwanted sectors and the compressed test trace without already assuming a gap. A soft isolated mode can hide among the discarded directions.
- Simplicity of zeta zeros (2026-12-28). ARGUED, untested. Charge each reflected pair one direction before using an independent odd-multiplicity count.
