---
name: Choosing a singular estimate on a whole collision sphere
does: Switch to a fallback bound on crowded pairs while charging the excess to a centered potential squared.
use_when: A comparison holds only after averaging directions so a pointwise truncation would invalidate it.
kind: comparison
field: Kinetic theory
status: proved
checked: CHECKED the nearest retained point argument and the one-sided error estimate.
source: https://arxiv.org/pdf/2612.36337v1#page=23 PDF pp. 23–24, §4, singular selection lemma and small relative speed proof
found: 2026-12-28
---

## Statement

**PROVED, deterministic part in an unweighted specialization.** Fix $m\ge1$, $v,Y_1,\ldots,Y_m\in\mathbb R^3$ with $r_j=|v-Y_j|>0$. For $r_j\le2$ suppose two candidate integrands satisfy $|\Phi_j|,|B_j|\le C/r_j$, and set both to zero elsewhere. At center $y_j=(v+Y_j)/2$ retain $\Phi_j$ exactly when
$$m^{-1}\sum_{i:\,|y_j-Y_i|\le4}(r_j+|y_j-Y_i|)^{-1}\le K,\qquad K>0.$$
Use $B_j$ on failure, giving $\widetilde\Phi_j$. Put $V=m^{-1}\sum_{i:\,r_i\le6}r_i^{-1}$. The retained absolute sum divided by $m$ is at most $5CK/2$. For any $0\le b\le K/2$,
$$\left(m^{-1}\sum_j(\widetilde\Phi_j-\Phi_j)\right)_+\le (8C/K)(V-b)^2.$$

## Why it works

**CHECKED.** Vary the chosen pair at fixed midpoint, speed and spectators. Its own denominator is $3r_j/2$, so the decision is unchanged. Choose the nearest retained partner with distance $r$. Every retained $i$ lies within 3 of this midpoint and $r+|y-Y_i|\le3r/2+r_i\le5r_i/2$. Conversely a failed test forces $V>K$ by the triangle inequality. Changes then cost at most $2CV\le8C(V-b)^2/K$. In the paper $b$ is the reference mean of a weighted potential. The original centered term remains in the comparison and only the positive change costs extra.

## Limits

The fallback needs a separate growth estimate. Square integrability of $1/r$ near zero in three dimensions is important in averaging. I did not check the full weighted entropy bounds.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Open as a test for picking between two conditional estimates on an SU(2) orbit. The selector must be constant under the exact change of variables used for cancellation. Discard it if its own contribution moves on the orbit, or if the variance cost times the number of blocks diverges. No such pair of Wilson estimates has been established.
