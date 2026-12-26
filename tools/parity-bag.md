---
name: Parity lifts with a compatible separator bag
does: Recover an actual simultaneous choice from any bounded-bag witness distinguishing two graphs.
use_when: Pair labels must agree and a separator can hold just one representative per variable.
kind: local-to-global
field: Finite model theory
status: proved
checked: Codex checked the boundary flux calculation even when the sink bag does not span a clique.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Parity-lifts-and-bounded-treewidth-witnesses-for-Weisfeiler-Leman-equivalence-September-25-2026/paper.pdf §§2–4, lift duality and choice extraction
found: 2026-12-26
---

## Statement

PROVED. Take $t\ge4$ finite domains $D_i$ (possibly empty) with a pair of maps $D_i,D_j\to L_{ij}$ into a finite set for each $i<j$. A solution equates every pair of labels. Make a template $T$ with clique $[t]$ and one extra vertex $h_{ij,\ell}$ adjacent exactly to $i,j,\ell$ for each pair and each third index. Replace main types by their domains and helpers by $L_{ij}$, with disjoint copies. Retain main edges on agreement. Join a helper value to matching $i,j$ values and to all $\ell$ values. Call this graph $G$.

For $b=0,e_1$ on $T$, append to each $G$ vertex of type $u$ a bit per **neighbor type in $T$**, of total parity $b_u$, taking all such tags. Retain base edges if the two bits pointing at the opposite types agree. This gives $X_b$. Then a solution exists iff some finite simple $F$ of treewidth at most $t-1$ has more homomorphisms into $X_0$ than into $X_{e_1}$. In the forward direction take $F=T$.

## Why it works

PROVED. Over each map $F\to G$, tag equations have the same matrix. Twisting either preserves the count or kills the whole fiber. The latter means there are mod-two weights $s_x,r_{xy}$ on vertices and edges such that at $x$ the incident $r$ sum to **each** neighboring type equals $s_x$, with total $s$ on type 1 odd. Thus all types have odd mass by double counting. Conversely a solution gives these weights all one on $T$.

Contract identical adjacent bags. Orient each decomposition edge toward the odd side for any main type missing from its intersection. Absent types agree by internal edge counting. At a sink all outside branches have even mass for every main type missing from their attachment. Thus the sink has exactly one vertex of every main type and no helper.

## Limits

CHECKED. For any pair and fixed label $q$, the two total $s$ masses with that label coincide by edge counting. On a branch missing $i$ at its attachment, the difference of those masses on the branch equals the boundary flux into $j$ of label $q$. This alone need not vanish. Instead use the predicates $1_{\ne q}$ at $i$, $1_{=q}$ at $j$, taking $q$ the sink's $i$ label in a putative mismatch. Both predicates vanish on the attachment. Their weighted sum on the branch now equals the entire $i$ mass, zero. Interchange the endpoints if $j$ is missing. If a third type $\ell$ is missing, sum through $h_{ij,\ell}$ instead. Each helper contributes exactly its mass since its label selects one predicate. That mass totals the absent $\ell$ mass, zero. Globally the predicate sum is one, a contradiction. The sink need not span a clique. This proof needs the tight bag cap and all third indices. The complexity conclusions were not checked.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. A center parity constraint can detect a forbidden sector, but two measures on the same allowed tags can put arbitrarily different weights on it. This defeats a pressure bound from feasibility alone.
