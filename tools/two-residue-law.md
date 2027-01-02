---
name: Joint law of rare residue hits on a short interval
does: Approximates the full vector of one- or two-class hit outcomes by independent residue experiments in total variation.
use_when: The event comparing two small-prime products may have arbitrary Boolean complexity.
kind: comparison
field: Sieve theory
status: proved
checked: CHECKED by Codex — bandwise truncation, summed rounding cost and exchangeability after restriction
source: https://github.com/Javilop/erdos-461-smooth-components/blob/d4b1bb10960098d1da6fcfa34a0e5416cbfc2b04/paper.pdf §6 Lemma 5 pp. 6–7
found: 2026-12-26
---

## Statement

PROVED. Fix $\xi,\beta>0$. Let $t\to\infty$ and choose an integer uniformly in any interval of $L\gg t^\xi$ consecutive integers. At any collection of primes $p<y=t^\delta$ prescribe one or two distinct classes per prime. Record which class was hit or a miss. For sufficiently small fixed $\delta>0$ depending on $\xi,\beta$, the law differs from using independent uniform residues by at most $O(\beta)+o(1)$ in total variation, with absolute coefficient on $\beta$.

## Why it works

The independent expected log product of hit primes is $O(\log y)$. Discard products above $y^A$ at cost $\le\beta$. For each remaining outcome fix the hit classes. Group misses into bands $[y^{2^{-j-1}},y^{2^{-j}})$. By Mertens the expected hits per band are bounded by an absolute $B$, and independent survival is at least $e^{-3B}$ after removing impossible misses at 2. Use Bonferroni upper and lower polynomials $U_j,L_j$ of orders $2(k+j),2(k+j)-1$. Subtract $\sum_j(U_j-L_j)\prod_{h\ne j}U_h$ from the product of uppers for a lower bound. The independent relative errors sum to $O(\beta)$ by choosing $k$ with $\sum_j e^{3B}B^{2(k+j)}/(2(k+j))!\le\beta$.

CHECKED. All terms have modulus at most $y^T$, $T=A+\sum 2(k+j)2^{-j}=A+4k+4$. Across outcomes a modulus $q$ costs $O((1+\log\log y)4^{\omega(q)})$ choices of hits, residues and distinguished band. Since $4^{\omega(q)}\le q^2$, interval rounding sums to $o(1)$ for $3T\delta<\xi$. Recover discarded mass by subtraction.

## Limits

The exponent shrinks with tolerance. This does not approximate arbitrary residues in full. On an arithmetic progression one must first invert its step modulo the tested primes. The source's separate exponential-sum estimates were not fully audited.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Wilson conditional laws do not have an exact product-modulus counting rule.
- Erdős 461 (2026-12-26) · PROVED use in the small-height case. Compare two hit products on a progression. Independent residues are invariant under swapping the two designated classes at every prime, giving probability at least one half before the comparison error.
