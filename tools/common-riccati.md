---
name: Common Riccati weight by a worst-case Rayleigh quotient
does: Decide whether finitely many differential inequalities admit one strict multiplier.
use_when: Separate weights succeed but a single choice must work at every point for every coefficient set.
kind: comparison
field: Spectral stability of shocks
status: proved
checked: CHECKED the square identity, shooting argument and two-piece counterexample by hand
source: https://hexagonmath.org/2612.05829v1 §§18.1–18.3 pp. 113–115, Thm 18.1
found: 2026-12-22
---

## Statement

PROVED. On a finite interval $(A,B)$ declare $A$ degenerate and $B$ either degenerate or a cutoff. Let $s$ denote distance to the nearest degenerate endpoint. For finitely many real triples continuous on each piece of a finite open partition assume $0\le a_i\le C/s$, $|r_i|\le Cs$, $|q_i|\le C$. Use continuous real $f$ on the closure, piecewise $C^1$ on open pieces, $f=O(s)$ at degenerate ends and $f(B)\le\Gamma$ at a cutoff, $0\le\Gamma<\infty$. Then
$$\max_f\operatorname{ess\,inf}_x\min_i(f'+q_i-a_i(f+r_i)^2)=
\min_{\iota}\inf_{v\ne0}
\frac{\int(|v'|^2/a+2rv'v+qv^2)+\Gamma v(B)^2}{\int v^2}.$$
Here $\iota(x)$ is any measurable index choice giving $a,r,q$. Omit the boundary term for two degenerate ends. Take locally absolutely continuous real $L^2$ tests with finite derivative energy, requiring $v'=0$ a.e. where $a=0$ and assigning zero cost there. A strict cutoff has the same supremum. Strict feasibility on open pieces is equivalent to a positive value.

## Why it works

Complete the square with $v'+a(f+r)v$, subtracting $(fv^2)'$. Energy gives at most square-root logarithmic growth at a degenerate end. Conversely shoot $f'=\eta+\max_i(a_i(f+r_i)^2-q_i)$ from a degenerate end in the norm $\sup |f|/s$. Choose an active index. Put $v'=-a(f+r)v,\ P=-fv$. Then $P'=rv'+(q-\eta)v$. A blowup forces a zero of $v$, and extension by zero gives quotient $\eta$. This is impossible below the infimum. At equality, variation by a constant would give $P=0$ at that zero, violating uniqueness. At the best level either the cutoff saturates or left and right solutions match. Otherwise continuity permits an increase (an upward jump is harmless in the square identity).

## Limits

CHECKED a genuine quantifier trap on $(0,1)$, both ends degenerate. Use $a=1/[x(1-x)]$, $r=0$, $q_1=-1/8$ on the left half and 1 on the right, $q_2$ reflected. The separate choices $\pm s/2$ have margins at least $1/8$. Switching to the smaller $q$ and taking $v=1$ caps the common margin at $-1/8$, attained by zero. A negative test against inflated coefficient intervals only refutes that enlarged requirement. No shock parameter tables replayed.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Open. For a proposed common running multiplier on the two tori, derive both coefficient triples at the same physical scale. Test the constant function first, then functions concentrated where the adverse branch changes. A nonpositive quotient kills that multiplier class. No such Wilson reduction established.
