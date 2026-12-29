---
name: Detecting phase differences with sparse fields
does: Converts a first unequal local moment into a corner incompatible with a holomorphic pressure bound.
use_when: A common mean conceals possible phase differences and a cone of local sources is zero-free.
kind: rigidity
field: Statistical mechanics
status: proved
checked: CHECKED by Codex for the balanced evaluations and dyadic approximation. The zero-free theorem is a cited input.
source: https://hexagonmath.org/2612.07648v1 §2 and §§7–8, Lemmas 7.2, 8.1 and Proposition 8.2, pp. 11–14
found: 2026-12-28
---

## Statement

**PROVED** using a **CITED** Lee–Yang theorem. In the nearest-neighbor, zero-field unit \(O(N)\) ferromagnet on \(\mathbb Z^d\), \(d\ge1,N\ge2,0<\beta<\infty\), let \(m\) be the maximum length of a stationary mean. Among Gibbs laws invariant under \(2\mathbb Z^d\) with common site mean \(mu\) for a fixed unit \(u\), there is just one. The argument uses tail triviality of the ergodic components, common one-site means within each component, invariance of the laws on this face under the stabilizer of \(u\), and the finite-volume nonvanishing region \(\Re h_{x,1}>|\Im h_{x,\perp}|\).

**PROVED analytic test.** If a real \(g\) on \(|b-1|\le\rho\) admits holomorphic approximants on a neighborhood of the complex disk, with complex norm \(O(t^{1-k})\) and real error \(O(t)\) for \(t=2^{-n}\), integer \(k\ge2\), then \(g\) is continuously differentiable on the middle half.

## Why it works

**PROVED mechanism.** Rotate so \(0<u_1<1\). For the first differing degree \(k\) compare each law to a reference on the face by \(P_\mu(v)=(\mu-\mu_0)(\sum_{x\in D} v_x\cdot S_x)^k\). Unit length and agreement below \(k\) make each polynomial separately harmonic. On \(v_{x,1}>0\), no nonzero polynomial in their span has constant weak sign. Indeed isolate a leading multidegree by successive positive scalings. A nonnegative homogeneous harmonic slice of positive degree on a hemisphere must be a multiple of its first coordinate, by parity and orthogonality against 1 or that coordinate. Their product violates the oblique stabilizer symmetry. Separation now places zero inside the convex hull of evaluations. Choose finitely many spanning evaluations summing to zero, absorbing positive weights by \(k\)-th roots. Choose \(v_1\) that distinguishes laws.

Use \(f_i=\exp(t b_i\sum v_{i,x}\cdot S_x)\), \(b_1=b\), other \(b_i=1\). Independently activate each pattern at even sites with probability \(2^d\delta\), add a background \(\delta H u\) and divide the expected log partition ratio by \(\delta V\), subtracting \(Hm\). In order take volume to infinity, density to zero, then \(H\) to infinity. The paper sandwiches a holomorphic limit \(F_t=O(t)\) on a fixed smaller disk between
\[
\sup_{\rm phases}\sum_i\log\mu(f_i),\qquad
\sup_{\rm face}\sum_i(\log c_i+\mu(f_i)/c_i-1).
\]
Isolated boxes, the conditional entropy inequality and tail triviality give the lower estimate. Jensen over the activations gives the upper one. \(H\) selects the face. The zero-free cone handles overlaps.

**CHECKED.** With \(c_i=\mu_0(f_i)\), both bounds after subtracting \(\sum\log c_i\) and multiplying by \(k!/t^k\) equal \(\sup_\mu(b^k-1)P_\mu(v_1)+O(t)\), since the leading term is affine. This has unequal one-sided slopes. But Taylor truncation at \((k+1)n\) on the half disk costs \(O(2^{-2n})\). Markov's polynomial inequality bounds the successive derivative differences by \(O_\rho((k+1)^2(n+1)^2 2^{-n})\), summable, proving the analytic test.

## Limits

**ARGUED.** A shrinking disk or mere pointwise convergence can admit corners. The earlier cluster analysis, holomorphic compactness in the sparse limit and external Lee–Yang theorem were not independently verified.

## Tried on

- **Yang–Mills (2026-12-28), CHECKED failure of direct transfer.** A single elementary Wilson square permits longitudinal link sources with positive real parts and a zero on any periodic cube of side at least three at \(\beta>0\). See [the link test](../coverage.md#a-zero-inside-the-proposed-field-cone). Changing to traces of loops still permits a zero for [three joined rectangles](joined-loop-zero.md) when their width is large compared with \(1+\beta\). A restricted source class needs its own zero-free domain.
