---
name: Multiplicity cost of sharing SU(2) commutator inputs
does: Give a full power-trace bound for independently refreshed blocks and show how a common input defeats it with exactly the same single-loop law.
use_when: Many loop variables see noncommuting rotations and individual spectral gaps conceal how many modes survive together.
kind: decay-and-gaps
field: Compact groups and transfer operators
status: claimed
checked: CHECKED by Codex by angular integration and the shared-input moment recurrence. Lean checked the scalar recurrence comparison and the uniform budget for D at least 40.
source: Local model here, inspired by shared samples in https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026.pdf §5 and star couplings in https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-hyperbolic-group-with-no-geometric-CAT0-action-September-25-2026/paper.pdf §4. Neither source claims this transfer.
found: 2026-12-26
---

## Statement

CHECKED by hand. Consider $n$ SU(2) holonomies with product probability Haar, on the Hilbert space of functions invariant under **separate conjugation in each slot**. At each step sample $a_1,\ldots,a_n$ with Haar marginals. The vectors in disjoint blocks of a fixed partition are independent. Dependence inside a block is arbitrary. Independently take all $b_i,c_i$ Haar and independent heat increments $H_i$ of time $1/n$ from the identity on the unit round three-sphere. Right-multiply slot $i$ by
$$
 c_i(a_i b_i a_i^{-1} b_i^{-1}) c_i^{-1}H_i .
$$
Use fresh randomness each step, including the $a_i$. Write $T$ for this Markov operator, $Z(k)=\operatorname{Tr} T^k$ on the specified space and $h_D=2\log Z(D)-\log Z(2D)$ for integer $D\ge3$. Then

* If every block has at most $D$ slots, $0\le h_D\le4n\,2^{-D}$. In particular $h_D<1/1600$ for $D\ge40$ and $n\le24D^3$.
* If $a_i$ are all the **same** Haar sample at each step, $h_D\ge n\log2-D(3+2\log(n+1))$. This diverges for $n=D^3$. All single-slot transition kernels agree exactly with those in the first case.
* On the unit circle with the same prescription, the commutators are trivial and $h_D\ge n\log2-D$ in both cases.

## Why it works

Write $\chi_d(\theta)=\sin(d\theta)/\sin\theta$ for $d=1,2,\ldots$. These form an orthonormal basis of class functions by the sine basis and Haar angle density $2\sin^2\theta/\pi$. They have Laplace eigenvalue $-(d^2-1)$ by the radial Laplacian $\partial_\theta^2+2\cot\theta\,\partial_\theta$. The integral of $\chi_d(u c v c^{-1})$ in Haar $c$ equals $\chi_d(u)\chi_d(v)/d$. Indeed the real part of the product is uniform between $\cos(\theta_u+\theta_v)$ and $\cos(\theta_u-\theta_v)$ by the uniform axis dot product. Integrate the derivative of $\cos(d\arccos t)/d$ and extend by continuity.

Average first in $c_i$ and then in $b_i$. The tensor of the characters labelled by $\mathbf d$ has eigenvalue
$$
 \lambda_{\mathbf d}
 =\exp\left[-n^{-1}\sum_i(d_i^2-1)\right]
   \mathbb E\prod_i\frac{\chi_{d_i}(a_i)^2}{d_i^2}.
$$
Thus $0\le\lambda\le1$, the constant mode has eigenvalue one, and heat makes all traces finite. In particular $\log Z(D)\le h_D\le2\log Z(D)$.

In a block of $m$ slots let $r=\max d_i$. All factors in the expectation are at most one, and **one** maximal index costs $1/r^2$ by orthogonality regardless of the dependence. There are at most $r^m$ label lists with maximum $r$. Independence across blocks factors the trace. Each block contributes at most
$$
 1+\sum_{r\ge2}r^{m-2D}\le1+2^{-D}(1+2/(D-1))\le1+2^{1-D}.
$$
Take logs and use at most $n$ blocks. The conclusion even permits the heat time to shrink faster. The independent-block upper estimate discards the heat multiplier.

For a common input, retain every label in $\{1,2\}^n$. Each eigenvalue is at least $e^{-3}\mathbb E t^{2n}$ with $t=\operatorname{Re}_{\mathbb H}a$. Integration by parts in density $2\sqrt{1-t^2}/\pi$ gives the successive moment ratio $(2k+1)/(2k+4)\ge(k+1)^2/(k+2)^2$, so $\mathbb E t^{2n}\ge(n+1)^{-2}$. Sum all $2^n$ terms before taking logs. On the circle the same count on frequencies zero and one gives $\lambda\ge e^{-1}$.

CHECKED a two-leaf rejection test for [star couplings](star-extensions.md). On one step use the product of the two normalized fundamental traces of the increments as a bounded test. With a common input its mean is $e^{-6/n}\mathbb E t^4=e^{-6/n}/8$. With independent inputs the mean is $e^{-6/n}(\mathbb E t^2)^2=e^{-6/n}/16$. The joint law is therefore at total variation distance at least $e^{-6/n}/32$ from the independent one. This concerns the specified coupling.

## Limits

This is an exactly specified comparison model. Class-function multiplicity is one per label. A full group Hilbert space, constraints between loops or a noncentral conditional kernel require new counts. The shared-input example has a gap even on the whole product since each nonconstant eigenvalue is at most $1/4$. It still fails the trace test. No necessary block-size threshold is claimed. [Lean](../work/openai/b31/Sharing.lean) checks the moment comparison after clearing denominators, exponent count and uniform budget. The group calculation is by hand.

## Tried on

- Yang–Mills (2026-12-26). CHECKED a nonabelian pressure contrast in this model with $n$ of order $D^3$, allowing groups of $D$ dependent slots. ARGUED try a conditional character bound for several disjoint sets of loop labels on a physical slab. The first rejection test is the simultaneous fundamental labels. A common almost-trivial input of only polynomial rarity can protect exponentially many of them. Independent Haar conjugations, a block decomposition and this diagonal transfer have not been obtained for the Wilson law. Open.
- Mixing of high-dimensional compact-group walks (2026-12-26). CHECKED that the same one-coordinate kernel and a uniform spectral gap allow opposite large-product trace behavior. This gives a test for claims based exclusively on marginal mixing.
