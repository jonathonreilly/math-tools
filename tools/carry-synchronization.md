---
name: Synchronization of a hidden carry by one integral inverse column
does: Recover the outgoing carry from a digit row before the incoming carry or the row itself is known.
use_when: One modular observation alone has an unknown additive offset and there is a small buffer around the input box.
kind: algebraic
field: Additive combinatorics
status: proved
checked: Codex proved the buffered-box version by translation and checked the special-digit collision
source: https://arxiv.org/abs/2612.35261 §4.2, equations (6)–(8) and Claims 1–3, pp. 7–11
found: 2026-12-22
---

## Statement

PROVED for the digit matrices in the paper. CHECKED general version. Let \(W\) be an invertible integral \(s\times s\) matrix with first row all ones. Write \(e_1\) for the first basis vector. Suppose \(u=W^{-1}e_1\in\mathbb Z^s\). Fix positive integer row moduli \(\Lambda=\operatorname{diag}(r,m_2,\ldots,m_s)\), a finite set \(C\subset\mathbb Z\) of possible incoming carries and a digit set \(B\subset\mathbb Z^s\). Suppose \(Wx\bmod\Lambda\) is injective on \(B+(C-C)u\).

Given residues \(Wx+c e_1\bmod\Lambda\), \(x\in B,c\in C\), the integer \(\sum x_i+c\) is determined. Thus for any known further digit \(z\), the outgoing carry \(\lfloor(\sum x_i+c+z)/r\rfloor\) is unique. If \(c\) becomes known, so does \(x\).

## Why it works

CHECKED. For two explanations, \(x+(c-c')u\) and \(x'\) have equal residues in the enlarged set, so coincide. The first row gives the integer equality. A power matrix with columns \((1,a,\ldots,a^{s-1})\) has \(u_a=\prod_{b\ne a}(-b)/(a-b)\) by interpolation at zero. Distinct nodes with \(a-b\mid b\) suffice. Add zero to a list of positive nodes and translate by a positive common multiple of all new differences to build longer lists.

In the paper two successive positions suppress the unknown ordinary contribution by a polynomial vanishing on the selected nodes. This reveals two special digits. The first position synchronizes the carry and the second yields the complete ordinary column. Decode forward, then use the final ordinary column and the known block entrance to decode the prefix. The auxiliary observations wrap around the block, the carries run linearly.

The purpose of the special digits is a loss of order only for mixed signs. For an odd prime \(p\), primitive element \(g\) and \(r=p-1\), encode \(x,y\in[0,r)\cap\mathbb Z\) as \((x,g^x),(y,-g^{r-1-y})\) in \(\mathbb Z/r\times\mathbb F_p\). For \(s=x+y\bmod r\), the second sum equals \(g^x(1-g^{r-1-s})\), recovering both unless \(s=r-1\). In the difference, exchanging \(x,r-1-y\) preserves even the integer first difference and the second coordinate. On a reflection-stable alphabet of size \(l\ge2\) this leaves at most \(l(l+1)/2\) outputs instead of \(l^2\). Independent positions multiply the saving.

## Limits

Ordinary injectivity on the original box is insufficient. With \(W=(1)\), \(B=\{0,\ldots,r-1\}, r\ge2\), and carries zero or one, \((r-1,1)\) and \((0,0)\) produce distinct carries at the same residue. I did not verify the full hypergraph selection.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. The exact lattice translation has no identified version for the Wilson kernel.
- ARGUED — postage stamp problem. Try two consecutive positions with known offsets. Kill the idea if injectivity requires a buffer comparable to the digit range or if a final carry creates holes.
