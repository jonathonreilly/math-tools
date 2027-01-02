---
name: Tiling by a reflected residue transversal
does: Certify a periodic tiling by a finite lattice shape and its point reflection.
use_when: A homomorphism has twice the desired index and labels can be chosen up to an involution.
kind: construction
field: Discrete geometry
status: proved
checked: Codex checked both possible image indices and both states of the switch.
source: https://hexagonmath.org/2612.09437v1 §2 tiling lemma and §4 switch, part1.tex 119–134 and part2.tex 95–110
found: 2026-12-29
---

## Statement

**PROVED.** Take N distinct points P of \(\mathbb Z^r\) and an affine label \(c+\phi(x)\) modulo 2N, φ a homomorphism. If P meets every pair \(\{z,-1-z\}\) once in label space, translates of P and possibly −P tile the lattice. The corresponding unions of unit cells tile Euclidean space up to boundaries.

## Why it works

**CHECKED.** The image size divides 2N and is at least N. At size N use one copy per kernel translate. At size 2N choose t with \(\phi(t)=-1-2c\). The labels of t−P are precisely the partners of those of P. Translate their union with P by the kernel.

For a local choice satisfying \(x+y=A,\ p+q=x+B\), set \(x=j-k-1-B,\ y=A-x\). Use \((p,q)=(2j,-1-j-k)\) or \((-1-2k,j+k)\). Both sums equal x+B. The q labels are partners, so exactly one slot changes, from that of 2j to that of 2k.

## Limits

For the switch both possible p slots and the three fixed slots must be distinct and available. The certificate is sufficient only. Existence for a typical tree needs the paper's much longer probabilistic argument.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No use seen. A residue transversal controls coverage, not the weights of periodic gauge configurations.
- O'Rourke's cube unfolding tiling question (2026-12-29) — ARGUED · Try this certificate on every tree. Paths have no three-leaf groups, so this switching supply alone cannot handle all trees.
