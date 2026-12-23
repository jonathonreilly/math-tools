---
name: Covering by a single Skolem parameter
does: Adjoin a small set containing an arbitrary point while preserving a low-rank trace.
use_when: Adding the point itself could change the trace of an elementary submodel.
kind: logic
field: Set theory
status: proved
checked: CHECKED by hand here, ultrafilter intersection and definability of low outputs
source: https://alejandropovedaruzafa.com/wp-content/uploads/2026/12/Arxiv.pdf pp. 4–5 and 7–8, Definition 2.4 and Lemma 2.12
found: 2026-12-22
---

## Statement

PROVED (covering step, in the following sufficient setting). Let $\delta$ be supercompact, $\Theta>\delta$ sufficiently large, $I=\mathcal P_\delta(V_\Theta)$ the subsets of size $<\delta$, and $U$ a fine normal $\delta$-complete ultrafilter on $I$. Use $A=(V_{\Theta+\omega},\in,\triangleleft,\delta,\Theta,I,U,\dots)$ with a well-order for definable Skolem functions, in a countable language. Take $X\prec A$ of size $<\delta$ (also works with the countability restriction). For each $x\in V_\Theta$ there is an elementary extension $Y\supseteq X$ of the same size with
\[
Y\cap V_{\sup(X\cap\delta)}=X\cap V_{\sup(X\cap\delta)},\qquad
x\in y\text{ for some }y\in Y\cap I.
\]
Thus the covering requirement is dense and persists under further end extensions. Use the large structure containing the measure.

## Why it works

CHECKED by an alternative argument. For each Skolem term $t(\vec a,s)$ with $\vec a$ from $X$, partition $I$ according to its value in $V_\rho$, or one outside symbol, with $\rho\in X\cap\delta$. There are fewer than $\delta$ cells by inaccessibility. Exactly one belongs to $U$. Its label is definable from parameters in $X$, hence lies there. Intersect these measure-one cells over all terms, parameters and such $\rho$, then intersect with $\{s:x\in s\}$ by fineness. Choose $y$ there and take $Y=\operatorname{Hull}_A(X\cup\{y\})$. Every output below the indicated supremum was already in $X$. This proof avoids the ultrapower seed used on p. 8.

## Limits

The set is one parameter. Closing under all its members would lose the conclusion. The argument alone gives neither capture of tower antichains nor surjectivity of the factor map of Lemma 2.17. I did not verify the two forcing extensions' agreement or the final consistency claims.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. The measure-one intersection has no counterpart for ordinary Wilson probability.
- Inner model problem for a supercompact (2026-12-22) — ARGUED open as a transfer. Check first whether the relevant hull contains the measure used to select the unique cell.
