---
name: One sign coupling on an entire coefficient subspace
does: Realize a linear comparison of Bernoulli sums by a single conditional expectation simultaneously for all coefficients.
use_when: Choosing a new coupling for each direction would lose joint control of maxima.
kind: comparison
field: Probability in Banach spaces
status: proved
checked: CHECKED the conditional lifting and closed-constraint argument using the paper’s comparison theorem.
source: https://arxiv.org/pdf/2612.36381v1#page=5 PDF pp. 5–6, §3, linear maps on arbitrary subspaces and coupling theorem
found: 2026-12-28
---

## Statement

**PROVED.** Let $H\subset\ell_2(\mathbb N;\mathbb R)$ be any linear subspace, $T:H\to\ell_2$ linear, $B_t=\sum_j t_j\varepsilon_j$ with independent fair signs. Assume $\|B_{Tt}\|_{2k}\le D\|B_t\|_{2k}$ for every $t\in H$ and $k\ge1$, $D>0$. There are two sequences $\varepsilon,\delta$, each marginally product fair signs, such that for every $t\in H$ in $L^2$
$$ E[\sum_j t_j\delta_j\mid\varepsilon]=\frac1{64\sqrt3D}\sum_j (Tt)_j\varepsilon_j.$$
A coupling with denominator $L>0$ conversely gives comparison by $L$ in every $L^p$, $1\le p<\infty$.

## Why it works

**CHECKED.** Stack finitely many $Tt_i$ sums into $X$ and the corresponding $t_i$ sums into $Y$. Linearity supplies every projection inequality. Apply the paper's convex comparison and martingale coupling. Lift the pair by independently sampling the sign sequences from the laws conditional on their respective vectors. Given $X$, the first sequence is independent of $Y$, so conditioning on the full first sequence still works. Couplings form a weakly compact set. Each coefficient condition is closed when tested against bounded cylinder functions because the two fixed marginals give uniform $L^2$ truncation errors. Finite intersection gives one coupling. Conditional Jensen proves the converse.

## Limits

For uncountable $H$ this asserts individual $L^2$ identities for the same law, without a pathwise simultaneous version. I used the paper's comparison theorem without independently deriving its numerical constant.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · A coupling of center signs alone also works in abelian models. Reject as a standalone gap argument. No use seen without control of the noncommuting conditional law.
