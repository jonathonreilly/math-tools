---
name: Multiplying small correlations by conditional centering
does: Force one factor of smallness per separated region plus an explicit factorization error.
use_when: An observable has small conditional means whenever any one of several regions is forgotten.
kind: decay-and-gaps
field: Constructive field theory
status: proved
checked: All-subsets expansion and an explicit finite error (Codex, by hand)
source: https://hexagonmath.org/2612.08012v1 §3 Lemma 3.2 pp. 6–7 and Appendix B.1
found: 2026-12-26
---

## Statement

PROVED as the density expansion of Lemma 3.2. CHECKED sufficient version with constants. Let $\pi$ be a row law on coordinates $S=B\sqcup A_1\sqcup\cdots\sqcup A_n$, $n\ge1$. For a coupling of two rows with that marginal, let $g_D$ be the density of their restriction to $D$ relative to $\pi_D\otimes\pi_D$, lifted to all coordinates. Assume $|g_B-1|,|g_{B\cup A_i}-1|\le\eta\le1/4$ almost everywhere and
$$g_S=(1+\delta)g_B^{1-n}\prod_i g_{B\cup A_i},\qquad |\delta|\le\epsilon.$$
For $f\in L^2(\pi)$ put $m_i=\|\mathbb E_\pi(f\mid S\setminus A_i)\|_2$ and $r=2\eta/(1-\eta)$. Then
$$|\mathbb E\overline{f(X)}f(Y)|\le (1+\eta)\left[(r^n+\epsilon(1+r)^n)\|f\|_2^2+(1+r)^{n-1}\sum_i m_i^2\right].$$

## Why it works

Write $v_i=(g_{B\cup A_i}-g_B)/g_B$. Expand $g_B\prod(1+v_i)$ under the independent row law. The full monomial costs $(1+\eta)r^n$. Any other monomial omits both copies of at least one $A_i$. Project $f$ in each row onto the remaining coordinates and pay $m_i^2$. Overcounting all subsets missing $i$ costs at most $(1+r)^{n-1}$ per $i$. Bound the residual product directly. No independence of regions within a row is needed.

## Limits

The source obtains $\eta$ after a mixing delay using a spectral gap, and obtains $\epsilon$ by a strong conditional ratio estimate. Neither input was checked. The loss can grow exponentially in $n$, and large $B$ is allowed only with the stated uniform control.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Open as a test. Center an invariant seam observable on separated patches and condition on the shared surroundings. First try two patches. Check if the product error beats the desired squared correlation scale under the actual conditioned row law. An error of order one or a proof of small $\eta$ already using the gap defeats the amplification.
