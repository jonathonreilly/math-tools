---
name: Encoding a theta fibre by affine spanning tuples
does: Convert a prescribed finite count into the exact number of lattice classes with the same theta series.
use_when: Local sign choices must mask labels while keeping the resulting global objects inequivalent.
kind: construction
field: Lattices and binary linear algebra
status: proved
checked: CHECKED the block reversal system and binary rank count by hand.
source: https://doi.org/10.5281/zenodo.25651575 pp. 3–6, Theorem 3 and §4.1
found: 2026-12-26
---

## Statement

PROVED. Take labelled affine spaces \(\alpha_i+U_i\) in \(V=\mathbb F_2^r,\ r\ge1\), with \(\sum U_i=V\), and bases \(b_{ij}\) of \(U_i\). Suppose at least one tuple \(y\) of representatives spans \(V\) and sums to zero. On \(g\) blocks of sizes \(1+\dim U_i\) take the metric in [finite length recovery](finite-length-recovery.md). On integer vectors of common parity within each block put
\[
 \rho_i(x)=(x_{i0}\bmod2)\alpha_i+\sum_j ((x_{ij}-x_{i0})/2\bmod2)b_{ij},\quad K=\ker\sum_i\rho_i .
\]
For every such spanning zero-sum tuple choose an all-odd \(a\) with \(\rho_i(a)=y_i\) by setting the first coordinates to one and the others to one plus twice the corresponding bit. The lattices \(2K+\mathbb Za\) give the entire theta fibre once up to isometry, with \(2^{g-r}\) automorphisms each.

## Why it works

PROVED. On any odd sign orbit the half-difference congruences fix all signs except reversal of each block. The remaining system has columns \(y_i\), hence \(2^{g-r}\) solutions. A rank drop gives extra hits on the lift's own orbit. Finite recovery gives the even part after aligning one vector odd on each individual block. Other blocks are even there, so their signs agree modulo four. Independence of each basis forbids partial block reversals preserving \(K\).

CHECKED recipe for \(N=2^s M,\ M>1\) odd of bit length \(k\). Take rows indexed by zero bits \(i\) of \(M-1\) in positions \(1,\ldots,k\) from the right. Row \(i\) is zero before \(i\), then \(1+x_i,x_{i+1},\ldots,x_k\). Columns vary independently on affine lines. A sum of two or more rows is one in the second selected row's pivot column. Thus only a zero row fails rank, precisely when the last nonzero bit of \(x\) is forbidden. The accepted count is \(1+(M-1)\). Add \(s\) new directions with columns \(f_j+u_je_1\), then a final free \(V\)-column forced by zero sum. For \(M=1\) use \(s\) free binary entries, one constant one and a balancing entry in dimension one.

## Limits

Repeated directions inside one block can overcount classes. The recovery lemma is needed to exclude unrelated real competitors. No independent check of the later dimension-optimality bounds.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. Equal theta spectra cannot themselves distinguish gaps.
- Isospectral flat tori (2026-12-26). ARGUED, open. Test improved dimension bounds by optimizing the number and dimensions of affine blocks for the specified count.
