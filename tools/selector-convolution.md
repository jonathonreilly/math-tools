---
name: Eliminating a shared summation index by subset convolution
does: Compute a table of products summed over an extra index in polynomial overhead over the output size.
use_when: Each factor misses its own long word and enumerating the shared index for each output would be too costly.
kind: counting
field: Exact counting algorithms
status: proved
checked: Codex checked mismatched-index exclusion, common omitted bits and output accounting
source: https://hexagonmath.org/pdf/2612.08020v1 §5, Lemma 5.1, pp. 20–24
found: 2026-12-26
---

## Statement

PROVED. Let \(T=2^t\) with integer \(t\ge0,\ b\ge1,\ L\ge2^{16}T^{11}b\) integers. Over \(\mathbb Z/M\mathbb Z,\ M\ge2\), given the tables \(Y_i(x_{-i},\lambda)\) for \(T\) binary words \(x_i\) of length \(L\), omitting word \(i\), and a shared \(b\)-bit index, compute **all**
\[
S(x)=\sum_\lambda\prod_{i=1}^T Y_i(x_{-i},\lambda)
\]
in deterministic \(2^{TL}\operatorname{poly}(TL,\log M)\) time.

## Why it works

PROVED. In recursion with \(K\) words of length \(l\) and \(a\) index bits, require that each factor omit the same set of at least \(s\) positions of its own word at each fixed index. This set may depend on the index. Put \(D=64(a+1),d=2D,r=d-1\). Pick \(D\)-sets \(W_\lambda\) in \([d]\) with directed differences of size at least \(D/4\) by choosing one per pair using binary distance codes. Select \(2^r\) subsets \(C\) meeting every directed difference for distinct indices. The union bound excludes at most fraction \(2^{2a-D/4}\). Encode \(C\) as the first word's prefix, fix other prefixes externally and pair the words. Interleave the suffixes in each pair using the same binary swap pattern \(B_C\), with distinct patterns differing on at least a quarter of each index's remaining omitted positions. Greedy coding works since \(s\ge2^{14}a\).

For each decoded tuple let \(F,G\) multiply the first and second factors of all pairs respectively. Recursively tabulate sums of \(F(C_1,\lambda)\) by \(U=C_1\cap W_\lambda\) and \(G(C_2,\mu)\) by \(V=C_2\setminus W_\mu\). Convolve over \(U\sqcup V=C\) by ranked zeta and Möbius transforms.

CHECKED. A mismatch would miss \(W_\mu\setminus W_\lambda\). Equal selectors force \(C_1=C_2=C\) once the indices agree. Subtract the terms with unequal selectors by one recursive call per \(C\) indexed by \((\lambda,C_1,C_2)\). At each differing swap the product within a pair omits the same bit, leaving at least \((s-r)/4\) omitted bits. Child index length is \(a+2r\). The child output multiplier is \((2\cdot2^d+2^r)/2^r=5\) for \(\log_2 T\) levels. At one word sum Möbius coefficients on the visible subcubes before a single zeta transform.

## Limits

This is an entire truth table, exponential in total word length. The large omission requirement pays for repeated coding. No audit of tape simulation, protocol compiler or hierarchy argument. For exact nonnegative counts choose a modulus exceeding the largest sum.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. Discretizing link integrals to form these tables would introduce an uncontrolled dependence on the cutoff.
