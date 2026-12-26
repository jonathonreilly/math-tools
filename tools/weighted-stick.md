---
name: Weighted permutation cycles by prefix overshoot
does: Couple ranked cycle masses to Poisson–Dirichlet with an explicit second-moment cost.
use_when: A uniform reconnection acts on blocks of unequal positive sizes.
kind: comparison
field: Random permutations
status: proved
checked: Size bias, residual telescoping and the variance split by hand (Codex)
source: https://hexagonmath.org/2612.08069v1 §3, Lemma 3, p. 3
found: 2026-12-26
---

## Statement

PROVED. For $n\ge1$ deterministic weights $w_i>0$, put $W=\sum w_i$, $S_2=\sum w_i^2$, $H_n=\sum_{k\le n}1/k$. For a uniform permutation, rank its cycle weight sums divided by $W$ and pad by zeros. There exists a coupling to the ranked fragments of a unit stick cut successively at independent uniform fractions of the remainder, with expected $\ell^1$ error at most $4H_nS_2/W^2$.

## Why it works

CHECKED. In a fresh random order take the shortest prefix reaching a uniform mass cut. A given $k$-set $B$ has chance $w(B)/(Wk\binom nk)$, exactly a size-biased cycle. Repeat on the remainder. The last label conditional on $B$ is weight-biased, so mean overshoot is $V/(2Y)$ with $Y=w(B), V=\sum_B w_i^2$. If the ideal residual exceeds the actual by $d$, after fraction $U$ and overshoot $a$ this becomes $(1-U)d+a$. Piece error is at most $Ud+a$. Summing yields at most twice total overshoot, even including the leftover ideal tail. Sorting only helps.

For a uniform $k$-subset, $\mu=kW/n$, $\mathrm{Var}(Y)\le kS_2/n$. On $Y\ge\mu/2$ use $2V/\mu$, otherwise $V/Y\le Y\le\mu/2$ and Chebyshev. Thus $\mathbb E[V/Y]\le4S_2/W$. Each $k$ contributes with expected cycle count $1/k$.

## Limits

Requires uniform reconnection conditional on the weights. Concentrated weights can make the estimate vacuous. I did not check the dense directed graph extension.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. Even perfect reconnection statistics do not bound the total winding weight. A single block carrying macroscopic weight defeats the error estimate.
- Macroscopic loops in random interchange (2026-12-26) — ARGUED. Condition on excursions and test conditional uniformity of reconnection before using the estimate. Untested.
