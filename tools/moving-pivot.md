---
name: Broadcast a pivot through a moving permutation
does: Realize one dense column shear on a primitive sparse mask in at most four times the squared width.
use_when: A repeated wiring pattern has a perfect matching but may lack loops or spare registers.
kind: construction
field: Sparse linear networks
status: proved
checked: Codex checked the two passes, cycle count and final permutation by hand.
source: https://arxiv.org/pdf/2612.41170v1, pp. 4–6, equations (1)–(3), Lemma 3.2 and Theorem 3.1
found: 2026-12-26
---

## Statement

PROVED. Let \(A\) be an \(n\times n\) binary matrix with some positive power entrywise strictly positive, and \(P\) a permutation matrix supported on \(A\). At phase \(t\) the allowed logical support is \(B_t=P^{-t-1}AP^t\). Start at any nonnegative integer phase. Using consecutive such real linear layers, preserve \(z_r\) and send \(z_v\mapsto z_v+c_v z_r\) simultaneously for every \(v\ne r\), for arbitrary real coefficients, in at most \(4n^2\) steps. Consequently every real square target of this size factors into exactly \(K=16n^3+2n+2\) real matrices supported on \(A\).

## Why it works

Each logical diagonal is available. The union digraph (column to row) is strongly connected since \(B_{\ell-1}\cdots B_0=P^{-\ell}A^\ell\). Take a shortest-path tree out of \(r\). Set \(c_r=1\), first taking nonzero coefficients. From leaves up subtract \((c_v/c_u)z_u\) at each child \(v\) except on edges out of the root. From the root down add the corresponding multiples on all edges. CHECKED the old parent cancels and only its increment survives. Split any vector with zeros into two nowhere-zero vectors by a constant shift.

Schedule as soon as dependencies allow. An edge between permutation cycles of lengths \(a,b\) recurs within \(\mathrm{lcm}(a,b)\). On a branch at most \(\gcd(a,b)\) edges use this ordered pair. Otherwise two tails agree modulo the gcd in cyclic numbering. A power divisible by \(b\) moves the later tail to the earlier one and fixes the later head, a shortcut in the invariant union. Thus the longest dependency chain costs at most \(\sum_{C,D}|C||D|=n^2\) per pass. Siblings can read simultaneously.

Two shears and a diagonal per pivot suffice for elimination, including a row addition for a zero pivot. Reverse the operations and schedule afresh. Use two invertibles around a diagonal rank projection for singular targets. Factor \(P^{-K}W\), pad by logical identities, then implement \(F_t\) physically as \(P^{t+1}F_tP^{-t}\) starting at zero. Telescoping gives \(W\).

## Limits

Exact arithmetic with unbounded weights. A tiny intermediate coefficient can be costly. No stochasticity, symmetry or norm preservation. I did not check the faster expander-specific constructions.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no use seen. Arbitrary subtraction and row scaling lose positive transfer structure.
