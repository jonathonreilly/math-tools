---
name: Janson bound for injective Poisson witnesses
does: Bound the probability that no labeled list of requirements can be filled by distinct Poisson points.
use_when: A second moment is too weak for a union bound and witnesses share some of their slots.
kind: counting
field: Stochastic geometry
status: proved
checked: CHECKED by Codex by a two-identical-slot factorial moment and the degree accounting for loops
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Translative-covering-densities-of-order-n-log-n-September-23-2026/paper.pdf §6, Poisson lower tail and matching bounds, §7 for activity bins
found: 2026-12-22
---

## Statement

**PROVED** On a finite nonatomic standard Borel measure space $(\Omega,\mu)$ sample a Poisson process of intensity $\mu$. Fix finitely many types $\alpha$ (at least one), each with a finite nonempty list of measurable sets $E_{\alpha i}$ of positive mass $\lambda_{\alpha i}$. Let $Z_\alpha$ count injective assignments of points to labeled slots with membership in their sets. Set $\nu_\alpha=\prod_i\lambda_{\alpha i}$,
$h_{ij}^{\alpha\beta}=\mu(E_{\alpha i}\cap E_{\beta j})/(\lambda_{\alpha i}\lambda_{\beta j})$, and
$$
 D_{\alpha\beta}=\nu_\alpha\nu_\beta\sum_{M\ne\varnothing}
  \prod_{(i,j)\in M} h_{ij}^{\alpha\beta},
\quad
 \Pr(\forall\alpha,\ Z_\alpha=0)\le
 \exp\!\left(-\frac{(\sum_\alpha\nu_\alpha)^2}{2\sum_{\alpha,\beta}D_{\alpha\beta}}\right).
$$
Sum over partial bipartite matchings, including the full identity when available. For the self term omit superscripts, put $\delta_i=1+1/\lambda_i$, and bound
$1+D_{\alpha\alpha}/\nu_\alpha^2\le\prod_i\delta_i(1+\sum_{j\ne i}h_{ij}/\sqrt{\delta_i\delta_j})$. Cross terms divided by $\nu_\alpha\nu_\beta$ are at most $\exp(\sum h_{ij})-1$.

## Why it works

**PROVED** Refine the Boolean atoms of the slot sets into cells of mass at most $\epsilon$. Apply the indexed Bernoulli Janson bound to distinct occupied cells, then pass to the limit. A shared point matches exactly one slot on each side. For fixed slot counts repeated-cell errors vanish since the sum of squared cell masses is at most $\epsilon\mu(\Omega)$.

**CHECKED** Remove diagonal loops last. Off-diagonal degree $d_i\le2$ forfeits $\delta_i$ at each incident vertex, so one may charge $\delta_i^{-1/2}$ per incident edge and drop right-endpoint uniqueness. Two identical slots of mass $a$ give $Z=N(N-1)$, $\operatorname{Var}Z=4a^3+2a^2$, matching four single edges and two bijections.

## Limits

**ARGUED** No division by factorials. Fix sets before sampling. For widely varying activities restrict to a dyadic bin and count all problematic pairs again there. I did not check all spherical cap constants or the full net size.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), untested for a positive Poisson representation of screening events. Test whether adding marks is monotone and the required intensity is independent before using the bound. Signed character weights do not qualify.
- **ARGUED** Optimal ball covering density (2026-12-22), potential use for ruling out large families of candidate covers. The source randomizes the body, so the immediate obstacle for balls is finding an independent witness process with the same geometric implication.
