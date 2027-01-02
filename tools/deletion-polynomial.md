---
name: Two zero tests for minimal feasible supports
does: Counts weighted minimal supports from a separable expansion for their witness counts.
use_when: Feasibility is upward closed but the witnesses can all change after a deletion.
kind: counting
field: Enumerative combinatorics
status: proved
checked: Codex checked the masking correction and signs for infeasible and redundant supports.
source: https://github.com/jrusakie/erdos-1189/blob/1d0634f03ba9b595323786302f77a6add4ec4b3b/1189.pdf p. 4, Proposition 5, equation (6)
found: 2026-12-26
---

## Statement

**PROVED** for residue covers. **CHECKED** Let \(D\) be finite, \(1\le k\le |D|\), \(C(A)=\sum_i a_i\prod_{d\in A}u_i(d)\) a nonnegative integer count, with positivity upward closed. Let \(C^{[j]}\) replace every \(u_i(j)\) by 1 and put \(C_1=\sum_{j\in D}C^{[j]}-(|D|-k)C\). Suppose on size \(k\) inputs both \(C,C_1\le b\), integer \(b\ge1\). In the algebra of these lists (concatenate for addition, multiply coefficients and coordinate values pairwise for products) expand
\[
 W=\prod_{r=1}^b(r-C_1)-\prod_{r=1}^b(r-C).
\]
Then for arbitrary scalar weights \(w_d\) over the reals, the sum of \(\prod_{d\in A}w_d\) over inclusion-minimal positive \(k\)-sets is
\[
 \frac{[z^{|D|-k}]}{b!}\sum_{(a,u)\in W} a\prod_{d\in D}(z+w_du(d)).
\]

## Why it works

**CHECKED** On \(k\)-sets masking an absent index repeats \(C(A)\). Subtraction leaves the sum of all single-deletion counts. The product divided by \(b!\) tests zero. The difference selects feasible supports with no feasible deletion. Evaluation is multiplicative, so the coefficient supplies all supports at once.

**PROVED** For moduli dividing \(N\), use one term per \(T\subseteq\{0,\dots,N-1\}\) with sign \((-1)^{|T|}\) and coordinate \(d-|T\bmod d|\) by exclusion of missed sites.

## Limits

An identity, potentially larger than brute force. Upper bounds on both integer counts and upward closure matter. I did not replay the numerical enumerations.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use. Nonzero Wilson weights do not give a bounded integer witness count.
