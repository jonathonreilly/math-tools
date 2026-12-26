---
name: Finite renewal dual for a triangular window
does: Reproduce every translate of a one-sided ramp on a finite interval with an explicit boundary energy.
use_when: Cauchy–Schwarz loses a boundary term of the same order as the desired improvement.
kind: bound
field: Additive combinatorics
status: proved
checked: CHECKED by Codex by integration by parts and the exact variance decomposition.
source: https://arxiv.org/pdf/2612.41028v1 — §2.1 Lemma 1, §2 Lemma 3 and §3 Theorem 2
found: 2026-12-26
---

## Statement

PROVED. For $D\ge0$, $B=D+1$, put $p(x)=2(1-x)\mathbf1_{[0,1]}(x)$ and $U(x)=0$ for $x<0$. For $x\ge0$ take
$$U(x)=\sum_{k=0}^{\lfloor x\rfloor}(-1)^k (x-k)^k e^{x-k}/k!,\quad E(x)=U(x)-2x-2/3$$
with the zeroth power one. Define $T(x)=(U(B-x)-U(B-x-1)-1)\mathbf1_{[0,B]}(x)$. For every $a\in[0,D]$, $\int p(x-a)T(x)\,dx=1$ and
$$\|T\|_2^2=D+2/3+2E(B)-\int_{B-1}^B(E(y)-E(B))^2\,dy.$$
For $A\subset\{1,\ldots,N\}$ of size $k$ with at most $\gamma\ge1$ representations of each positive difference, let $k_j$ count elements of residue $j$ modulo $q\ge2$. Taking $H>0,D=(N-1)/H$ gives
$$\sum_j(k_j-k/q)^2\le \|T\|_2^2\left(\gamma H/q+4(k-\gamma)/3+\gamma q/(2H)\right)-k^2/q.$$

## Why it works

CHECKED. $U'=U-U(\cdot-1)$ almost everywhere on the positive axis and $U(y)-1=\int_{y-1}^y U$. Integrating the ramp against $U'$ by parts gives 2 before the unit subtraction. Squaring $U'-1$ and using $2UU'-(U')^2=U^2-U(\cdot-1)^2$ gives $B-\operatorname{Var}_{[B-1,B]}U$. The linear part has variance $1/3$. The renewal identities $\int_0^1 E(B-u)du=E(B)=\int_0^1(2u-1)E(B-u)du$ give the cross term $-2E(B)$ in the variance.

Sum the Cauchy–Schwarz inequalities for the ramps shifted by $(a-1)/H$ separately in each class. Only multiples of $q$ survive. The source bounds $2\sum_{i\ge1}K(i/h)\le h-4/3+1/(2h)$ for $h=H/q$, $K(x)=(4/3-2|x|+2|x|^3/3)\mathbf1_{|x|\le1}$, by completing squares in the fractional part.

## Limits

The ramp is asymmetric. The signed endpoint correction need not be negligible for small $D$. The source's rational remainder certificate and full numerical constants were not replayed.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. Translation reproduction controls a linear sum in a positive quadratic energy. A signed difference of logarithmic pressures has no such representation here.
- Erdős’s finite Sidon set problem (2026-12-26) — Worked in the source for the upper error term and residue discrepancy. This does not decide the optimal error order.
