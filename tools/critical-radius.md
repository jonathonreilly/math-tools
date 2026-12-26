---
name: Cancellation at a maximizing mass radius
does: Compare information left by independent measurements with that left by measurements used in selecting the message.
use_when: A local concentration term occurs in both an entropy estimate and a log density estimate with opposite signs.
kind: comparison
field: Information theory
status: proved
checked: CHECKED here by chain rule, disjoint packing and the two refinement charges. Alternative hybrid and fiber arguments not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Replacing-Gaussian-observations-in-memory-constrained-inference-September-27-2026/paper.pdf §§2–4 information identity, mixed projection moment and critical-radius comparison
found: 2026-12-22
---

## Statement

PROVED · For sufficiently large \(d\), take \(m=k=\lfloor d/10\rfloor,\ \ell=\lfloor d/2\rfloor\). A unit direction \(S\) is uniform and independent of a standard Gaussian \(m\times d\) matrix \(A\). A countable \(W\) may depend arbitrarily on \((S,A)\), with entropy \(\le d^2\) nats. In law 1 append \(\ell-m\) independent fresh Gaussian rows to \(A\) to obtain \(G\). In law 0 retain \((S,W)\) and draw all \(\ell\) rows independently afresh. For \(J_i=I_i(S;W\mid G,GS)\),
\[
 J_0-J_1\le C d
\]
with absolute \(C\).

## Why it works

PROVED · With \(Y=GS\) and \(F_w=\mathcal L(S\mid w)\), the chain rule gives
\[
 J_0-J_1=h_0(Y\mid G,W)-h_1(Y\mid G,W)-I_1(S;G\mid W)
 \le h_0(Y\mid G,W)+\mathbb E_1\log p_{F_W}(G,Y).
\]
Here \(p_F\) is the projected density for fixed \(G\). Data processing the conditional dependence to \(Y\) pays for using it under law 1.

Select the first dyadic \(R=2^{1-j}\), \(j\ge0\), maximizing \(F_w(B(S,R))/R^\ell\). Let \(a\) be the ceiling of the natural log of that maximum. Add \(E=(j,a)\) to \(W\). Since \(F_w\le\sigma/P(w)\), the maximum is attained and \(H(E\mid W)\le C\log(d+1+H(W))\) by counting the possible levels.

CHECKED · A maximal \(2R\)-separated set in a class has at most \(e^{1-a}R^{-\ell}\) points by disjoint original balls. Coding the center costs its log, and the Gaussian residual entropy costs at most \(\ell\log R+O(d)\), leaving \(-a+O(d)\). Conversely, a ball of radius \(t\) meeting the class fits on its support inside a dyadic ball of radius at most \(4t\) about a selected point for \(t\le1\). If the conditional class probability is \(\eta\), the restricted probability has growth coefficient \(4^\ell e^a/\eta\) and density cap \(1/(\eta P(w))\). The [mixed moment](mixed-projections.md) gives back \(+a\) after taking logs. Row bias costs at most \(H(W)/k\). Normalizing the class and removing the refinement each cost \(H(E\mid W)\), leaving at most
\[
 H(W)/k+Cd+2H(E\mid W)+\log(1+H(W,E)).
\]

## Limits

One-sided. The radius must maximize under the original conditional law. Conditioning first and optimizing separately loses cancellation. The price \(Cd\) cannot be subtracted as though it were a common volume term.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No present application. For two differently sized tori one would need a common local law and the same realized score on both sides, with the correct multiplicity. Test whether the score remains unchanged under seam gluing. Even equal leading volume growth would not control the residual. Untested.
