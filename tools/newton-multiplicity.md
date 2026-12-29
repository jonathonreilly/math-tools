---
name: Integer spectral multiplicities from an entire Newton determinant
does: Upgrade a positive Hausdorff moment functional to a trace spectrum plus a possible mass at zero.
use_when: A determinant is entire but positivity alone would allow fractional multiplicities.
kind: rigidity
field: Moment problems
status: proved
checked: CHECKED by the Stieltjes transform and its residues (assistant)
source: https://hexagonmath.org/pdf/2612.07477v1 Lemma 3.1 and Corollary 3.2, pp. 14–16
found: 2026-12-26
---

## Statement

PROVED independently of the paper's arithmetic claim. Let $\ell$ be a real linear functional on polynomials nonnegative on every polynomial nonnegative on $[0,1]$, $m_k=\ell(t^k)$. Put $\alpha_0=1$ and
$$(n+1)\alpha_{n+1}=-\sum_{j=0}^n\alpha_j m_{n-j}.$$
If $F(w)=\sum\alpha_jw^j$ is entire, there is a finite or countable multiset $x_i\in(0,1]$ with $\sum x_i<\infty$ and $r\ge0$ such that
$$m_k=r1_{\{k=0\}}+\sum_i x_i^{k+1},\qquad F(w)=e^{-rw}\prod_i(1-wx_i),\qquad r=\lim_{T\to\infty}\log F(-T)/T.$$

## Why it works

PROVED by successively dividing at the reciprocal of the limiting moment ratio. Any fractional remainder there, even signed, would force another division indefinitely.

CHECKED alternate argument. Positivity bounds $\ell$ in sup norm, hence it is represented by a positive finite measure $\mu$. For $|z|>1$ its Cauchy transform is $-F'(1/z)/(z F(1/z))$. This extends meromorphically away from zero. By uniqueness and Stieltjes inversion the measure away from zero is supported at its real poles (the continuation is real on real regular intervals). A zero of order $d$ at $1/x$ yields residue $dx$. The remaining mass sits at zero. The recurrence determines the product near zero and hence everywhere. Dominated convergence uses $\log(1+Tx_i)/T\le x_i$.

## Limits

No assertion of entireness from positivity. A mass $3/8$ at $1/4$ gives a factor of exponent $3/2$. An exponential factor is invisible to all $m_k$ with $k>0$. I did not verify the prime inputs or the claimed spectral identification.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Open as a diagnostic for a limit of trace data. Check whether $m_0$ loses mass into levels approaching zero in the transfer variable. A surviving $r$ kills a pure trace representation from just the positive limiting levels. This is a high-energy issue and cannot alone separate the vacuum.
