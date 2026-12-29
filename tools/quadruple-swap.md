---
name: Reweighting a quadruple sum by the exchanged pairing
does: Change a positive energy kernel off its diagonal while conserving the total by a weighted involution.
use_when: Two ways to pair an additive quadruple induce different distances but preserve its total.
kind: comparison
field: Harmonic analysis
status: proved
checked: CHECKED the finite identity and exact window factor by hand. Constructed a counterexample to (2) as printed. No variance constants or computer certificates verified.
source: https://github.com/pxawtyy/math/blob/8cfa7f518609080d224b51427bc765d32bd3c69a/Erdos28/papers/paper6/paper6.pdf Theorem 1.1, §3.1–3.2, pp. 6–7
found: 2026-12-28
---

## Statement

PROVED (off-diagonal algebra). For symmetric $K$ on $[1,\infty)^2$, define off the diagonal
\[
(JK)(u,v)=\frac2{|u-v|}K\left(\frac{u+v+2}{|u-v|},\frac{u+v-2}{|u-v|}\right).
\]
Then $J^2=I$ there and $JK_0=K_0$ for $K_0=4/(u+v)$. On any finite collection of nonnegative additive quadruples $a+b=c+e=n$ closed under swapping $c,e$, omit $a=c$ and $a=e$. Put $d=|a-c|, u=(a+c)/d, v=(b+e)/d$. For arbitrary weights invariant under the swap, the weighted sum of $K(u,v)/d$ is unchanged by $K\mapsto JK$. Thus if $K+JK=2K_0$ it equals the sum for $K_0$.

CHECKED replacement for the window calculation. If $A\subseteq\mathbb N_0$ has ordered representation counts bounded by $M$, let $1<Y<Z$, $I=[Y,Z]$, $W=\log(Z/Y)$. In the full quadruple sum over $A$ with $a>c$ (including $a=e$), one has
\[
 \frac1W\sum \frac{K(u,v)}d\big(e^{-2n/Z}-e^{-2n/Y}\big)
 =\frac1W\sum_{a,b,c,e\in I}\frac{K(u,v)}d+O_M(C/W)
\]
for $|K|\le C K_0$. Both sums still require $a+b=c+e$ and $a>c$. The cutoff on the right is on **all four** positions. For the swap, separate $a=e$ and symmetrize the orientation using $(a,b,c,e)\mapsto(c,e,a,b)$.

## Why it works

CHECKED. $|u-v|=2|a-e|/d$. After swapping, the two arguments are the displayed pair up to order. The prefactor is exactly the ratio of the old and new distances and reciprocates on a second swap. The same is true on absolutely summable families. In a log-window $[T_1,T_2]$ the integral of $4e^{-dt(u+v)}dt$ is $K_0(u,v)(e^{-2nT_1}-e^{-2nT_2})/d$, with an invariant multiplier.

CHECKED. Estimate the absolute cutoff errors using $K_0/d=2/n$. Since $|A\cap[0,L]|\ll_M\sqrt{1+L}$, at each $1/Z\le t\le1/Y$ the sum of $e^{-2nt}$ over quadruples with at least one position outside $I$ is $O_M(\sqrt{Y/t}+e^{-tZ}/t)$. Choose the bad position and its partner, then there are at most $M$ complementary pairs. Integrate to get $O_M(1)$. For the restricted sum, removing the lower time cutoff costs $O_M(1)$ since $n\le2Z$ and each sum occurs at most $M^2$ times. Removing the upper cutoff costs $O_M(1)$ by summing $e^{-2n/Y}/n$ for $n\ge2Y$. These estimates justify the replacement even with a bounded signed multiplier.

## Limits

CHECKED failure of the unwindowed RHS of (2), p. 6. Even with bounded ordered representation counts the full sum there can diverge. Build a Sidon set by appending for arbitrarily large successive odd primes $p$ the blocks $4p^2+2pi+(i^2\bmod p)$, $0\le i<p$, taking $p$ larger than every old element. Positive intra-block differences determine $i-j$ by nearest multiple of $2p$, then $i+j$ modulo $p$, hence the pair. They exceed old differences and are below $2p^2$. New-to-old differences exceed $2p^2$ and are distinct since new spacing exceeds old width. For each new pair $a>c$, its diagonal term in the sum over $d$ is $2/(a+c)>1/(6p^2)$, so every block adds a fixed positive amount. The finite-window left side stays finite. The swap excludes precisely such diagonals. Keep the window, and treat excluded configurations separately. The later claimed bound is not certified here.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Worth trying on the four replica endpoints. Keep an exchange-invariant weight and search for an antisymmetric correction with a positive character expansion. Test on the trivial and fundamental sectors first. If the reweighted term has the same sign for U(1) and needs no group-specific input, it cannot suffice.
- Erdős–Turán (2026-12-28) · ARGUED. The finite algebra can be used in variance bounds after proving the cutoff and diagonal estimates.
