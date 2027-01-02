---
name: Separating hypergeometric moments by remote digits
does: Prove that three analytic coefficients in a moment identity vanish by changing only high base-p digits.
use_when: A terminating deformation leaves two rising-factorial moments and an analytic boundary term.
kind: rigidity
field: p-adic analysis
status: proved
checked: CHECKED the valuation thresholds, including split primes, and the continuity argument by hand. Pole removal for the original deformation was not rederived.
source: https://hexagonmath.org/2612.09698v1 §3, Separation by digits, and §5, Exact division and the affine law
found: 2026-12-29
---

## Statement

PROVED. Let $p>3$ be prime, $U_l=(2/3)_l/l!$, $V_l=(1/3)_l/l!$, where $(a)_l$ is rising. For restricted power series $c,d,e$ over $\mathbb Q_p$, if
$$c(2l+1)U_l+d(2l+1)V_l=e(2l+1)\quad(l=0,1,\ldots),$$
then $c=d=e=0$. CHECKED. The same conclusion holds as functions for continuous coefficients on $\mathbb Z_p$.

## Why it works

At each $p^j$ the rising numerator contributes one excess multiple precisely if $l\bmod p^j$ exceeds the least residue of $-a$. For the two parameters the thresholds are $\lfloor p^j/3\rfloor,\lfloor2p^j/3\rfloor$. Fix $l_0$ and append digits $p-1$ in positions $N$ to $2N-1$ for large $N$. Both valuations grow by at least $N$ while the arguments converge to $2l_0+1$, so $e$ vanishes by density.

Now fill position $j-1$ there with $(p-1)/2$ only if the threshold for $1/3$ is lower, and zero otherwise. The middle digit puts the residue strictly between the thresholds as $1/3<(p-1)/(2p)<(p+1)/(2p)<2/3$. Every even $j$ works. Thus $V_l/U_l\to0$, forcing $c=0$, then $d=0$. A first nonzero Taylor term would dominate near zero.

In the paper a quadratic shift with leading coefficient $-1/3$ leaves an affine remainder. Marking the quadratic term in the inverse of $X-X^2+X^3/3$ produces these two moments, so both remainder coefficients vanish.

## Limits

The identity must persist along the altered digits. A finite table or validity at just the powers of $p$ gives no such access.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct use. The separation needs a topology in which distant digits have negligible effect on coefficients while forcing very different moment sizes.
