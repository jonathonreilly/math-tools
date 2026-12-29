---
name: Head-to-socle obstruction from stable scalars
does: Rule out self-injectivity of an ordinary endomorphism ring by multiplying two module dimensions.
use_when: Projective factorizations account for the radical but the head or socle is large.
kind: rigidity
field: Modular representation theory
status: proved
checked: CHECKED by Codex (checking both possible splittings and both annihilation directions).
source: https://hexagonmath.org/2612.07472v1 The normal Sylow subgroup theorem, local socle lemma
found: 2026-12-27
---

## Statement

PROVED. For a nontrivial finite $p$-group $P$ over a field $k$ of characteristic $p$, take a finite-dimensional indecomposable projective-free endotrivial $V$ over $R=kP$ ($V\otimes V^*$ is trivial plus projective). Write $D=\operatorname{End}_R(V)$, $h=\dim_k V/J(R)V$ and $s=\dim_k\operatorname{soc} V$. The two-sided annihilator of $J(D)$ has dimension at least $hs$. Self-injectivity of $D$ forces $h=s=1$.

## Why it works

PROVED. Stable endomorphisms are scalars, hence the projective-factor ideal is the radical of the local ring $D$. CHECKED. A map to $R$ hitting a unit splits onto $R$. A map out of $R$ nonzero on its simple essential socle is injective and splits by self-injectivity of $R$. Both would give a free summand. Therefore radical maps land in $J(R)V$ and kill $\operatorname{soc} V$. Every linear map from the head to the socle is equivariant and survives inside $D$, annihilated from either side. A split local self-injective algebra has simple regular socle (CITED standard injective-envelope fact).

## Limits

A necessary test only. For a nonlocal group algebra, arbitrary linear maps need not be intertwiners. The separate stable equivalence and cohomology calculations for the alternating group were not audited.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no use seen in unitary compact-group representations over the complex numbers. The modular radical mechanism disappears.
