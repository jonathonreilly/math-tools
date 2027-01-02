---
name: Compactness by a generically smooth power of a correspondence
does: Turn a nonzero fiberwise Jacobian minor into integrability above one and then compactness of the original operator.
use_when: A single move has singular transition law but a fixed chain covers the endpoint manifold in both directions.
kind: local-to-global
field: Harmonic analysis over local fields
status: proved
checked: CHECKED here, inverse Jacobian exponent, two-sided truncation and recovery from a positive power
source: https://arxiv.org/pdf/2612.36478 §3, Lemmas 3.4, 3.6, 3.8–3.9 and Prop 3.7, pp. 10–16
found: 2026-12-27
---

## Statement

PROVED. Let $K$ be a local field of characteristic different from two, $\pi:X\to B$ a smooth morphism of smooth $K$-varieties of relative dimension $n$ with geometrically irreducible fibers, $f:X\to Y$ with $Y$ smooth of dimension $m\le n$. On every fiber meeting a fixed compact $\Omega\subset X(K)$ assume $f_b$ dominant and generically smooth. Push a nonnegative smooth relative density supported on $\Omega$ forward by $f_b$ relative to a smooth positive density on $Y(K)$. Its densities $k_b$ have uniformly bounded $L^s$ norms for some $s>1$.

On finite measure spaces a measurable kernel with uniformly bounded row and column $L^s$ norms (essential suprema) is compact on $L^2$. Thus if a bounded $H$ has $(H^*H)^d$, $d\ge1$, represented by such a kernel, $H$ is compact. Apply to each member of a norm approximation if needed.

## Why it works

PROVED. Add complementary input coordinates to $f$ to make a square map in each chart. A fiber Jacobian minor $J$ is nonzero as a germ, possibly zero at the point. The regular part has boundedly many sheets by algebraic quasi-finiteness, the zero locus is null. Hölder over sheets and compact extra coordinates costs a constant. Changing back in the $s$th power of the density leaves $\int |J|^{1-s}$. If the first nonzero fiber Taylor term has order $r>0$, choose a direction seeing it. Weierstrass preparation gives a unit times a monic degree-$r$ polynomial there. Hölder on the roots allows $r(s-1)<1$, uniformly under collisions (use the local-field module for absolute values). A finite cover gives one exponent. CITED inputs include preparation and the geometric dominance theorem used for the Hecke chains.

CHECKED. For kernel $K_0$ with row and column $s$th integrals bounded by $C_1,C_2$, the portion above height $R$ has operator norm at most $\sqrt{C_1C_2}R^{1-s}$ by Schur. The rest is Hilbert–Schmidt. Positive functional calculus recovers $|H|$ from its compact power and polar decomposition recovers $H$. An arbitrary operator with compact square need not be compact.

## Limits

Neither the exponent nor the sheet cost is dimension-free. I did not verify the parabolic moduli stack geometry. Compactness alone has no trace budget.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, open. Look for a blocked endpoint map on gauge orbits. Test vanishing order and sheet counts on commuting backgrounds before scaling up. A growing order that forces this proof below the required exponent or a product of chart costs defeats a uniform estimate. See the separate fourth-power test in coverage.
