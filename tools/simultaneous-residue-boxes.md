---
name: Simultaneous near-cubic residue representatives
does: Get injective and covering digit boxes for a finite family of integer matrices with one choice of coprime row moduli.
use_when: Many possible local coordinate maps must work with the same digit alphabet and vanishing relative slack.
kind: construction
field: Additive combinatorics
status: proved
checked: Codex checked the lattice index, norm bounds and shared modulus choice by hand
source: https://arxiv.org/abs/2612.35261 Lemma 4 and (4), pp. 6–7, application in §6.3, pp. 18–19
found: 2026-12-22
---

## Statement

PROVED. Number \(f\ge1\) rows from zero. Take a finite nonempty family of nonsingular square integer matrices \(W\), each using a subset of these distinct row labels. Choose positive \(\Delta\) divisible by \(f!\) and all absolute determinants. For positive \(p\equiv1\bmod\Delta\), give row \(j\) modulus \(m_j=p+j\Delta\). For each \(W\) let \(\Lambda\) be its diagonal of moduli, \(J=W^{-1}\operatorname{diag}(j\Delta)W\), and let \(H\) be the largest absolute row sum across all these \(J\)'s. The map \(x\mapsto Wx\bmod\Lambda\) from \(\mathbb Z^s\), \(s=\dim W\), covers the product of row groups already on \([-H,p+H]^s\). Two inputs at sup distance less than \(p-H\) with equal image coincide.

## Why it works

CHECKED. A prime common to two moduli divides \((j-i)\Delta\), hence \(\Delta\), contradicting \(p\equiv1\). Determinants are units in every row, so combine row solutions by CRT. The adjugate gives integral \(L=W^{-1}\Lambda W=pI+J\). Its lattice lies in the kernel and has the full kernel index \(\prod m_j\). Nonzero \(Lz\) has sup norm at least \((p-H)\|z\|_\infty\). Reduce \(x\) by \(L\lfloor L^{-1}x\rfloor\) to obtain the covering box.

The useful extra freedom is to change one integer part after reduction. If the sum being lifted changes by one whole period per unit of that coordinate, the discrepancy can be cancelled exactly. The paper chooses the nearby mark sum by flooring the target minus the other position fractions, keeping the corrected last fraction within \(O(1/p)\) of the unit interval.

## Limits

Fix the family before letting \(p\) grow. The common determinant multiple can be enormous. I did not verify the full construction of sparse mixed difference sets or the asymptotic basis theorem.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. The lift needs linear congruences with freely adjustable integer representatives.
- ARGUED — finite additive basis and postage stamp problems. Test whether one can control endpoint loss after enforcing ordinary interval sums instead of residues.
