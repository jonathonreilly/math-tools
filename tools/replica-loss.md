---
name: Information charged to lost replica correlation
does: Bound remaining message information by one shared entropy bill and only the part of replica dependence erased by a projection.
use_when: One observation can be resampled conditionally and a coarser observation retains much of the dependence.
kind: bound
field: Information theory
status: proved
checked: CHECKED here by two KL chain rules and a rare-sector test distinguishing product likelihood from midpoint affinity.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Posterior-replicas-and-conditional-information-in-Gaussian-regression-September-27-2026/paper.pdf §3 replica information inequality, §4 application
found: 2026-12-22
---

## Statement

PROVED · On standard Borel spaces let \(S_1,\ldots,S_t\) have joint law \(Q\), common marginal \(p\), and \(K=D(Q\|p^{\otimes t})<\infty\), \(t\ge1\). A finite message \(W\) has the same joint law with each coordinate. Take \(B\) independent of everything above, \(U_i=\phi_B(S_i)\) jointly measurable, and
\[
 K'=\mathbb E_B D(Q_{U_{1:t}\mid B}\|[(\phi_B)_\#p]^{\otimes t}).
\]
With \(K_W,K'_W\) the corresponding averaged total correlations relative to products of the individual conditional marginals given \(W\), one has
\[
 t I(S_1;W\mid B,U_1)
 = I(S_{1:t};W\mid B,U_{1:t})+K-K'-(K_W-K'_W)
 \le H(W)+K-K'.
\]
Use nats throughout. A way to get matching pairs is to regenerate \(t\) independent posterior signals given common data and sample the message independently from its data kernel.

## Why it works

CHECKED · Expand \(D(Q_{S_{1:t},W}\|p^{\otimes t}Q_W)\) in both orders. This gives \(t I(S_1;W)=I(S_{1:t};W)+K-K_W\). Repeat conditionally on \(B\) after projection and subtract. Coordinatewise data processing makes the last difference nonnegative. With \(B\) fixed this also works for deterministic compression. Coupling the signals only by equal marginals misses the first equality.

## Limits

One needs a lower bound on retained correlation for savings. Continuous replicas equal almost surely can have infinite \(K\). Small KL need not force small product-likelihood variance. CHECKED · If all replicas and the message equal a common Bernoulli variable of parameter \(0<p<1\), and the projection is constant, \(K=(t-1)H(W)\) and the bound is exact. As \(p\to0\) information vanishes while the two-copy likelihood has squared distance 1 from independence in product \(L^2\). Indeed the two populated diagonal cells each contribute one to the second moment.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Worth trying as a diagnostic for a blocked gauge-invariant separator. Regenerate independent half-slabs from the same boundary and ask what dependence remains invisible after observing a coarse boundary field. The rare-sector example kills a general conversion from small KL to small \(\chi^2\). For the midpoint law the useful target is instead **full** mutual information, including the part still present in the coarse variables. Kill the proposal if either part retains an uncontrolled volume factor. Open.

  CITED · See the existing library entry `label-recovery` for the midpoint information bound. CHECKED · For a symmetric nonnegative kernel \(M=T^{D/2}/\sqrt{\operatorname{Tr}T^D}\), the joint density \(q(x,y)=M(x,y)^2\) has total mass one. Let \(r,\mu\) be its marginals. Its affinity to independence is
  \[
   e^{-I_q(X;Y)/2}\le \int\sqrt{q\,r\mu}
    =\langle\sqrt r,M\sqrt\mu\rangle\le\|M\|_{\rm op}
    \le(\operatorname{Tr}M^4)^{1/4}.
  \]
  Jensen gives the first inequality. Thus \(2\log\operatorname{Tr}T^D-\log\operatorname{Tr}T^{2D}\le2I_q(X;Y)\). For the diagonal Bernoulli example the fourth trace is \((1-p)^2+p^2\to1\), consistent with this estimate.
- Reconstruction on trees (2026-12-22) · ARGUED · Test whether boundary compression retains enough sibling dependence for the multi-state Potts reconstruction threshold. Untested.
- Yang-Mills mass gap (2026-12-29), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. The relative information of independent reports is positive. In the middle range of noise it can contain the whole signal, so it forces no loss. The expansion near Haar measure controls only strong noise. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
