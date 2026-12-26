---
name: A root-independent permutation at the boundary of a tree
does: Build an equivariant comparison at infinity whose interior discrepancy is exactly one fixed vertex.
use_when: A construction requires a root but changing the root alters only finitely many choices.
kind: local-to-global
field: Equivariant topology and K-theory
status: proved
checked: CHECKED by Codex by distinguishing parent, diagonal and outward pairs including infinite valence.
source: https://arxiv.org/pdf/2612.41047v1 — §4 table (29), §5 (40)–(43), §6 Lemmas 6.2–6.3
found: 2026-12-26
---

## Statement

PROVED. Let a discrete group act without inversions on a nonempty tree, and orient each edge equivariantly by choosing orbit representatives. Set $D=\{(v,w):v=w\text{ or }v\sim w\}$ with discrete topology. For root $p$, swap $(v,v)$ with $(v,\operatorname{parent}_p v)$ for each $v\ne p$ and fix all other pairs. Call this permutation $T_p$. Its germ on the Stone–Čech remainder $\beta D\setminus D$ is independent of $p$ and equivariant.

Here is the exact defect. On diagonal pairs put $(\sigma_0,\sigma_1)=(+,-)$. On pairs with edge $e:w\to v$ put $(e,+)$ and for $e:v\to w$ put $(-,e)$. Let $A_i$ be the preimage under $\sigma_i$ of $+$ together with the edges whose target component after cutting contains $p$. Then
$$A_0=T_p(A_1)\sqcup\{(p,p)\}.$$

## Why it works

CHECKED. Every pair with $w$ the parent of $v$ belongs to $A_1$ only, for either orientation. These pairs are sent to all nonroot diagonals. Every diagonal belongs to $A_0$ only. For an outward neighbor $w$ with edge $w\to v$, the target side contains the root, so this pair belongs to both sets and stays fixed. For outward $w$ with edge $v\to w$ neither includes it. Root changes affect at most three pairs per vertex along the finite path between roots. The closure of a cofinite set is a neighborhood of each remainder point. Finally $gT_pg^{-1}=T_{gp}$.

## Limits

The comparison lives at infinity. A root fixed by a subgroup is needed to see the single discrepancy equivariantly in the interior. Cycles can make the parent change nonlocal. The spectral sheaf localization and motivic assembly implications were not independently verified.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. A torus gauge fixing along a spanning tree leaves many closing edges. A single extra cycle already requires an additional check on the holonomy. No bounded defect on periodic lattices follows.
