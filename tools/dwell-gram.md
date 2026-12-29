---
name: Centered dwell covariance and loss of one gateway dimension
does: Bound the rank and sign of two-run statistics, including a fourth-order sampling artifact under a rank-one interface.
use_when: A reversible hidden chain is sampled in two classes and consecutive durations may be censored.
kind: rigidity
field: Markov chains
status: proved
checked: CHECKED by Codex by summing run probabilities and factoring the cross-block to second order
source: https://hexagonmath.org/2612.07033v1 §2, Theorems 2A and 2C
found: 2026-12-26
---

## Statement

PROVED. Let \(Q\) be a finite irreducible reversible continuous-time Markov generator on two nonempty classes \(O,C\), with stationary diagonal matrix \(\Pi\). Observe at spacing \(h>0\), put \(S=\Pi^{1/2}Q\Pi^{-1/2},\ M=e^{hS}\), and use the stationary law conditioned on an entry from \(C\) into \(O\) at the observation origin. Let \(N,N'\) be successive positive \(O\)-run lengths with intervening \(C\)-run \(L\). For the same bounded real vector function \(f\) on both runs,
\[
 \operatorname{Cov}(f(N),f(N'))\succeq0,\qquad
 \operatorname{rank}\le\operatorname{rank} M_{OC}-1 .
\]
This holds also conditioning on \(N,N'\le a,\ L\le b\) for positive integral caps. Without caps, if \(\operatorname{rank}Q_{OC}=1\), the covariance has Frobenius norm \(O(h^4)\) for fixed finitely many probes \(e^{-s h(N-1)}\), \(s>0\), and \(O(h^6)\) for \(z^{N-1}\) with fixed \(0<z<1\).

## Why it works

CHECKED. Set \(v_O=(\sqrt{\pi_i})_{i\in O}\), \(u=(I-M_{OO})v_O\), \(J=v_O^Tu\), \(B=M_{OC}(I-M_{CC})^{-1/2}\). Summing over the intervening run gives pair masses
\(u^T M_{OO}^{n-1}BB^T M_{OO}^{m-1}u/J\).
For cap \(b\) insert \(I-M_{CC}^b\) between \(B,B^T\), still positive. Restricting both ends equally preserves the Gram representation. Centering projects off the nonzero vector obtained by summing the run feature vectors, removing one dimension.

For the uncapped case that vector before normalization is \(x=B^Tv_O\) with \(\|x\|^2=J\asymp h\). Write \(E=S_{OC}\). The expansion
\(M_{OC}=h(I+hS_{OO}/2)E(I+hS_{CC}/2)+O(h^3)\)
gives a rank-one approximation to \(B\) of error \(O(h^{5/2})\) since \(-S_{CC}\succ0\). The leading right direction is within \(O(h^2)\) of the line of \(x\). Hence \(BP_{x^\perp}=O(h^{5/2})\). Squaring and dividing by \(J\) gives \(O(h^4)\). The end factors \(u^T(I-zM_{OO})^{-1}\) are bounded for scaled probes and \(O(h)\) for fixed ones.

## Limits

ARGUED. A total-duration cut couples the two ends. Even two independent uniform lengths in \(\{1,2\}\) conditioned on sum at most three have covariance \(-1/9\). Reserve enough recording time for the entire box before admitting an entry. The small-step constants are chain dependent. I did not check the data analysis.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. Reversible time-slice dynamics may pass this rank test with arbitrarily slow hidden modes.
