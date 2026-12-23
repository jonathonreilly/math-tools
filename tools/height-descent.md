---
name: Logarithmic differential descent for cancellation
does: Bounds the height scale of simultaneous local cancellation by discriminant and prime support costs.
use_when: Powers increase heights while adding no new prime divisors and ratios separate linearly.
kind: bound
field: Diophantine approximation
status: proved
checked: CHECKED by Codex, shorter-sum identity and support bookkeeping by hand
source: https://arxiv.org/pdf/2612.33319v1#page=2 (Theorem 2.1 and Lemmas 2.2–2.3, pp. 2–6)
found: 2026-12-22
---

## Statement

PROVED using a CITED arithmetic Jacobian theorem. Let $F$ be a number field of degree $d\le k$, $1\le s\le k$ integers, $x_i\ne0$ in $F$, $S=\sum x_i$, $H\ge0$. Use absolute logarithmic Weil height $h$, absolute values extending the ordinary rational ones and a place $v$. Suppose $h(x_i)\le kH$ and $h(x_i/x_j)\ge H$ for $i\ne j$. If $S=0$ or $S\ne0$ and **every** $\log|x_i/S|_v\ge H$, then for a total computable $C$,
$$H\le C(k)\left(1+d^{-1}\log|\mathrm{disc}(F)|+\tau_v+\sum_i R_F(x_i)\right),$$
where $\tau_v=0$ at infinity and $(\log p)/e_v$ over $p$ of ramification index $e_v$, and $R_F(x)=d^{-1}\sum_{\mathrm{ord}_{\mathfrak p}x\ne0}\log N\mathfrak p$ over finite primes.

## Why it works

PROVED. In a saturated counterexample all costs are $o(H)$. In the generated field over the ordinary rationals, pairwise distinct logarithmic differentials follow because algebraic ratios would have bounded height. Take a basis among the differentials and replace one column. The imported two-determinant estimate gives height $o(H)$ for the chosen coordinates $d_i$ of $d\log x_i$, but needs only a one-sided local bound for the corresponding coordinate $e$ of $d\log S$.

CHECKED. Pick a coordinate with $d_i\ne d_j$. Subtract $d_jS$ after differentiation to get $\sum_l(d_l-d_j)x_l=(e-d_j)S$ (right side zero if $S=0$). The surviving factors cost $o(H)$ since $R_F(a)\le2h(a)$, $|\log|a|_v|\le d h(a)$ for $a\ne0$. Thus the minimal counterexample descends, using separation on the scale of $H$. See [finite search](finite-search.md) for effectivity.

## Limits

No numerical bound on $C$ here. I did not verify the arithmetic event or formal replay. Differentiating inside an ordinary number field would give zero.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Wilson weights varying with the cutoff do not provide bounded-degree algebraic data with controlled prime support.
