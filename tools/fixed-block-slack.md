---
name: Uniform blocks from strict asymptotic contraction
does: Converts qualitative fixed-time limits into iterable contraction with an arbitrary polynomial error floor.
use_when: The limiting contraction has slack but no convergence rate and the endpoint norm can be tiny.
kind: local-to-global
field: Markov semigroups
status: proved
checked: Codex checked the normalization threshold, quantifiers and geometric remainder by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cutoff-throughout-the-high-temperature-Sherrington-Kirkpatrick-phase-September-24-2026/paper.pdf §9, uniform contraction on a fixed block and logarithmic propagation
found: 2026-12-22
---

## Statement

**PROVED** for gradients after a fixed burn-in. **CHECKED** deterministic core. For each dimension $n$ consider restartable length-$D$ tests with input and output norms $A,B\ge0$ ordered so that the desired inequality bounds $A$ by $B$. Suppose scaling a test scales both norms, $A^2\le R B^2$ for a fixed $R\ge1$, and the tests of interest have a size bound $O(n^M)$ in a homogeneous auxiliary norm. Assume that along *every* sequence of admissible restarted tests normalized to $B=1$ with any fixed polynomial size bound, including along subsequences, $\limsup A\le q_0<q<1$. Then for each fixed $H>0$ and all sufficiently large $n$, uniformly on the original class,
\[
 A^2\le q^2 B^2+n^{-H}.
\]
For $k$ composable blocks staying in that class, $A_{\rm first}^2\le q^{2k}B_{\rm last}^2+n^{-H}/(1-q^2)$.

## Why it works

**CHECKED.** Below $B^2=n^{-H}/R$ use rough propagation. Above it normalize by $B$, enlarging the size envelope by at most $\sqrt R\,n^{H/2}$. An infinite violating subsequence would have normalized $A>q$, contradicting strict slack. This extracts no rate for convergence to $q_0$. In SK the two endpoint sectors give a limiting bound $C_\rho e^{-\rho(D-1)}$. Choose $\lambda-\xi<\rho<\lambda$ and then $D$ so the bound is below $e^{-(\lambda-\xi)D}$.

**PROVED** burn-in device. If every fixed burn-in failed with positive limsup failure probability, choose successively longer fixed burn-ins with specific log density tending to zero. For the $j$th one choose a violating size so large that the first $j$ typicality tests fail with smaller probability than that burn-in's failure. A deterministic diagonal sequence then violates the normalized conclusion.

## Limits

Pointwise convergence for each fixed observable does not control an adversarial sequence. The theorem requires sequential uniformity after normalization. I did not verify all estimates proving that premise in the paper. The additive floor cannot be summed over exponentially many states without extra structure.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · open for a restricted field class.** Test a physical time block on normalized invariant states whose lattice representatives grow polynomially. A moving ultraviolet state with bounded cost and contraction tending to one defeats the premise. No trace estimate follows until multiplicities or approximation errors are controlled.
