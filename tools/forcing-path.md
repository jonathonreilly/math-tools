---
name: Induced paths forced under partial edge deletion
does: Builds a substitution graph whose two labelled copies force a longer path even if edges in the second copy disappear.
use_when: The original pattern is known across blocks but choices of representatives can erase edges on one layer.
kind: construction
field: Ramsey theory
status: proved
checked: Codex checked the order of homogenization, path lengths, nonedges and independence from the diagonal choices.
source: https://raw.githubusercontent.com/OctopusTide/erdos-hajnal-all-paths/main/paper/ErdosHajnalPaths.pdf §§3–5, Lemmas 4.1–4.2 and Proposition 5.1, pp. 7–9
found: 2026-12-22
---

## Statement

PROVED. For any $h\ge2$ there is a finite graph $Q_h$ built from the paths $P_h,P_2$ by vertex substitutions with this property. Use vertices $v,z_i,b_i$ (one $v$, two vertices per index of $Q_h$). Connect $v$ to all $z$ and no $b$. For distinct indices let $z_i z_j,z_i b_j$ copy adjacency in $Q_h$, and let the $b_i b_j$ form any spanning subgraph $M\subseteq Q_h$. Choose each $z_i b_i$ arbitrarily. There is an induced $P_{h+1}$ using distinct indices apart from the unindexed vertex. Substitution replaces a vertex by a graph with its old external neighborhood.

## Why it works

PROVED. Maintain either the desired path or an induced $r$-vertex arm with first label $z$, all others $b$, no $v$ and no index repeated. Start at $Q_2=P_2$. Given $A=Q_r$, form $Q_{r+1}=P_h[S_1,\ldots,S_h]$. In reverse order take $S_i$ to be the lexicographic power of $A$ of order $2^{i-1+\sum_{j>i}|S_j|}$. The $c$th power has a monochromatic induced $A$ in every $c$-coloring. Either a top fibre misses a color, invoking induction, or choose the same color in each fibre.

Go forward, coloring vertices by their complete adjacency lists in $M$ to later fibres and one bit per earlier selected copy. This picks copies $A_i$ with all cross pairs homogeneous in $M$. In the absence of the target, each contains an arm. If consecutive $A_i,A_{i+1}$ are $M$-empty with $i\le r-1$, reverse an arm in $A_i$, append a $b$ from $A_{i+1}$, then one $z$ from each subsequent fibre. CHECKED this has $r+h-i\ge h+1$ vertices and no chord. Otherwise take a $z$ from $A_{r+1}$ followed by one $b$ from each $A_r$ down to $A_1$. This extends the arm. Prepend $v$ at $r=h$.

## Limits

The iteration is enormous. Extra $b$ edges outside $Q_h$ may introduce chords. No Erdős–Hajnal input is required for this finite construction. CITED the manuscript’s full formal path implication imports the Rödl and comb statements and the six-vertex case, which itself uses the five-vertex case.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. Even small leakage onto a forbidden pair destroys an induced pattern.
- General Erdős–Hajnal conjecture (2026-12-22) — ARGUED test a rooted fork in place of the arm. Kill if the added branch requires a missing edge in the fixed layer. Untested.
