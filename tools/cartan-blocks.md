---
name: Exact scalarization at a character conductor
does: Converts a long matrix phase to a product of scalar phases when alternating rank-one errors lie in the character kernel.
use_when: Only alternate blocks have a singular-value gap and conditioning on rare valuations loses mass.
kind: multiscale
field: Random matrix products over local fields
status: proved
checked: CHECKED by Codex by bounding the full error ideal and retaining unnormalized fibers.
source: https://hexagonmath.org/2612.07642v1 §§4.3–4.5, pp. 13–15
found: 2026-12-28
---

## Statement

**PROVED deterministic step.** For a prime \(p\), let \(A_1,\dots,A_{2k+1}\) be matrices of the same square size over \(\mathbb Q_p\) with all entries in \(p^{s_i}\mathbb Z_p\) for integer \(s_i\). For each odd \(i\) suppose \(A_i=p^{s_i}(u_i v_i^T+p^{g_i}R_i)\) with integral vectors and matrix and integer \(g_i\ge0\). For \(\xi\in p^{-N}\mathbb Z_p^d,\ h\in\mathbb Z_p^d\), if \(\sum_i s_i+\min_{i\ {\rm odd}}g_i\ge N\), then for the standard character trivial on \(\mathbb Z_p\),
\[
\psi(\xi^T A_1\cdots A_{2k+1} h)
=\psi\left(C\prod_{j=1}^k v_{2j-1}^T A_{2j} u_{2j+1}\right),
\quad C=p^{\sum_{i\ {\rm odd}}s_i}(\xi^Tu_1)(v_{2k+1}^Th).
\]

## Why it works

**CHECKED.** Any summand with an error lies in \(p^{\sum s_i+\min g_i-N}\mathbb Z_p\). There is no factor for the number of paths. The sole remaining product telescopes to the stated scalar factors. For independent blocks condition on the odd ones. On good events factoring over the even blocks, partition each nonzero scalar \(X_j\) by its valuation \(b_j\). For \(r=-v_p(C)-\sum b_j>0\) reduce each unit part modulo \(p^r\). Use the measures \(P(\text{good}_j,v_p(X_j)=b_j,\operatorname{unit}(X_j)\in\cdot)\), without division by fiber probability. Their ball bounds are inherited from the unrestricted law. Sum the resulting multilinear estimates over valuation tuples.

## Limits

**CHECKED.** A vanishing endpoint or \(r\le0\) gives no cancellation. The probability of bad blocks, number of tuples and nonconcentration exponent must be controlled independently. The paper uses random-product large deviations and a separate sum theorem. I did not audit either.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No exact conductor for real exponential weights. A rank-one approximation on alternating slabs would require a uniform bound on the discarded part, close to the original obstruction. Reject if the norm loss accumulates with the cutoff.
