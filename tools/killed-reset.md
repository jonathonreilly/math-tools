---
name: Relative stability of killed occupation times
does: Control a killed resolvent under relative jump perturbations without a mixing or minimum-rate bound.
use_when: Transitions may be rare, the state space grows and the acceleration is large.
kind: comparison
field: Adaptive hypothesis testing
status: proved
checked: CHECKED by Codex for renewal, tree comparison and a stronger occupation bound
source: https://hexagonmath.org/2612.07460v1 §2, relative stability lemma and Laplace identification, §3 for the converse construction
found: 2026-12-28
---

## Statement

PROVED. Let $P,Q$ be stochastic matrices on $K\ge1$ states with identical off-diagonal support and $1-\rho\le Q_{ij}/P_{ij}\le1+\rho$ there, $0\le\rho<1$. Use a common initial probability row $\mu$, speed $n>0$ and finite diagonal killing rates $H\ge dI$, $d>0$. For $\tau_R(f)=\mu(H-n(R-I))^{-1}f$, the paper bounds $|\tau_Q(1)-\tau_P(1)|$ by $(1+d^{-1})K\log((1+\rho)/(1-\rho))$.

CHECKED strengthening. Let $m$ be the number of live states reachable from the support of $\mu$. For any common $f\ge0$ positive on at least one reachable state,
\[
 |\log(\tau_Q(f)/\tau_P(f))|\le (m-1)\log\frac{1+\rho}{1-\rho}.
\]
For $0\le f\le1$ the additive difference is at most the right side divided by $d$. An identically inaccessible reward gives zero for both.

## Why it works

Add a cemetery state with rate-one reset to $\mu$. Remove unreachable states. The resulting continuous-time chain is irreducible. An excursion has expected accumulated reward $\tau_R(f)$ by integration of the killed semigroup. Time in the cemetery has mean one, so the reward equals the stationary live reward divided by the stationary cemetery mass.

CITED directed tree formula, also derived by cycling a marked outgoing edge in the paper. For stationary masses use sums of products of rates of spanning trees oriented to each root. CHECKED. The normalizer cancels in the ratio. A live root leaves at most $m-1$ live outgoing edges. A cemetery root requires at least one killing edge among the $m$ live outgoing edges. Thus each monomial changes by a factor in $[(1-\rho)^{m-1},(1+\rho)^{m-1}]$. Both sums have nonnegative coefficients. Divide the bounds. For the additive estimate apply the mean value theorem to the exponential with both arguments at most $\log(1/d)$.

PROVED application. Exponentially tilting a uniformly bounded centered score by $t/\sqrt n$ perturbs even very rare conditional jumps by relative $O_t(n^{-1/2})$. With killing equal to a large Laplace parameter minus $t^2/2$ times the state variance, $K=o(\sqrt n)$ makes this resolvent error vanish. Laplace identification and removal of the Poisson clock then give centered normal mixtures despite dependence between the score and next state.

## Limits

Support changes or signed cancellation invalidate the relative comparison. No small error follows if $m\rho$ stays large. The channel theorem uses full support, homogeneous finite memory, only actions of maximal relative entropy and a detector seeing the whole record. I did not check the full testing asymptotics or the matching rounded counter proof.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open. Compare nonnegative rewards of two finite coarse transition models for a slab. First check a common Markov representation and bound the sum of worst relative errors along a tree as the cutoff is removed. If discarded channels create edges or the product bound grows, stop. Uniform positive killing already controls the resolvent and cannot itself establish a gap at zero killing.
- Adaptive testing (2026-12-28) — ARGUED, open. For the paper's critical memory prefactor problem, restrict the allowed edge changes or count perturbed edges per tree. Without such a saving this estimate remains of order one.
