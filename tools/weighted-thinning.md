---
name: Thinning dependent blocks to exact row marginals
does: Repairs a small marginal mismatch while preserving part of a correlated sample and bounding the entropy cost.
use_when: Arbitrary dependencies preclude a concentration bound on the number of acceptable rows.
kind: construction
field: Probability and harmonic analysis
status: proved
checked: Codex checked the cancellation of the random denominator and residual divergence. The displayed rejection bound is slightly sharpened.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-everywhere-Fourier-convergence-in-L-log-L-September-23-2026/paper.pdf §3.2 and §3.6, low-end noisy cost
found: 2026-12-26
---

## Statement

**PROVED** construction with a **CHECKED** finite cost. For $r,m\ge1$, take $2r$ blocks of $m$ letters in finite $S\subset\mathbb Z$, each block of law $\mu$ supported on the support of $Q=\nu^{\otimes m}$ for a probability $\nu$ on $S$. Across blocks allow arbitrary dependence. Write $\epsilon=\|\mu-Q\|_{\rm TV}$ (half the $\ell^1$ distance). Permit a jointly distributed finite error $\Gamma$ with allowed values including $0$, cost $c\ge0,c(0)=0$. For a flattened tuple $X$ of length $l$ define
\[
 C(X,\Gamma)=D(X\Vert\nu^{\otimes l})+I(X;\sum X_i+\Gamma)+\mathbb E c(\Gamma).
\]
There is a law of $r$ rows each of marginal $Q$, obtained with probability $1-\delta$ from distinct selected blocks retaining the same error, otherwise from a filling law with zero error, for some $0\le\delta\le\min(1,2\epsilon)$. Its cost is at most the initial cost plus
\[
 \log(1+(2r)^r)+\delta r\log(1/\delta)+\delta\log |(mr)S|,
\]
where $(mr)S$ denotes a sumset and the zero limit is understood.

## Why it works

Tag a block of value $x$ with probability $\min(\mu,Q)(x)/\mu(x)$ on its support. Given $B$ tags, accept with probability $B/(2r)$ if $B\ge r$, zero otherwise. Select $r$ tagged blocks in uniform random order. For each output slot the factor $1/B$ cancels. Its unnormalized law $\eta$ is thus bounded by $Q$. Fill with independent rows of law $(Q-\eta)/\delta$ if needed. **CHECKED** $\delta=\epsilon+\mathbb E[(B/2r)1_{B<r}]\le2\epsilon$ since $B<2r-B$ there. The source uses $3\epsilon$.

Write the first two costs as product cross entropy minus conditional entropy given output. Recording the ordered selection or rejection costs at most its entropy. Dropping omitted letters cannot increase cost since the shortened output is known from old output and omissions, and omitted entropy is bounded by omitted cross entropy. Forget indices by convexity. The fill has divergence at most $r\log(1/\delta)$ and output entropy at most $\log |(mr)S|$.

## Limits

Only individual row laws are exact. No bound on total variation of the entire array follows. The selection cost may dominate when $r$ is large. The upstream near-product estimate is not part of this check.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** Test a coarse seam coupling where only a few exact block marginals are required. The failure term must be charged with its actual trace weight. A rare branch carrying order-one tilted mass kills a direct argument. Thinning does not preserve Wilson adjacency.

