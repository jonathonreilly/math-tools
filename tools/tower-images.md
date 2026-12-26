---
name: Two passes for commuting tower completions
does: Enforce two dual image conditions on a finite diagram by one pass in either direction.
use_when: Each transition has an adjoint and the admissible maps change with the level.
kind: construction
field: Higher category theory
status: proved
checked: CHECKED by hand the ordinary tower argument including the comparison square. Higher coherence and the cited connectivity machinery were not rebuilt.
source: https://arxiv.org/pdf/2612.39976 §§3.1–3.2 and Prop. 3.4.2, Thm. 3.4.3, pp. 23–31
found: 2026-12-26
---

## Statement

PROVED in the paper for Hermitian towers with coordinate reversals. CHECKED below is a reusable ordinary-category version with the needed square condition explicit.

Take categories $A_0,\ldots,A_n$ with $F_j:A_j\rightleftarrows A_{j+1}:U_j$, $F_j\dashv U_j$. Towers have maps $F_jX_j\to X_{j+1}$, equivalently $X_j\to U_jX_{j+1}$, and commuting maps of towers. On **both** ends of edge $j$ take orthogonal factorization systems $(E_j,M_j)$ (unique diagonal fillers). Assume:

* At an interior vertex $E_{j+1}\subset E_j$ and $M_j\subset M_{j+1}$ wherever both indices occur. $F_j$ preserves $E_j$ and $U_j$ preserves $M_j$.
* In $A_{j+1}$, take any commutative square with horizontal maps in $M_j$ and left vertical in $E_j$. If the right vertical is in $E_{j+1}$, the left vertical is too. For the last edge replace $E_n$ here by isomorphisms.

Then the towers with all backward adjuncts in $M_j$ have a reflector $L$, and those with all forward arrows in $E_j$ have a coreflector $R$. As endofunctors $LR\simeq RL$, naturally, landing in the intersection. In the paper the edge classes are $j$-connective and $(j-1)$-faithful, with homotopy-coherent orthogonality. The square condition there uses Lemma 2.6.3, not preservation of connectivity by fixed points.

## Why it works

CHECKED. Leave the top alone and factor $X_j\to U_j(LX)_{j+1}$ as $E_j$ then $M_j$, taking the midpoint for $(LX)_j$. The unique fillers extend any map into a backward-admissible tower downwards through the unit. Dually start at the bottom, factoring $F_j(RX)_j\to X_{j+1}$ and taking midpoints. The counit at $j+1$ belongs to $M_j$. Cancellation in the forward squares of the unit shows $L$ preserves forward admissibility (the unit at $j+1$ belongs to $E_j$). Dually $R$ preserves backward admissibility.

Apply $R$ to a map $f$ which is invertible on top and in $E_j$ below it at each $j$. At zero nothing changes. Given $(Rf)_j\in E_j$, the forward square and right cancellation in $E_j$ give $(Rf)_{j+1}\in E_j$. The **counit square** with right side $f_{j+1}$ upgrades this one level by the second hypothesis. Thus $R$ of the unit has exactly the component properties of a reflecting arrow and a backward-admissible target. Unique extension gives the comparison isomorphism.

## Limits

ARGUED. Preservation of the two subcategories alone would skip the upgrade. No assertion about infinite towers or strict equality of chosen factorizations.

## Tried on

- Yang–Mills (2026-12-26). No quantitative use seen. An image construction on the hierarchy would give no norm estimate on its time evolution.
