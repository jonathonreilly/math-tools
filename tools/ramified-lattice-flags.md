---
name: Two residue layers for a Heisenberg lattice
does: Classifies invariant lattices between two homothetic Eisenstein lattices by a flag and one removable lift.
use_when: A diagonal symmetry becomes scalar at a ramified prime while a permutation becomes unipotent.
kind: rigidity
field: Complex tori and integral representations
status: proved
checked: Codex checked the flag constraints, normalizer and lifting ambiguity
source: https://hexagonmath.org/2612.08092v2 §5, initial reduction before the cocycle table
found: 2026-12-26
---

## Statement

**PROVED.** Let $\zeta$ be a primitive cube root, $O=\mathbb Z[\zeta]$, $\pi=\zeta-1$, $P=O^3$. Let $L\subset P$ be an $O$-submodule projecting onto every coordinate and stable under the cyclic coordinate shift $p$ and $h=\mathrm{diag}(1,\zeta,\zeta^2)$. Then $3P\subseteq L$. Modulo $3$ identify $O/(3)=\mathbb F_3[\pi]/(\pi^2)$. Up to $Q=\mathrm{diag}(\zeta,1,1)$ and its powers, $L$ is the preimage of $U+\pi W$ with
$$(U,W)=(V,V),(B,V),(C,V),(C,B),$$
where $V=\mathbb F_3^3$, $B=\{\sum x_i=0\}$ and $C=\langle(1,1,1)\rangle$.

## Why it works

**CHECKED.** Fourier sums of $1,h,h^2$ give three times each coordinate projector. Take $U$ as reduction modulo $\pi$ and $W$ as the vectors whose $\pi$ multiples occur. Then $0\ne U\subset W$ (allow equality) and $\mathrm{diag}(0,1,2)U\subseteq W$ by $h-1$. The permutation is a single Jordan block, so only the indicated chain is available. In particular $(1,-1,0)\in B$ maps outside $B$. A lift is determined modulo $\pi W$. Only $(C,B)$ leaves a choice, and $Q$ changes its coefficient sum by one. Indeed $QpQ^{-1}=\zeta hp$ with the forward shift, and $Q$ commutes with $h$. Each displayed split flag satisfies the stability tests.

## Limits

**ARGUED.** This classifies lattices after the projection normalization. Translations of the affine action still require cocycle analysis. I did not verify the further case table, the use of the CITED orbifold formula or the full modular reality conclusion.

## Tried on

- **Yang–Mills (2026-12-26), no use seen.** A finite order-three normalizer on an integral lattice does not parametrize the continuous neutral spectrum.
