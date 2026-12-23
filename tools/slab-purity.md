---
name: Rare-event deletion in a reflected transfer kernel
does: Turn a conditional tail in a half slab and a rank-one fit on its retained paths into an upper bound on a full log partition ratio.
use_when: A positive path integral can be split at two faces, and a tractable restriction need not preserve transfer positivity by itself.
kind: decay-and-gaps
field: Probability and mathematical physics
status: conditional
checked: CHECKED by Codex by kernel domination, singular values and a product-law test. Lean checks the integer costs in the worked example. The required fit is open.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000021-shannonkem-from-random-codes/tex/failures.tex#L176-L185 One block, probabilistic input only. Extension derived here, see ../coverage.md under Reflected slabs.
found: 2026-12-22
---

## Statement

**CHECKED · conditional extension.** The note proves a neighborhood tail bound. The transfer argument here is separate. Let \(K(x,y)\ge0\) be a nonzero real square-integrable kernel on two probability spaces, from the \(y\) space to the \(x\) space. Write \(\|\cdot\|_2\) for Hilbert–Schmidt norm and \(\|\cdot\|_1\) for trace norm. Suppose a half path of weight \(K\) is retained with conditional probability \(1-u(x,y)\), given its ends. Set
\[
 B=K(1-u)\quad\text{pointwise},\qquad
 dP_K=\frac{K^2}{\|K\|_2^2}\,dx\,dy,\qquad \delta^2=E_{P_K}u^2<1 .
\]
Here \(dx,dy\) denote the reference measures. A uniform bound on \(u\) suffices in place of \(\delta\). For \(A=K^*K,\ C=B^*B\),
\[
 \|A-C\|_1\le 2\delta\operatorname{Tr} A.
\]
If a rank-at-most-one kernel \(R\) satisfies \(\|B-R\|_2\le\epsilon\|B\|_2\) and \(v=\epsilon+\delta<1\), then
\[
 0\le \log\frac{(\operatorname{Tr} A)^2}{\operatorname{Tr}(A^2)}
 \le -2\log(1-v^2)\le \frac{2v^2}{1-v^2}.
\]
It suffices that the mutual information of the two ends under \(dP_B=B^2\,dx\,dy/\|B\|_2^2\) be at most \(\epsilon^2\) nats.

## Why it works

The loss is exactly \(\|K-B\|_2/\|K\|_2=\delta\). Equivalently, \(\delta^2\) is the chance that **both** conditionally independent half paths fail when their common ends have law \(P_K\). This gives a second way to estimate it without a worst-case boundary bound. Factor the difference as \(K^*(K-B)+(K-B)^*B\) and use the trace ideal inequality. Pointwise \(0\le B\le K\) implies \(\|B\|_2\le\|K\|_2\). The triangle inequality now pays the loss before squaring. The best squared rank-one residual of \(K\) is \(\|K\|_2^2-\|K\|_{\rm op}^2\) by projecting onto its top singular vector. Thus the top eigenvalue of \(A/\operatorname{Tr}A\) is at least \(1-v^2\). Keep its square in the purity.

For the information test let \(p\) be the density of \(P_B\), \(q\) the product of its marginal densities. The unit rank-one kernel \(\sqrt q\) has inner product \(s=\int\sqrt{pq}\) with \(B/\|B\|_2\). Jensen applied to \(\sqrt{q/p}\) under \(p\) gives \(s^2\ge e^{-I}\), with \(I=\int p\log(p/q)\). Projecting onto this kernel costs squared relative error \(1-s^2\le I\). One can use **any** product density with enough affinity instead.

## Limits

A mean one-half failure probability \(a\) only gives \(\delta\le\sqrt a\) in general. A small operator norm error alone cannot replace Hilbert–Schmidt control in a growing space. The reflected product is positive as an operator. The difference \(A-C\) need not be positive. The two reflected copies must represent the intended partition functions at the same coupling. A bare gap in a fixed box does not provide the fit uniformly.

## Tried on

- **Yang–Mills (2026-12-22) · CHECKED error, ARGUED fit.** In [four rectangular Wilson boxes](../coverage/anthropic.md), the [conditional Stein estimate](one-sided-stein.md) gives \(\delta\le1/131072\) after excluding half paths with at least five extreme links. Relative error \(\epsilon\le1/55\) on each retained kernel would suffice. To refute that fit, find boundary events with absolute covariance above \(3/55\) under \(P_B\). Indeed a best rank-one fit may be taken nonnegative by taking absolute values. Its normalized square is a product law at total variation distance at most \(\epsilon\) by Cauchy–Schwarz on the two square roots. The joint event and the two marginals cost at most \(3\epsilon\) in all. Failure of this sufficient test would leave the original gap question open.
- **Interacting spin systems · ARGUED.** Test a long disordered cylinder by retaining paths with few crossings of an exceptional set. A common phase label visible at both ends can defeat a product fit even when the discarded probability is zero.
