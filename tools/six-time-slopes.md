---
name: Recursive slope counting from six projections
does: Bounds the number of distinct slopes when each of several structured time samples takes few values.
use_when: Affine trajectories have distinct slopes and many disjoint sets of six rational observation times.
kind: counting
field: Additive combinatorics
status: proved
checked: CHECKED by Codex — midpoint reconstruction, collision injection, exponent recurrence and tensorization
source: https://github.com/Javilop/erdos-1094-smooth-blocks/blob/c7a4b7228ea44aac06945968e5636d793409f1ff/paper.pdf § on the large deficiency, Lemma 10, pp. 12–13
found: 2026-12-26
---

## Statement

PROVED. Let $M$ rational affine functions $x+vy$ have pairwise distinct slopes and take at most $N\ge1$ values at each of $6r+2$ distinct rational times. Suppose $r\ge0$ disjoint sextuples $(a,b,\tau,w,s,u)$ among them satisfy $a+2\tau=b+2w$ and $a+\tau=s+u$. Then $M\le N^{\alpha_r}$, where $\alpha_0=2$ and $\alpha_{j+1}=2-1/(7\alpha_j-5)$, tending to $(19+\sqrt{53})/14$.

## Why it works

Normalize the first $a,b$ to $0,1$. Use edges $(X,Y)=(f(0),f(\tau))$. Retain edges with at least $M^3/(64N^4)$ three-step walks joining their ends. Fewer than $M/4$ fail, since $m$ rejected edges alone give at least $m^4/N^4$ closed four-walks by two applications of Schwarz. With $\pi_d=X+dY,\lambda=s/u,\mu=w/(\tau-w)$,
$$\pi_\lambda(X,Y')-(\lambda/\mu)\pi_\mu(X',Y')+(\lambda/\mu)\pi_{1/\lambda}(X',Y)=X+Y/\mu.$$
This determines the midpoint since $\tau-w=1/2$. Choose one edge per midpoint. The three values determine that edge and both inner vertices. Thus at most $64N^7/M^3$ midpoints survive.

Pair retained functions with common intercept $x$ and slopes $y,z$. For $h=y-z$ let $d_h=\max_q|S_q\cap(S_q+qh)|$ over remaining times with value sets $S_q$. Then $\sum d_h\le(6r+2)N^2$ for the step $r\to r+1$, and induction gives $\ll_r d_h^{\alpha_r}$ pairs per $h$. Discard $d_h\le D=c_r(M^2/N^3)^{1/(\alpha_r-1)}$ with $c_r$ small. There remain $\gg M^2/N$ pairs using $\ll_r N^2/D$ differences.

CHECKED. For equal images $(2x+y,x+z)$ of two pairs, $h_1,x_1,x_2+y_2$ determine $z_2=x_2+y_2-x_1-h_1$, hence the second function and both pairs. Schwarz gives $M^7D\ll_r N^{14}$. Substitution yields the recurrence. Encode arbitrary $m$-tuples by sums weighted by powers of one integer avoiding finitely many slope-collision roots. Take $m$th roots to remove constants.

## Limits

Reusing times after restriction invalidates induction. Repeated slopes break reconstruction. I did not audit the complete exceptional-binomial enumeration.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Transfer energies need not have the required affine dependence. 
- Kakeya projection bounds (2026-12-26) · ARGUED, untested. Test a rational discretization first. In a thickened model near-equal slopes can destroy the exact collision bound.
