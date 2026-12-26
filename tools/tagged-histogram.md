---
name: Recovering coordinates from a tagged histogram
does: Build an unbiased estimator of an individual success probability from anonymous counts using several known tag probabilities.
use_when: Independent trials can be assigned distinct vectors of tag probabilities but only total counts are visible.
kind: construction
field: Algorithmic game theory
status: proved
checked: Codex checked the formal coefficient extraction, the grid and a two-trial specialization.
source: https://arxiv.org/pdf/2612.41106v1 §§3.1–3.2, pp. 7–11, Proposition 3.1 and (2)–(3)
found: 2026-12-26
---

## Statement

PROVED (estimator in Proposition 3.1). Give each of $n$ independent trials a distinct known vector $p_r\in[0,1]^d$ with $b_r=1-\sum_\ell p_{r\ell}>0$. It reports tag $\ell$ with probability $p_{r\ell}$, success with probability $b_ry_r$, and failure otherwise, $0\le y_r\le1$. Observe total successes $H$ and tag counts $B_\ell$. For a target $j$ put
\[
G(w)=\frac{H\prod_\ell(1-w_\ell)^{B_\ell}}{\prod_r(1-p_r\cdot w)},\qquad
L_j(z)=\prod_\ell\prod_{\xi\in S_\ell\setminus\{p_{j\ell}\}}\frac{z_\ell-\xi}{p_{j\ell}-\xi}=\sum_\alpha c_\alpha z^\alpha,
\]
where $S_\ell$ contains the distinct coordinate values. An unbiased estimator of $y_j$ is
\[
\frac1{b_j}\sum_\alpha c_\alpha\,\frac{\prod_\ell\alpha_\ell!}{|\alpha|!}[w^\alpha]G(w).
\]
Choose $d\ge1$, $m=\lceil n^{1/d}\rceil$ and tags from the grid $\{m,\dots,2m-1\}^d/(4dm)$ to get degree at most $d(m-1)$ and magnitude $\exp(O(dm\log(2dn)))$. A known omitted trial is removed from the products.

## Why it works

CHECKED. Marking one success in the expectation deletes exactly its own tag factor, giving $\mathbb E G(w)=\sum_r b_ry_r/(1-p_r\cdot w)$. Expanding a geometric series gives the multinomial to divide out. For two single-tag trials the linear combination $([w]G-p_2G(0))/(b_1(p_1-p_2))$ has mean $y_1$. The grid ensures $b_j\ge1/2$ and each linear factor has coefficient norm at most $8dm$. Replacing all signs by pluses and all variables by one formal variable bounds each degree-$l$ coefficient of $G$ by $n\binom{2n+l-1}{l}$.

## Limits

A large range makes unbiased recovery statistically expensive. Coincident tags cannot separate arbitrary inputs. Conditional dependence invalidates the factorization. The paper's additional equilibrium gadgets and hardness implications were not independently verified.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use seen. Site tags might probe a symmetrized product approximation. Check the coefficient of one tag against a two-site connected correlation. A nonzero term spoils the product identity, and the worst-case magnitude grows with system size.
