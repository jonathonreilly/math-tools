---
name: Forward decoding with backward entropy charges
does: Bounds the entropy of a constrained vector by hiding symbols that cannot affect any earlier coordinate.
use_when: Each coordinate equals a known total minus contributions determined separately by the other symbols.
kind: counting
field: Multiplicative number theory
status: proved
checked: CHECKED by Codex — recovery, overflow probability and dependence of the context on the order
source: https://github.com/Javilop/erdos-1060-divisor-fibers/blob/7be9a376c39cf50c558d77c763b17fd19553f821/paper.pdf §§3–4, Lemmas 2–3, pp. 3–4
found: 2026-12-26
---

## Statement

PROVED for prime valuations, CHECKED in this form. Let a finite random vector of nonnegative integers satisfy $r_q=E_q+\sum_{p\ne q}g_{pq}(E_p)$ with fixed totals, known nonnegative integer maps and $g_{pq}(0)=0$. For each hideable positive symbol $i$ at $p$, partition its possible recipients $\{q:g_{pq}(i)\ne0\}$ into a group of size $b_{pi}$ and overflow of size $d_{pi}-b_{pi}$, allowing fresh inert padding in the group and counting the padding in both $b_{pi}$ and $d_{pi}$. Choose all sets in advance and order vertices and dummies uniformly, independently of $E$. Hide $i$ when all group members follow $p$. Write $h_p$ for that mask, $Y_p$ for the symbol replaced by zero if hidden, and $S_p=\sum_{q>_{\rm order}p} g_{qp}(E_q)$. For any positive probability codes $Q_{p,h,s}$ on possible letters, in nats,
$$H(E)\le\sum_p E[-\log Q_{p,h_p,S_p}(Y_p)]+\log 2\sum_{p,i}\left(\frac1{b_{pi}+1}-\frac1{d_{pi}+1}\right).$$

## Why it works

For each hideable letter whose group is entirely later but with some earlier overflow recipient, send one bit recording whether that letter occurred. The order specifies the bit positions. Every message now reveals the contribution to each earlier vertex. Decode forward by subtraction. Charge entropy backward, since later messages already determine $S_p$. The bit event subtracts two nested first-place probabilities. No independence of the mask and later contributions is needed. In $k\sigma(k)=N$ the maps are $v_q(\sigma(p^i))$, and for $i=1,2,4$ the recipient sets at one prime are disjoint because the $i+1$ are pairwise coprime.

## Limits

A joint cost table must respect overlaps. For a two-member group containing a particular contributor, hiding implies that contributor is later, giving joint probability $1/3$, versus $1/4$ for an outside contributor. I did not replay the optimized rational tables or verify the final asymptotic constant.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A spin label at a gauge vertex is generally not uniquely recovered from the remaining incident labels. Multiple fusion channels defeat subtraction.
- Erdős 1060 (2026-12-26) · ARGUED, open for improving the bound. Price further groups only after accounting for common recipients.
