---
name: Exchange certificate for the gamma transform
does: Propagate ultra log-concavity using the full degree in both binomial normalizations.
use_when: A palindromic polynomial is given by nonnegative gamma coefficients and the smaller normalization fails.
kind: algebraic
field: Enumerative combinatorics
status: proved
checked: CHECKED by Codex for the reindexing, edge term and failure at the next order
source: https://hexagonmath.org/2612.08349v1 · §1 and §2, main gamma theorem and pointwise inequality
found: 2026-12-26
---

## Statement

PROVED. Let $n\ge0$ be integral, $\gamma_k\ge0$ for $0\le k\le\lfloor n/2\rfloor$ with interval support and $V_k=\gamma_k/\binom nk$ log-concave. Extend V by zero. Then the coefficients $h_a$ of $\sum_k\gamma_k x^k(1+x)^{n-2k}$ have interval support and $c_a=h_a/\binom na$ is log-concave. For $1\le a\le b=n-a$ put $w(k)=\binom ak\binom bk/\binom{n-k}k$ for $0\le k\le a$ and zero otherwise. In fact
$$c_a^2-c_{a-1}c_{a+1}\ge\frac{b+1}{2a}\sum_{i,j=0}^a\frac{w(i)w(j)(j-i)}{n-i-j+1}(V_{i+1}V_j-V_iV_{j+1}).$$

## Why it works

Write $c_a=\sum w(k)V_k$ and denote the neighboring weights by $w_-,w_+$. PROVED in the pointwise lemma. Bound $2w(i)w(j)-w_-(i)w_+(j)-w_-(j)w_+(i)$ below by
$$\frac{b+1}a\frac{(j-i+1)w(i-1)w(j)+(i-j+1)w(i)w(j-1)}{n-i-j+2}$$
through index a+1 (double endpoint read as zero). CHECKED. At $j=a+1$, $i\le a$, the right side is $-w_-(i)$ since $w(a)=1$. Multiply by $V_iV_j$, shift the first index down and average with the transposed sum. The signed exchange is nonnegative by decreasing ratios. Support is a union of nested intervals.

## Limits

CHECKED. For n=4 and γ=(1,50,1000), order five permits equality, while $54^2/16<1106/6$. The source checks the interior weight bound by polynomial expansion. I did not replay its 194-coefficient calculation or its Lean proof.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No evident use without a nonnegative palindromic expansion of the required trace and a ratio estimate stable in the cutoff.
