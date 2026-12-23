---
name: Dyadic averaging with the square root of the slack
does: Converts a surface-order cube excess and translation control into a weighted error of order two thirds.
use_when: Coarse averages have a one-sided bound and the test function varies slowly in L2.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex, scale balance and absorption by hand
source: https://arxiv.org/pdf/2612.32660v1#page=14 (§3.5, Lemma 3.5)
found: 2026-12-22
---

## Statement

PROVED. Let $0\le W\le C$ be measurable on $\mathbb R^n$, $0\le v\le C$. Suppose every cube $Q$ of side $L\ge1$ has average of $W$ at most $v+C/L$. Let $\|g\|_2\le2$ and $\|g(\cdot+z)-g\|_2\le t(1+|z|)$ for all $z$, $t\ge0$. Then
$$\int |g|^2W\le v\|g\|_2^2+C'(C,n)t^{2/3}.$$

## Why it works

PROVED. With $E_j$ dyadic averaging on side $2^j$, put $d_j=\int |g|^2(E_jW-v)$ and $R_j=v+C2^{-j}-E_jW\ge0$. Translation control gives $\|g-E_jg\|_2\lesssim 2^jt$ by averaging squared increments. Replacing $g$ by $E_0g$ costs $O(t)$ at the first comparison. The norms of $g\sqrt{R_j}$ and $g\sqrt{E_{j+1}R_j}$ agree after replacing $g$ by $E_{j+1}g$. Thus before replacement their difference costs $O(2^jt)$, and the first norm squared is $C2^{-j}\|g\|_2^2-d_j$.

CHECKED. Assume $d_0>0$ and $0<t<1$. Squaring back and summing to $m$ gives $D\lesssim 2^{m/2}t+2^mt\sqrt D+2^{2m}t^2$ for $D=\max_{j\le m}|d_j-d_0|$. Absorb half of $D$ by Young, choose $2^m\asymp t^{-2/3}$ and use $d_m\le4C2^{-m}$. The other cases follow by the trivial bound or taking a limit.

## Limits

The nonnegative slack is crucial. One scale alone balances $L^{-1}+Lt$ at order $\sqrt t$. Constants here need uniform control in the ambient dimension.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open for localized error terms only. Test a spatial density of a signed blocking remainder after a common counterterm. A one-sided cube estimate must hold on every dyadic subcube. Even then an intensive error of order $t^{2/3}$ paid at every one of $D^4$ sites needs $t=O(D^{-6})$ just to remain bounded.
