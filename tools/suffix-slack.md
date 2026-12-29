---
name: Uniform strictness from a suffix maximum
does: Extract a dimension-independent deficit from two complementary slack bounds on ordered charges.
use_when: One replay supplies all inequalities, and near equality would require both a large tail and a cheap prefix.
kind: bound
field: Approximation algorithms
status: proved
checked: CHECKED by Codex — rederived the scalar deficit including small q and the tail count. Did not replay the external merging algorithm.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Single-Exponential-Recovery-and-Bounded-Price-Strictness-for-Metric-k-Median-September-24-2026/paper.pdf §8, bounded-price strictness, scalar part of the proof
found: 2026-12-26
---

## Statement

**PROVED.** Let \(q\ge1,\ d_j,a_j\ge0\) for \(1\le j\le q\), \(\sum d_j=1,\ 0\le\lambda\le T,\ T>0\). Write \(A_p=\max_{s\ge p}(a_s-d_s)\). Suppose for every \(p\)
\[
 \sum_{j\ge p}(a_p-d_j)_++\sum_{j<p}(A_p-2d_j)_+\le\lambda.
\]
Then with \(B=T+2,\ \rho=1/(200B),\ c=\rho^2/100\), one has \(\sum a_j\le\lambda+2-c\). If \(0<v\le1,\ v^2\le c/(6B)\) and \(\alpha_j\le(1+v^2)^2a_j\), then \(\sum\alpha_j\le\lambda+2-c/2\).

## Why it works

**CHECKED.** Put \(D_{p-1}=\sum_{j<p}d_j,\ E_p=\lambda+1+D_{p-1}+(p-1)d_p-qa_p\). Expand the hinges once as written and once after lowering \(A_p\) to \(a_p-d_p\). This yields
\[
 E_p\ge (p-1)(A_p-a_p+d_p),\qquad E_p\ge\sum_j(d_j-a_p)_+ .
\]
The mean of \(E_p\) is exactly \(\lambda+2-1/q-\sum a_j\). If the claimed deficit fails then \(1/q<c\), the mean is below \(c\), and Jensen gives \(\sum_j(d_j-B/q)_+<c\). Every \(2\rho q\) or fewer indices carry mass below \(1/50\).

In the last \(\lfloor\rho q\rfloor\) indices take \(s\) with \(d_s\le2B/q\) and \(E_s\le1/10\). Fewer than \((1/B+10)cq\) are excluded, less than the tail size. Rearrangement gives \(q(a_s-d_s)>\lambda+1.8\). On \(\rho q\le p\le2\rho q\), the same expression is below \(\lambda+1.02\). The suffix maximum therefore forces \(E_p>0.7(p-1)/q\) there. Both the count of such indices and \(p-1\) exceed \(\rho q/2\), forcing mean slack above \(0.175\rho^2\). Finally the multiplicative perturbation costs at most \(3v^2 B\).

## Limits

The source credits stronger constants to a prior dual construction. This proof isolates two scalar obstructions. All rows must use the same ordered data. An unbounded normalized price sends this gap to zero.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), untested.** Try ordering normalized shell costs by first elimination time. The immediate test is whether a *single* earlier budget pays for the maximum of every later excess. A bound on the current excess alone is insufficient. Check also that the normalized price does not grow like the number of lattice scales.
- **ARGUED — Sharp metric facility location bounds (2026-12-26), untested.** Use the scalar incompatibility as a stability test for proposed extremal dual examples. A varying replay across rows invalidates it.
