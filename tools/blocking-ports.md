---
name: Enforcing exclusions by unusable blocking pairs
does: Realize graph coloring as a packing of edge-disjoint stable roommate assignments.
use_when: A constraint edge must forbid simultaneous local states without ever being selected.
kind: construction
field: Matching theory
status: proved
checked: CHECKED by Codex by propagating the maximal shift and excluding paired exits
source: https://arxiv.org/pdf/2612.40845 §§3–4, Lemmas 7–14, App. B pp. 21–22
found: 2026-12-26
---

## Statement

PROVED. Fix a finite nonempty simple graph $G$, integer $c\ge2$, $k=c+1$. At each vertex take agents $m_i,w_j$ indexed modulo $k$. All mixed pairs there are acceptable. Rank them by shift $j-i\bmod k$ in $0,\dots,k-1$, smaller preferred by $m_i$, larger by $w_j$. At each $m_0$ insert neighboring vertices' $m_0$ agents just before the last entry, and similarly for $w_0$ with neighboring $w_0$, ties broken arbitrarily. Other pairs are unacceptable, being single is worst. Stability excludes a pair preferring each other to their assigned partners. There exist $c$ pairwise edge-disjoint stable matchings iff $G$ is $2c$-colorable.

## Why it works

CHECKED. Each agent is somebody's first choice so none is single. Exits come in pairs by parity. If both ports exit, $w_j$ for $1\le j\le k-2$ must get a man of index $>j$ to avoid blocking with $m_0$. Descending induction forces $w_1$ to get $m_2$, who blocks with $w_0$. Internally a maximal shift $T>0$ at $i$ forces the partner of $w_{i+T-1}$ to have shift at least $T-1$. Equality would use $i$ again. Thus $i-1$ also has shift $T$, forcing constancy.

Only identical extreme shifts at neighbors block. Distinct shifts share no edges. In $c$ disjoint rounds every vertex uses an extreme at least once. Choose a round and extreme as its color. Conversely use the assigned extreme in its round, filling other rounds bijectively by interior shifts.

## Limits

ARGUED. $k=2$ invalidates the exit proof. The reduction is for strict preferences. I did not check the approximation or treewidth results.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. Positive Wilson weights do not enforce exact exclusion.
