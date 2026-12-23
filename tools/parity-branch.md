---
name: Parity coding on a branch of a comparison tree
does: Separates elements by nonisomorphic plain linear orders without a choice of representatives.
use_when: Finite comparisons fail to distinguish a translation and countable subsets can be ordered.
kind: rigidity
field: Set theory without choice
status: proved
checked: Codex checked the two-sided recursion, level recovery and decoding without dependent choice.
source: https://arxiv.org/pdf/2612.33586 §2 pp. 2–4, Theorem 1 and Lemmas 1–2
found: 2026-12-22
---

## Statement

PROVED — In ZF with Foundation omitted and Power Set and Replacement retained, suppose the subsets of \(X\) admitting injections into \(\omega\) have a strict linear order \(\prec\). There is a function \(x\mapsto L_x\) into linear orders with \(L_x\cong L_y\) exactly when \(x=y\).

## Why it works

Order elements by their singletons. In the prefix tree of all finite and countably infinite words on \(X\), color a finite word by its length and the entire comparison table after prepending \(x\). Index an infinite word by \(0,1,-1,2,-2,\ldots\). Its level and the bit comparing its sets of even- and odd-indexed entries under \(\prec\) give the final color.

CHECKED — If an isomorphism takes the code of \(x\) to that of \(y>x\), start \(a_0=x,a_1=y\). On the one-letter word the image is forced. Inductively the image shifts each existing index by one. Append the last known upper value to the source, reading its image as the new upper value. Append the least source value to the image and read its preimage as the new lower value. The comparison tables force strict increase in integer index. Both operations are functions. The resulting infinite word maps to its shift, swapping two disjoint nonempty sets, impossible for the bit.

Encode each node by lexicographic opening and closing endpoints (append a bottom or top symbol), marked by sign and color. At fixed level each opening has its closing as successor, and containment recovers extension. Replace each endpoint of integer color \(c\) by \(\mathbb Q+(2+c)+\mathbb Q\), with the middle summand a finite chain. Nonsingleton classes for finite closed interval distance are exactly the middle chains.

## Limits

Finite levels alone fail for a translation of the rationals. The order on singletons alone does not supply the last bit. This construction gives one implication. I did not audit the forcing consistency arguments.

## Tried on

- Yang–Mills (2026-12-22) — No use seen. Order coding obstructs an exact isomorphism and supplies no quantitative spectral separation.
