---
name: Logarithmic return loop and flat barrier
does: A scalar control reaches both signs through a flat excursion that every positive even-power perturbation destroys.
use_when: A finite jet leaves a degenerate signed cost undecided.
kind: counterexample
field: Geometric control
status: proved
checked: Scaled cancellation, endpoint test and peak estimate by Codex (hand check)
source: https://hexagonmath.org/2612.05805v1 §§2–3, Theorem 1.1 and Lemma 3.1, pp. 2–5
found: 2026-12-22
---

## Statement

PROVED. From zero with measurable $|u|\le1$, put $\theta=(1+u)/2$, $q=2x^2c+y$, $Q=\theta q^2$. The system
$$x'=u,\quad c'=(1-u)x,\quad y'=\theta xc,\quad z'=Q-x^2y^2$$
reaches a neighborhood of zero in every positive time horizon. Add $\epsilon x^{2k}$ to $z'$, $k\ge1$ integer and $\epsilon>0$. At duration $\tau\le\min(1/8,(6\epsilon/((2k+1)2^kk!))^{1/8})$ every return to $x=0$ has $z\ge0$.

## Why it works

PROVED. Scale $(t,x,c,y)=(b\sigma,bX,b^2C,b^4Y)$. Move $X$ at unit speed to $-4$ then $1$. Continue to $e^L$ with $s=\log X$, $C=-(16+6s)X^{-5/2}$, $Y=(56+12s)X^{-1/2}+C^2/4$, $u=(1+C'(X)/X)^{-1}$. Return at $u=-1$ and reflect time with $x$ negated to close. CHECKED. In $\sqrt X(2X^2 C+Y)$ the $s$ terms cancel. Thus the positive cost is $O(b^9 L)$, while the return alone pays negative order $b^{11}e^{2L}L^2$. Fix $be^L$ small, then increase $L$. A small triangular excursion to $-h$ and back, reflected, gives positive height. Scale loops continuously. The other coordinates are steered by a final ramp and triangular excursions, since $R=c+x^2/2$, $S=R^2-c^2/2-2y$ satisfy $R'=x,S'=x^3$. An excursion of peak $\mathrm{sgn}(v)\sqrt{|v|}$ gives $(v,v|v|/2)$, and $v,v,-2v$ cancels the first change.

CHECKED barrier. Fix the actual peak $a=\max|x|>0$, $d=ae^{-1/(8a^2)}$, $U=(2+\tfrac12\log(1+x^2/d^2))^{-1}$, $W=U-x^2/2$. Add $(-xWy^2)'$ to $z'$. At $u=1,-1$ the unperturbed expressions are $q^2-Wyq+Dy^2$ and $(U-5x^2/2-D)y^2$, $D=x^2U^2/(x^2+d^2)$. Since $7a^2\le U\le1/2$, completing squares outside and inside $|x|<d$ bounds both below by $-2d^4c^2$. Affinity extends to all inputs. Use $|c|\le2at$ and $\int x^{2k}dt\ge a^{2k+1}/(2k+1)$ to dominate the flat error.

## Limits

The full input range matters. The cost uses $u=-1$ to remove the square on return. I did not verify the sharp inradius or switching asymptotics.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Open as a diagnostic. A cutoff-independent sign claim inferred only from finitely many perturbative coefficients should be tested against a flat remainder with the same jets. The example is no counterexample to a Wilson inequality.
- Finite determination of local controllability (2026-12-22) — PROVED counterexample in four dimensions.
