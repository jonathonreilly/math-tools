---
name: Charging forced bits to generator deletions
does: Bounds marginal excess by the mass of redundant bits less deletion and escape costs.
use_when: Rows are intersection closed and a bit may force several others at once.
kind: bound
field: Extremal set theory
status: proved
checked: CHECKED by Codex by disjoint fibre accounting and a two-bit equality example.
source: https://hexagonmath.org/2612.08211v1, §3, Transfer and ordering, Transfer lemma
found: 2026-12-26
---

## Statement

PROVED. Let $\mathcal D\subseteq2^I$ be closed under intersections of pairs on a finite ground set and contain $\varnothing$. On $K=\downarrow\mathcal D$ let $c(y)$ be the intersection of rows containing $y$. Let $\pi$ be product Bernoulli with $0<p_i\le1/2$. Sample $X$ among rows proportionally to $\pi(x)W(x)$ for positive decreasing (weakly) $W$. Let $x+i=x\cup\{i\}$ and $x-i=x\setminus\{i\}$. Given $X$, sample $Y$ from $\pi$ conditioned on $c(Y)=X$ (restrict to $K$). Write
\[
q_i=P(i\in X),\quad u_i=P(i\in X\setminus Y),\quad A_i=P(i\notin X,\ X+i\notin K),
\quad B_{ij}=P(j\in X\setminus Y,\ j\notin c(Y-i)).
\]
Then $q_i-p_i\le u_i-p_i A_i-(1-p_i)\sum_j B_{ij}/p_j$.

## Why it works

For fixed $i$, pair generators differing in bit $i$ within each fibre whose row contains $i$. Unpaired mass $q_i-u_i/(1-p_i)$ flows on arrows $x\to z=c(x+i)$ with $i\notin x$. For $L=z\setminus(x+i)$ each such flow counts once in $B_{ij}$ for every $j\in L$.

CHECKED. Give a fibre weight $J_x=\sum_{c(y)=x}\prod_{j\in x\setminus y}(1-p_j)/p_j$. Arrow mass is at most $P(X=x)p_iJ_x/((1-p_i)J_z)$. Appending $i$ and arbitrary subsets of $L$ shows $J_z/J_x\ge\prod_{j\in L}1/p_j\ge\sum_{j\in L}1/p_j$. To pay for the flow itself too, append all of $L$ without $i$ when $z-i$ is not closed. Otherwise reserve the entire budget of $x=z-i$ for incoming mass, since deleting $i$ assigns a unique origin and this budget dominates $P(X=z)$. Summing costs gives the inequality.

## Limits

The factor comparison needs $1/p_j\ge2$. The empty row alone gives equality from the escape term. CHECKED for fair bits and rows $\varnothing,\{1,2\}$ of equal weight, $q_1=1/2$, $u_1=B_{12}=1/6$, so the deletion charge exhausts the apparent gain. CHECKED 1,080 directional inequalities on the 90 three-bit intersection families containing the empty row, with reciprocal bit parameters (2,2,2) or (2,3,5) and weights 1 or $2^{3-|x|}$. The later density optimization was not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Even binary closed surfaces under symmetric difference need not be intersection closed. Two elementary cube boundaries sharing one face already fail.
- Frankl’s conjecture (2026-12-26) — PROVED in the source for restricted families. ARGUED try a weighted sum of columns reflecting overlapping dependencies. Stop if the charges double-count the same deletion budget. General case open.
