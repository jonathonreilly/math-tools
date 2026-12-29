---
name: Stopped beta mixtures with prescribed tail order
does: Construct two monotone order rules with identical survival curves and tune the mixing tail.
use_when: Finite-support uniqueness appears to persist on an infinite support and the allowable ranks grow slowly.
kind: counterexample
field: Probability and statistics
status: proved
checked: Posterior law, sign of cancellation and boundary coin by Codex
source: https://github.com/wwLoverZP/math-drafts-ai-assisted/blob/29f9e10e53fa6648b5ef15b8de694bb1c08bccd2/04_ATIVACAO_LATENTE/manuscript.pdf pp. 11–13, Theorem 4.4, construction and equation (13)
found: 2026-12-26
---

## Statement

PROVED construction direction. Let $b_1=1$, $b_{n+1}-b_n\in\{0,1\}$, $b_n\le\lceil n/2\rceil$ and $v_n=\min_{j\le n} b_j/j\to0$. For each integer $h\ge1$ there is a full-support law $p$ on nonnegative integers with $\Pr(N>n)\asymp_h v_n^h$ for large $n$, and two rules differing first at $2h$ for which
$$p_0+\sum_{n\ge1}p_n\Pr(\operatorname{Bin}(n,x)<r(n))$$
agrees for all $0\le x\le1$. For either rule both $r(n)$ and $n+1-r(n)$ are nondecreasing and at least $b_n$.

## Why it works

Take $U\sim\operatorname{Beta}(h,h+1)$ and iid Bernoulli trials conditional on $U$. With cumulative successes $C_t$, stop at $n=2h+t$, $t\ge1$, when $h+C_t=a_n=\max(h+1,b_n)$. If $a_{n+1}=a_n+1$ stop there only on an independent fair heads. This leaves a path to the next higher boundary. Every date has positive probability. CHECKED. For stop $L=n$, every admitted path has the same exponents in its likelihood. The posterior is $\operatorname{Beta}(a_n,n+1-a_n)$. Subtract the reflected beta CDF from the original and disintegrate over $L$. The resulting binomial band at $2h$ is the mixture of the later bands. Take ranks $(h+1,h)$ at $2h$, then $(a_n,n+1-a_n)$, using the common central lower rank before. Put mass $\lambda\in(0,1/2)$ at $2h$, $\lambda\Pr(L=n)$ later and split the rest positively over earlier counts.

Survival forces $C_{n-2h}\le a_n-h$. Integrating the binomial probabilities against the beta density bounds its probability by $O_h((a_n/n)^h)$, then minimize over earlier dates. Conversely a stop by $n$ requires an empirical success fraction at least $d=v_n/(h+1)$. Conditional on $U=u$, partition by the last crossing of this level. Exchangeability up to that crossing bounds its probability by $u/d$. Integrate over $u\le d/2$.

## Limits

This chooses the law. It does not prove nonuniqueness for prescribed weights. The coin uses the next boundary increment. Ignoring the look-ahead can leave a missing stopping date. The paper's converse for general integrability functions was not fully checked.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct transfer seen. The example warns that finite identifiability need not survive unbounded complexity, but beta mixtures are not the transfer spectral measure.
