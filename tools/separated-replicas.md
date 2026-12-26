---
name: Separated replicas at bounded entropy cost
does: Obtain a posterior with a joint sample of large simplex volume and little total correlation by revealing a random scale and a pass bit.
use_when: Independent copies can nearly lie in an affine subspace and selection must preserve the updated marginal exactly.
kind: construction
field: Geometric probability and information theory
status: proved
checked: CHECKED here by deriving the small-ball version, the finite stopping budget and the conditional-product identity. No verification of the final learner bound.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Localization-costs-and-information-growth-for-exact-Gaussian-observations-September-27-2026/paper.pdf §10 Localization by separated tuples, entropy cost of obtaining a separated tuple and tuple comparison
found: 2026-12-22
---

## Statement

PROVED · The paper uses the construction on a spherical slice. CHECKED · Here is a version independent of the observation model. Let \(S\sim P\ll\lambda\) on \(\mathbb R^d\), \(D(P\|\lambda)<\infty\), where \(\lambda\) is a probability satisfying \(\lambda(B(x,t))\le Bt^n\) for all balls, \(0<n\le d\), \(B>0\). Let \(P\) be supported on a known ball of radius \(r>0\). Fix an integer \(2\le l\le d+1\) with \(v=l-2<n\). Set \(p_0=1/(4l),\ u=1+\log(1/p_0)\). Choose \(a\ge1\) such that, for \(\eta=e^{-a}\),
\[
 L=9^d(1+2/\eta)^v,\quad c=na-\log L-u>0,\qquad
 J=D(P\|\lambda)+\log(Br^n).
\]
There exists a randomized countable record \(C\) specifying a ball of radius \(r_C=r\eta^N\) containing the signal, such that, with \(P_C=\mathcal L(S\mid C)\),
\[
 H(C)\le(\log L+u)\mathbb E N+u,\qquad
 \mathbb E[D(P_C\|\lambda)+\log(Br_C^n)]+c\mathbb E N\le J+u.
\]
For almost every record there is a symmetric law \(Q_C\) of \(l\) points, each of law \(P_C\), satisfying
\[
 D(Q_C\|P_C^{\otimes l})\le\log 2,\qquad
 \sqrt{\det(D^tD)}\ge(\eta r_C)^{l-1}\quad Q_C\text{-a.s.},
 \quad D=[s_j-s_1]_{j=2}^l .
\]
All entropies are in nats. The procedure can be run conditionally on common observations.

## Why it works

PROVED · In the current ball of radius \(R\), look for an affine plane of dimension at most \(v\) whose open \(2\eta R\)-tube has conditional probability greater than \(p_0\). Use the first in a countable dense family. Record membership. On a hit move to the first covering ball of radius \(\eta R\) in a fixed maximal separated net and record its index. On a miss stay in place. Always update the law. If no test fires, *every* open \(\eta R\)-tube has mass at most \(p_0\) by approximation. Draw \(l-1\) fresh samples from the current law with \(S\) as first point. Record only whether the volume test passes, then stop on success or update and repeat on failure. Each successive height fails with probability at most \(p_0\), so passing has probability at least \(1-(l-1)p_0>1/2\).

CHECKED · On a hit each eligible net center is within \(3\eta R\) of the plane. Project to the plane and cover by at most \((1+2/\eta)^v\) balls of radius \(\eta R\). In each group the separated centers fit in an ambient ball of radius \(4\eta R\), leaving at most \(9^d\) by packing. The test is determined by the record so far. A refinement or a stop has probability \(p\ge p_0\), and binary entropy is at most \(pu\). Truncating after any number of decisions gives the displayed record bound and expected decision count at most \((1+\mathbb E N)/p_0\) for those truncated counts.

At each finite truncation the expected new \(J\) equals \(J+I(S;C)-na\,\mathbb E N\), and is nonnegative because the signal lies in the specified ball. Use \(I\le H\). This bounds the expected decision count uniformly and gives termination, then monotone convergence of record entropy and Fatou for the nonnegative budget. At the last node let \(\mu\) be the pre-test law. Condition \(\mu^{\otimes l}\) on the symmetric passing event of probability \(p\). Its first marginal is exactly \(P_C\), as are the others, and
\[
 D(Q_C\|P_C^{\otimes l})=\log(1/p)-l D(P_C\|\mu).
\]

## Limits

The final marginal can differ from the pre-test marginal. Recording the auxiliary samples breaks the argument. The estimate is for expected log scale. Inverse powers of the final radius need a separate tail bound. When the plane search uses side information, the cheap encoding is conditional on that information.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct Wilson estimate. One could ask for separated conjugacy-invariant features in a seam posterior. Check first for a small-ball exponent exceeding the dimension of every tested plane and a bounded initial \(J\). A law supported on one flat stratum can fail this test. Untested.
- Falconer distance problem (2026-12-22) · ARGUED · Try this before a pinned configuration argument needing transverse simplices for a Frostman measure. Test whether the incidence loss can be paid in log scale. A negative power of the random scale defeats the stated budget. Untested.
