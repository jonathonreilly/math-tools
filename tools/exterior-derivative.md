---
name: Two-pass contraction with an exterior derivative norm
does: Gain an inverse logarithm for the square of a cubic oscillatory Cauchy operator despite a singular amplitude at zero.
use_when: The first pass is bounded on the base space and smooths only outside a shrinking disk.
kind: decay-and-gaps
field: Inverse scattering
status: proved
checked: CHECKED by the reader, the inner scale, outer norm bookkeeping and passage to the square.
source: https://arxiv.org/pdf/2612.40306 §§6.1–6.2, Lemmas 6.3–6.6, pp. 39–42, with (1.3), (4.8)
found: 2026-12-26
---

## Statement

**PROVED** (operator portion). On $\mathbb C$ with area measure put $Pf(k)=\pi^{-1}\int f(z)/(k-z)\,dm(z)$. Suppose $a$ is $C^1$ off zero and
\[
|a(k)|+|k||\nabla a(k)|\le A|k|^{-1}(1+|k|^2)^{-\sigma/2}/\log(e+1/|k|),\quad \sigma\ge3.
\]
For $\tau\ge e^6$, $x\in\mathbb C$, $\Phi=2\Re(\tau k^3-kx)$, set $Tf=P(e^{i\Phi}a\bar f)$, $\delta=\tau^{-1/3}$, $\ell=\log(1/\delta)$ and
$N(h)=\|h\|_4+\delta\|\partial_k h\|_{L^4(|k|>\delta/2)}$ using the weak Wirtinger derivative. Uniformly in $x$,
\[
N(Tf)\lesssim A\|f\|_4,\quad \|Th\|_4\lesssim A N(h)/\ell,\quad
\|T^2\|_{4\to4}\lesssim A^2/\ell
\]
with constants depending on $\sigma$ and fixed smooth cutoffs.

## Why it works

**CITED** $P:L^{4/3}\to L^4$, $\partial P:L^4\to L^4$ and the Stein–Weiss bound $\|P(bf)\|_4\lesssim\sup|kb|\|f\|_4$. **CHECKED** The first norm uses $a\in L^2$. For input supported inside $\delta/4$ the differentiated kernel outside $\delta/2$ costs $O(\delta^{-3/2})$ in $L^4$ per unit input mass. The inner amplitude has $L^{4/3}$ norm $O(A\delta^{1/2}/\ell)$, the outer supremum is $O(A/(\delta\ell))$. Thus a factor $\delta$ pays for the derivative. In the second pass Stein–Weiss gives $1/\ell$ directly inside $2\delta$.

**PROVED** Outside $\delta$, cut out neighborhoods of the two stationary points with radii $\varrho$ satisfying $\tau\varrho^2(\varrho+|k_+|)\asymp1$, $3\tau k_+^2=x$. Let $b$ be the smoothly exterior-cut amplitude and $G$ the remaining cutoff divided by $i\bar\partial\Phi$. Lemma 6.3 bounds the stationary part of $b$ and $\bar\partial(Gb)$ in $L^2$ by $O(A/\ell)$, and $Gb$ in $L^\infty,L^2$ by $O(A/\ell),O(A\delta/\ell)$. Apply the product rule to $e^{i\Phi}Gb\bar h$ and invert $\bar\partial$. The last $L^2$ gain pays for $\bar\partial\bar h$ precisely where it exists. Substitute $h=Tf$.

## Limits

The estimate is uniform in the location of the stationary points. The source analyzes a scattering amplitude satisfying this envelope. I did not verify the direct scattering theory or every stationary-region estimate. For $A$ growing with $\tau$ the contraction can disappear.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — Try two different norms for successive signed blocking steps. First test the putative improvement on a scale-invariant abelian Gaussian direction. A common unit mode fixed in both norms kills contraction. There is no corresponding cubic phase in the positive Wilson weight, so the norm design alone is exploratory.
