---
name: A fixed evaluator with hard random subcubes
does: Obtain one polynomial-time evaluator admitting slices of exponentially small correlation against every fixed-width CNF on most thin restrictions.
use_when: The relevant restriction scale is known only after fixing the lower-bound constant.
kind: construction
field: Boolean circuit complexity
status: proved
checked: CHECKED by Codex for the pivot argument, moment exponent and simultaneous order of quantifiers. The full circuit and sparsification bookkeeping were not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Beyond-the-Square-Root-Exponent-for-Depth-Three-Boolean-Circuits-September-23-2026/main.pdf §§4–6, disjoint sparse partition, hard slices and lower bound.
found: 2026-12-26
---

## Statement

PROVED · Let \(d=\lfloor n/5\rfloor\ge64,\ r=\lceil d^{2/3}\rceil\), and \(t\) the largest even integer with \(t^6\le d\). Use \(d\) data bits \(x\), \(d+r-1\) bits \(u\), the \(r\) low coefficients of a monic degree-\(r\) binary polynomial \(P\), and \(t\) elements \(\beta_j\) of \(R=\mathbb F_2[Z]/P\), ignoring surplus bits. Put
\[
 h=\sum_{i=1}^r Z^{i-1}\sum_{a=1}^d u_{i+a-1}x_a,\qquad
 g=(-1)^{[Z^0]\left(\sum_{j=0}^{t-1}\beta_j h^j\bmod P\right)}.
\]
For each fixed integer \(b\ge1\), \(B>0\), and all sufficiently large \(n\), fix the non-data bits **once** so that with \(p=B/\sqrt d,\ m_0=pd\) the following failure probability is at most \(4\cdot2^{-m_0/16}\). Retain bits independently at rate \(p\), fixing the others uniformly. Failure means the live dimension \(m\) lies outside \([m_0/2,2m_0]\) or some width-\(b\) CNF indicator has absolute uniform correlation with the restricted sign greater than \(2^{-m/8}\).

## Why it works

CHECKED · For existence choose irreducible \(P\). For each nonzero difference, its last one exposes a new pivot of the random Hankel matrix in each row. There are \(2^m-1\) possible nonzero differences in the subcube, so noninjectivity costs at most \(2^{m-r}\). Given injectivity, interpolation of a random degree-below-\(t\) polynomial makes the signs \(t\)-wise independent. A sparse test's unnormalized sum has even moment at most \(t^t2^{mt/2}\) since singleton occurrences vanish. A normalized threshold \(2^{-m/4}\) costs probability at most \(t^t2^{-mt/4}\).

PROVED · Split every bounded-width test disjointly into at most \(2^{m/8}\) tests with at most \(M(b)m\) clauses. Branch on the smallest eligible sunflower's core being true or all its literals false, retaining false-core units separately so active insertions alone pay for deletions. Union bound over only \(2^{O_b(m\log m)}\) sparse tests before adding the disjoint pieces. A binomial tail and averaging fix the slice. The evaluator itself works for every monic modulus and needs no search.

## Limits

The proof chooses the slice nonuniformly, with \(b,B\) fixed before \(n\). It supplies no single seed good on every restriction. The sparse count depends on fixed width.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen. The signs are designed by choosing parameters, whereas the Wilson action fixes its weights and the transfer estimate concerns a specified observable family.
