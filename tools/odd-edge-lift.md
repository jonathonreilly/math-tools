---
name: Markov type for antisymmetric edge sums
does: Transfer a vertex-displacement inequality to nonexact vector increments with the same constant.
use_when: A reversible transition carries a signed mark that need not be a difference of potentials.
kind: bound
field: Metric geometry and Markov chains
status: proved
checked: CHECKED here by detailed balance on the lift and a path-independent interior event
source: [Family 327, §2, odd edge labels](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nontrivial-Markov-Type-Forces-Superreflexivity-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Suppose a normed space satisfies $E\|f(Z_n)-f(Z_0)\|^p\le K^p n E\|f(Z_1)-f(Z_0)\|^p$ for all finite stationary reversible chains and all vertex maps, $p>0$. Take a finite marked chain with outgoing probabilities $q(e)$ summing to one, reversed edges $e^*$ an involution interchanging endpoints, $\pi(e^-)q(e)=\pi(e^+)q(e^*)$, and start in $\pi$. If $g(e^*)=-g(e)$ then
\[
 E\left\|\sum_{i=1}^n g(E_i)\right\|^p\le K^p n E\|g(E_1)\|^p .
\]
It suffices that the span of the labels embeds linearly with arbitrarily small distortion into such a space.

## Why it works

CHECKED. Give each of the $r$ two-element reversal orbits one signed unit coordinate. Lift to the product with the uniform integer box $[-R,R]^r$, $R>n$. Reject a boundary exit by keeping **both** coordinates unchanged. Reversing accepted moves preserves mass and rejections only add loops. The potential $\sum_j a_jg(e_j)$ changes by the label on acceptance, zero otherwise. The independent event of starting at least $n$ steps inside has probability $((2R-2n+1)/(2R+1))^r$. All first $n$ proposals then agree with the original chain. Apply the vertex inequality, send $R$ to infinity at fixed chain and $n$, and finally remove any embedding distortion.

## Limits

Parallel marks and nontrivial marked self-loops are allowed. Reversibility only after forgetting marks is insufficient. An always positive increment over a one-state chain has ballistic growth. A noncommuting product is outside this additive result.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, open for error control. Lift a signed current accumulated by a reversible finite block update. A Hilbert target gives a linear second-moment cost in time. Test reversal after transporting the current to a common colour frame, then check whether total single-step cost stays bounded in physical units. Reversal can fail after conditioning on an endpoint. The estimate alone is group-blind.
