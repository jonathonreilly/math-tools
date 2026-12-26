---
name: Information exponents on a common limiting law
does: Track conditional label counts along a single sampled path while sharing the cost of auxiliary directions across disjoint blocks.
use_when: Near saturation is path-dependent and averaging entropy before comparing projections loses the event of interest.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex via likelihood-ratio tails, chain rules and fixed-conditioning telescoping
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Endpoint-convergence-for-the-planar-Schrodinger-equation-September-24-2026/paper.pdf §3 limiting information and block comparison lemmas, used in https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Endpoint-pointwise-convergence-for-the-Schrodinger-equation-in-higher-dimensions-September-24-2026/paper.pdf §§3 and 5
found: 2026-12-22
---

## Statement

**PROVED** Let $L\to\infty$. In each experiment take a fixed countable list of discrete labels and conditional information variables $I_L(Y\mid V)=-\log_L p(Y\mid V)$ at the realized label, each measured label having at most $L^{C+o(1)}$ values for its own fixed $C$. Include required tuples, refinements and event indicators. Along a common subsequence their information variables and indicators converge jointly in law. The limits lie in $[0,C]$, obey exact chain rules and $I(Y\mid V,W)\le I(Y\mid V)$ almost surely. On an included event where given $V$ at most $L^{\gamma+o(1)}$ values are possible, $I(Y\mid V)\le\gamma$ in the limit on indicator one, with uniform count errors.

For nested labels $X_t$ (later determines earlier), one common extra label $D$ of size $\le L^{b+o(1)}$ and fixed conditioning $T$, the sum over any fixed finite family of disjoint time blocks $(s,t]$ of the expected limiting losses
$I(X_t\mid X_s,T)-I(X_t\mid X_s,T,D)$ is at most $b$.

## Why it works

**CHECKED** Conditional on $V,W$, the mean of $p(Y\mid V)/p(Y\mid V,W)$ is at most one, so the wrong sign by $\eta$ has probability at most $L^{-\eta}$. Counting labels gives the same tail above $C+\eta$ up to $L^{o(1)}$, hence uniform integrability and tightness. Use strict inequalities with slack in the weak limit. Finite-scale expected losses telescope as decreases of $H(D\mid X_s,T)/\log L$ with gaps omitted.

## Limits

**ARGUED** No finite pointwise conditioning monotonicity or control of events whose probability vanishes follows. Rechoosing $D$ or $T$ in every block can spend the entropy anew. I did not verify the projection theorem inputs or all transverse exponents.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), untested for common coarse direction labels. Test the normalizing scale on a constant factor $e^{0.01}$ first. Its base-$L$ information vanishes, so only the finite entropy telescope can address that precision.
