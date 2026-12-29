---
name: Realizing a hidden joint threshold
does: Prescribe a common optimization threshold on all proper subsets while varying the full threshold up to infeasibility.
use_when: Several inequalities must hold for the same probability mixture and all smaller collections look equally easy.
kind: counterexample
field: Forecast evaluation and convex geometry
status: proved
checked: Codex checked the matrix construction, band realization and Helly sharpness. Empirical panels were not analyzed.
source: https://github.com/yeohj0710/ai-found-math/blob/ccbc448282fb1845c0f7450de68fdf2ad5c1d6b1/studies/joint-score-thresholds/paper/One-Scoring-Rule-for-Several-Rivals-EN-HJ-Yeo.pdf §§1–3, Theorem 1 and Proposition 2, pp. 2–4
found: 2026-12-28
---

## Statement

**PROVED.** For a finite rational matrix of advantages $A$ with $k$ rows and $d$ columns, call a row set feasible at $0\le t\le1$ when a probability vector $z$ with $z_j\ge(1-t)/d$ gives nonnegative $Az$ on that set. Threshold means the least such $t$. For $k\ge2$, $d\ge k+1$ and rational $0<r<1$, choose any rational $\beta\in[r,1]$ as the threshold for all $k$ rivals together, or prescribe infeasibility. There is a matrix realizing that choice with threshold exactly $r$ on each nonempty proper subset. For $d\ge2$ any attained threshold has a witness of at most $d-1$ rows and infeasibility has one of at most $d$ rows.

## Why it works

**CHECKED.** Set $\delta=r/(1-r)$, $h=\delta(1-\beta)/\beta$ or $-\delta/2$ for impossibility. Put $kh-(k-1)$ on the diagonal of the first $k$ columns and one elsewhere in that square. Fill later entries with $(-d\delta-kh)/(d-k)$. Row means are $-\delta$. A proper subset uses the omitted row's column to obtain one. For all rows the best minimum is $h$ by column averages, attained uniformly on the square. Mix with the original uniform average. For the witness bound apply **CITED** Helly in dimension $d-1$ just below the optimum, counting the entire budget simplex as one set. It must be in every empty witness if the rows are jointly feasible at one. A fixed row set recurs on a subsequence. At infeasibility no slot need be reserved.

**PROVED** realization with binary forecasts. Divide $[0,1]$ into $m=2d$ equal bands and average a threshold loss on each reflected pair (false positive $2t$, missed event $2(1-t)$ at threshold $t$). For entry $ij$ use outcome zero, left-band midpoint $z_0=(j-1/2)/m$, reports $z_0+s$ except rival $i$ at $z_0-s$, $s=\epsilon A_{ij}/(2mz_0)$ with common rational $\epsilon$ small enough to stay inside. The only changed advantage is $m((z_0+s)^2-(z_0-s)^2)/2=\epsilon A_{ij}$. Reflect reports and outcomes on alternate questions.

## Limits

The closed endpoint one need not retain strict propriety. Below one the retained uniform component is the Brier loss and enforces it. At $d=k$ removing the padding and putting $-d\delta-(d-1)$ on the diagonal makes every column average negative while every proper set still succeeds at $r$.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED, untested.** A finite menu of common weights for several block tests needs a joint feasibility check. Exhibit nonnegative row multipliers making every column negative to kill a proposed menu. This says nothing about a weight outside it.
- Forecast robustness (2026-12-28) · **PROVED** proper-subset thresholds cannot identify the common rule. No population claim follows.
