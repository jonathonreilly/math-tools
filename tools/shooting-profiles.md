---
name: Realizing ordered shooting maps with one nonnegative polynomial
does: Implements a finite sequence of positive flows with a linear degree budget and convergence of derivatives.
use_when: A scalar equation must retain one prescribed sign-changing coefficient while its return map is varied.
kind: construction
field: Polynomial differential equations
status: proved
checked: CHECKED by Codex — degree, scaling, both substitutions and localization by hand
source: https://hexagonmath.org/2612.09712v1 §3, shooting problems and realization lemma
found: 2026-12-28
---

## Statement

PROVED. Let $g$ be a real polynomial having strictly opposite signs on two open subintervals of $(0,1)$ separated by a cut. On each side traverse between the cut and its endpoint in the direction $\epsilon_i=\pm1$ for which $-\epsilon_i g>0$ on the chosen subinterval. Fix one kernel $K(z,h)=1/(z+h)$ or $K(z,h)=\sqrt{z+h^2}-h$. On each side specify a finite sequence of maps from $-\infty$ to $+\infty$ for $dZ/dv=c_iK(Z,Q_i(v))$, $Z(-\infty)>0$, $c_i>0$. The $Q_i$ are globally nonnegative polynomials of positive even degree at most an even $m$. For total length $L\ge1$ there exist $H_N\ge0$ on $[0,1]$ of degree at most $L(m+2)$ vanishing at both ends such that the two shooting maps of
$$Z'=-Ng(t)K(Z,H_N(t))$$
converge to the respective ordered compositions in $C^1$ on compact positive initial intervals.

## Why it works

CHECKED. Use distinct nodes $t_i$ in traversal order, $w_i=c_i/|g(t_i)|$, and sum
$$\frac{t(1-t)}{t_i(1-t_i)}\prod_{j\ne i}\left(\frac{t-t_j}{t_i-t_j}\right)^{m+2}Q_i(\epsilon_i N(t-t_i)/w_i).$$
Near node $i$ the rescaling $t=t_i+\epsilon_i w_i v/N$ suppresses other terms by $N^{-2}$. The local reciprocal $1/(1+H_N)$ is bounded by a multiple of $1/(1+v^2)$, and off the neighborhoods $H_N\gtrsim N^2t(1-t)$, costing $O(\log N/N)$ in integrated speed. On compact positive state intervals this controls two state derivatives too. Continuous dependence for the equation and its first variation gives the claim by continuation along the limiting graphs.

For $x'=Ax^3+Bx^2$ the first substitution $x=\sqrt N/(Z+H_N)$ gives $A=g$, $B=-H_N'/\sqrt N$. The second $x=N/(2\sqrt{Z+H_N^2})$ gives $A=-P(P'+g)$, $B=g$, $P=2H_N/N$.

## Limits

Transverse intersections persist. Multiple contacts need additional analysis. Degree stays bounded but coefficient size need not. The paper's long word counts and global upper bounds were not verified.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — No direct use. Wilson dynamics have no available free polynomial profile with this sign choice.
- Hilbert's sixteenth problem, limit cycles (2026-12-28). ARGUED, open. Test whether these two shooting branches can be suspended in a polynomial planar field with controlled degree before transferring any count.
