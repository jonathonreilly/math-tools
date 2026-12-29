---
name: Guided noising with exact reverse conditionals
does: Correct a data-guided proposal for an implicit prior by retaining the noisy intermediate point.
use_when: A prior conditional can be sampled but neither the prior density nor the marginal proposal density can be evaluated.
kind: construction
field: Bayesian inverse problems
status: proved
checked: CHECKED by the reader, the pathwise balance identity, rejection mass and an incorrect reverse conditional.
source: https://arxiv.org/pdf/2612.40150 §3.2, Algorithm 2, p. 5 and App. B.3, pp. 22–24
found: 2026-12-26
---

## Statement

**PROVED** Use a prior probability $\mu$ on a standard Borel space, likelihood $L>0$ with $0<\int L\,d\mu<\infty$, and positive finite normalized noise densities $p(z|x),q(z|x)$ against one reference measure. Assume $0<m(z)=\int p(z|x)\mu(dx)<\infty$ a.e. Draw $z\sim q(\cdot|x)$, then $x'\sim p(z|x')\mu(dx')/m(z)$. Accept with probability
\[
1\wedge\frac{L(x')q(z|x')p(z|x)}{L(x)q(z|x)p(z|x')}.
\]
Otherwise stay at $x$. This is reversible for $L\mu/\mu(L)$. A fixed observation may enter $q$. When $q=p$ only the likelihood ratio remains.

## Why it works

**CHECKED** The accepted flux relative to $\mu(dx)\mu(dx')\,dz$ is the smaller of $L(x)q(z|x)p(z|x')$ and its transpose divided by $\mu(L)m(z)$. Integrate after taking the minimum. Put the missing **integrated** mass $1-\int P_{\rm accept}(x,dx')$ on the diagonal. Read (103) with this integral. Its literal pointwise complement need not normalize.

## Limits

Exactness needs the right reverse conditional. **CHECKED** With uniform prior on three points, identity noising and deterministic cyclic reverse, both marginals are uniform but the proposal is directed. With likelihoods $(1,2,3)$ the accepted flows out of the three points at target weights are proportional to $(1,2,1)$, breaking stationarity. This limiting example uses zero transitions. Mixing each kernel slightly with uniform noise retains failure by continuity for the likelihood-only rule. I did not check the learned perturbation constants.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — For a factorized reference on links and a residual plaquette likelihood, one can guide the forward step without a prior-density ratio. First test accepted mass as the number of updated plaquettes grows. Even uniform sampler mixing would require a separate physical-transfer comparison. Untested.
