---
name: Determining a path law by exchanging killed futures
does: Converts extremality of one occupation into conditional resolvent identities, hence uniqueness of the realizing path law.
use_when: Different history laws visit the same states but need not share a Markov property.
kind: rigidity
field: Diffusions and martingale problems
status: proved
checked: Codex checked the state thinning, opposite occupation changes and discount conversion. Markov selection, resolvent continuity and the converse were not rebuilt.
source: https://doi.org/10.5281/zenodo.25648788 §3.8, Theorem 3.5, pp. 20–22
found: 2026-12-26
---

## Statement

**PROVED** in Theorem 3.5. On \(\mathbb R^d,\ d\ge2\), take bounded Borel symmetric uniformly elliptic covariance, zero drift, initial probability \(\mu\), and Borel killing \(0<1/k\le\kappa\le k<\infty\). Consider all continuous solutions of the covariance martingale problem from \(\mu\). Their occupations are the finite measures
\[
 \omega(f)=\mathbb E\int_0^\infty D_t f(X_t)\,dt,\qquad D_t=\exp(-\int_0^t\kappa(X_s)ds).
\]
An occupation is extreme in this convex set iff only one such path law realizes it. That law has a time-homogeneous strong Markov realization. The method needs the paper's realization theorem and continuity of the killed resolvent on bounded Borel tests.

## Why it works

**CHECKED** forward mechanism. Compare any realization \(Q\) to a Markov one \(P\). Sample histories at an independent exponential time, weighted by \(D_t\). Both state marginals are equivalent to \(\omega\) since \(e^{-t}>0\). Thin to the pointwise minimum of their densities relative to \(\omega\), then couple conditionally independently at the common state. This preserves equivalence on either history space. Restrict this coupling to any measurable event and disintegrate against each original weighted history measure. The kernels have mass at most one. With that probability splice in the opposite conditional future, otherwise retain the old one. Conditioning at fixed sampled times preserves the martingale problem. The two changes of occupation integrate opposite differences of restarted future values over exactly the same subcoupling, because the past discount is already in its marginals.

Extremality forces both changes to vanish for every restriction. Thus the conditional future integral under \(Q\) is \(R_\kappa^P f(X_t)\) almost everywhere. Continuity extends the resulting discounted martingale identity to all times. For \(v=R_r^P g,\ r>0\), use \(f=g+(\kappa-r)v\) and multiply the martingale differential by \(e^{-rt}/D_t\). This gives all constant-rate conditional resolvents. Laplace uniqueness and path continuity recover the transitions and then the law.

**PROVED** converse mechanism. Mix two Markov realizations of a strict decomposition by a hidden initial coin. A Markov realization of that mixture would make the posterior a bounded harmonic state function, constant by the paper's Liouville argument, incompatible with distinguishable laws.

## Limits

A common state distribution at a single deterministic time is unnecessary. Splicing requires a restartable problem and multiplicative killing. Equality of a few moments of the occupation is insufficient.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), untested.** For a proposed phase selection, test whether two conditional Euclidean futures can be interchanged at the same gauge-invariant boundary state while preserving the specification. If their past discounts cannot be matched or the proposed splice breaks reflection positivity, this route stops. Extremality itself gives no spectral rate.
