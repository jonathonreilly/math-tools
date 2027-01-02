---
name: Thermal entropy as a positive integral of predicted force differences
does: Replaces a difference of log partition functions by an integral of nonnegative local force costs under a specified three-variable law.
use_when: A transfer square gives the joint law of opposite cuts and independent group heat flow commutes with invariant derivatives.
kind: comparison
field: Statistical mechanics and information theory
status: proved
checked: CHECKED the score identity, swap interpretation and volume factor by hand. The force integral remains unbounded on the target sequence.
source: https://github.com/DrEli7/yang-mills-lattice-notes/blob/a7fa11f2f02fb08e585f96cc972856a74cfb30cb/papers/heatinfo.pdf · Thermal entropy from noisy Wilson cuts, Theorems 2.1 and 5.2.
found: 2027-01-01
---

## Statement

**PROVED.** Use a faithful unitary representation of dimension $d$ of a nontrivial compact connected Lie group with a fixed bi-invariant metric. Use the four-dimensional periodic Wilson weight with log $W=(\beta/d)\sum\operatorname{ReTr}U_p$, $\beta\ge0$, even time $n\ge4$, spatial side $L\ge5$, $V=L^3$. For opposite spatial cuts $X,Y$ let $\mu$ be the first marginal and $f_t^x$ the density of the second conditional on $X=x$ after independent heat time $t$ on each second-cut bond. Let
$$ a_t(x,x')=\int\sqrt{f_t^x f_t^{x'}},\qquad B_t=\int a_t^2\,d\mu\,d\mu'.$$
Use probability $d\pi_t=B_t^{-1}a_t\sqrt{f_t^xf_t^{x'}}\,d\mu\,d\mu'\,dy$. Write $b_{e,t}(x,y)=E[\nabla_e^Y W\mid X=x,Y_t=y]$. Then
$$ 2\log Z(n)-\log Z(2n) = \frac12\int_0^\infty\sum_{e=1}^{3V} E_{\pi_t}|b_{e,t}(x,y)-b_{e,t}(x',y)|^2\,dt. $$

## Why it works

**PROVED.** Four square roots in $B_0$ give the doubled transfer cycle. The derivative of the affinity of two heat solutions is one quarter of their geometric-mean weighted squared score difference by integration by parts. Invariant differentiation through the Wilson integral and the heat kernel identifies each score with a conditional force. Integrate $B'_t/B_t$ up to $B_\infty=1$. For the tail after $u$ let $r=\|h_u-1\|_2^2$ for the one-link heat density and $36r<1$. It costs at most $2V[3r^4+(36r)^5/(1-36r)]$. A Haar rotation kills every term with a leaf, and the shortest surviving graph has four edges.

## Limits

**CHECKED.** The conditional expectation uses the actual field and noisy observation. The outer averaging is tilted. Only at zero noise is it an ordinary three-cut marginal on the doubled period. A small tail leaves the entire earlier range.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · High priority.** For $n=D,L=2D$, a sufficient integral budget for one representative bond is $1/(1200D^3)$ at the old threshold. Sum only a subset of noise times for a necessary test. A bound for one isolated noise level does not control the integral.
