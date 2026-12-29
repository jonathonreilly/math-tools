---
name: Counting forbidden patterns with asymmetric local flip rates
does: Give a uniform lower bound on the fraction of valid binary assignments using average incident loads and weighted multiple intersections.
use_when: Rare forbidden patterns have uneven signs and a few variables of high degree, so balancing every raw degree is expensive.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex on the two blocking probabilities, cancellation of rate costs and worst-pattern average.
source: https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/sparse.pdf Theorem 1, p. 1, §§2–6, pp. 3–13, especially (7)–(11)
found: 2026-12-28
---

## Statement

PROVED. Fix $0<\rho\le1,c>0,0<\epsilon<1$. On $N$ binary variables let $\mathcal H$ be a finite nonempty family of distinct $m$-sets. Each $F$ forbids one configuration and optionally its complement, $a(F)=1$ or $2$. Write $d_v$ for incidence degree, $q=2^{1-m}$, $\mu=2^{-m}\sum_F a(F)$. If
\[
 \max_F\sum_{\substack{G\ne F\\|G\cap F|\ge2}}2^{-|G\setminus F|}\le e^{-cm^\rho},
 \qquad \max_F\frac q m\sum_{v\in F}d_v\le (1-\epsilon)\frac{\rho}{2}\log m ,
\]
then the fraction of valid assignments is at least $\exp(-(1+o(1))\mu)$ uniformly as $m\to\infty$, with natural logs. This is sharp for the minimum over patterns with given $a(F)$.

## Why it works

Set $\eta=\epsilon/100,\ w=\lfloor m^{\rho/2}\rfloor$. Leave only variables with $qd_v\le(1-80\eta)\log w$ free with probability $w/m$, fixing all others fairly. Local exclusions give residual clauses of size $s\in[\eta w,8w]$, high incidence girth and load at most $(1-70\eta)\log w$ per forbidden sign with weights $r_E=2^{1-s}$. Give each free bit one possible offer, probability $u=w^{-1-8\eta}$ in each of $2T$ rounds, $T=\lceil w^{1-30\eta}\rceil$, and no offer otherwise.
 
In round $t$ set $x=w^{-t/T}$ through $T$ then zero. For offered bit $c$ count blocking clauses $B$ currently satisfied there. In the first phase all others must fail and have no current offer. In the second all others must fail or have a current offer. Flip with probability
\[
 \frac{w^{-1+40\eta}x^B}
 {\prod_{E\text{ satisfied at this bit}}[1-(1-x)r_E(1\mp u)^{s_E-1}]},
 \qquad 0^0=1 ,
\]
minus first and plus second. The product ranges over incident clauses whose forbidden bit at this site is $1-c$. The load bound keeps this a probability. CHECKED since an offered variable is still fair just before its only offer, the two ideal blocker probabilities per other bit are $(1-u)/2$ and $(1+u)/2$. Thus the denominator approximately cancels the mean of $x^B$ on separate branches. Keep the same factors when deleting a parent. The forward and backward log rate ratios have opposite signs for opposite starting colors. Their expected costs cancel up to branch errors. Use [path reversal](reverse-update-cost.md), then [local repair](activation-repair.md).

## Limits

The proof controls signed expectation before taking absolute values. Branch independence and small responses to deletion require the preparatory restriction. I did not recheck every exponent in the local exclusions or cooling estimates. CHECKED random independent forbidden patterns give expected valid fraction $\prod_F(1-a(F)2^{-m})$, establishing the worst-case upper comparison only.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED the count itself does not transfer. Neighboring Wilson interactions overlap and are not rare forbidden binary patterns. The reverse path cost is the separable part worth testing.
- Erdős 1029 and Property B (2026-12-28) — PROVED for linear hypergraphs the first load vanishes and $\sum_{v\in F}d_v=m+\deg(F)$. The source obtains the logarithmic gain in allowable degree, and applies the weighted form to clique patterns.
