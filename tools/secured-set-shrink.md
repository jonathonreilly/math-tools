---
name: Shrinking guaranteed choices in a truthful quota rule
does: Force a multiplicative decrease in the number of items secured against a singleton report.
use_when: A deterministic allocation obeys unilateral report inequalities and forbids taking every item in a tied small set.
kind: rigidity
field: Mechanism design
status: proved
checked: Codex reconstructed the averaging proof by hand from the source. No replay of the branch certificate.
source: https://doi.org/10.5281/zenodo.25654529 §4.1 p. 6 and deposited disproof.lean lines 665–675, 8973–8980, 9013–9079, 9803–9820
found: 2026-12-26
---

## Statement

PROVED. Let $G$ be finite and $0\le k\le |G|$. For all subsets $A,B$, a rule $S(A,B)$ selects $k$ items. When $|A\setminus B|\le k$ and $|B\setminus A|\le |G|-k$, it contains $A\setminus B$ and avoids $B\setminus A$. Require, for every alternative report $A',B'$,
$$|S(A',B)\cap A|\le |S(A,B)\cap A|,\qquad |B\setminus S(A,B')|\le |B\setminus S(A,B)|.$$
For integer $d\ge0$ suppose $H\not\subseteq S(H,H)$ for every $(d+1)$-set $H$. Define
$$Q(P)=\{y\notin P:y\in S(P\cup\{y\},\{y\})\}.$$
If $|P|+d\le k$ and $N=|Q(P)|\ge d$, there is $D\subseteq Q(P)$ of size $d$ with
$$(d+1)|Q(P\cup D)|\le d(N-d).$$

## Why it works

CHECKED. If $y$ is secured, the unilateral constraint gives the whole enlarged first report to the first agent. By the first report inequality, shrinking the prescribed set preserves security for any surviving $y$. Thus $Q(P\cup D)\subseteq Q(P)\setminus D$.

Every $(d+1)$-subset $H$ of $Q(P)$ loses at least one $y$ from $Q(P\cup(H\setminus\{y\}))$. Otherwise with first report $P\cup H$ every singleton reporter $\{y\}$ loses $y$, hence by the second inequality still loses it on reporting $H$. The first inequality then forces $H\subseteq S(H,H)$. Count at least $\binom N{d+1}$ losses among $\binom Nd$ choices of $D$. The average loss is at least $(N-d)/(d+1)$.

## Limits

The manuscript describes doubling in §4.1. The source uses shrinkage, then a contradiction when too few guarantees remain. For $d=1$ each round leaves at most $(N-1)/2$ when $N\ge1$. The separate impossibility argument also needs control of the dual rule and certified local cycle constraints. The shrink lemma alone does not establish that result.

## Tried on

- Truthful fair division (2026-12-26) — ARGUED, try the even-goods or smaller value-ratio case by deriving the smallest forbidden tied-set size on each side. Stop if the quota is exhausted before the surviving set is small.
- Yang–Mills (2026-12-26) — ARGUED, no use seen. The unilateral inequalities have no evident analogue for the Wilson measure.
