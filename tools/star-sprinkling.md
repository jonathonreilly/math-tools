---
name: Sprinkling whole stars with hidden coins
does: Turn one independent layer of vertex marks into a simultaneous increase in all the other layer densities.
use_when: An edge needs a common endpoint colour and revealing earlier local successes would forbid some future ones.
kind: comparison
field: Percolation
status: proved
checked: Codex checked the likelihood ratio, the overlap count and the conditional sampling of extra colours by hand.
source: https://doi.org/10.5281/zenodo.25592108 §§3–4, Lemmas 3.1 and 4.1, pp. 3–4
found: 2026-12-28
---

## Statement

**PROVED.** On a countable simple graph of maximum degree $\Delta<\infty$, mark vertices independently with probability $0<b\le1$. The vertices whose entire closed neighbourhood is marked contain, in a coupling, iid sites of density
$$
 \epsilon=\eta(1-\eta)^{\Delta^2}b^{\Delta+1},\qquad 0<\eta<1.
$$
For any finite or countable family of independent vertex colours of densities $0\le a_i\le a_i'<1$ (independent over sites too), join neighbours sharing a colour. The edge set with densities $(a_i)$ plus an independent colour of density $b$ dominates the edge set with densities $(a'_i)$ if
$$
 1-\prod_i(1-r_i)\le\epsilon,\qquad r_i=(a'_i-a_i)/(1-a_i).
$$

## Why it works

**CHECKED.** Reveal only the successes that also pass private $\eta$ coins. In the likelihood of a previous binary history, forcing the new star to all ones preserves every success. Each old failure factor $1-\eta\,1_{\rm star}$ drops by at most a factor $1-\eta$. At most $\Delta+\Delta(\Delta-1)$ old stars intersect it. Integrate first over the new star, whose all-one configuration has mass at least $b^{\Delta+1}$. Pay the fresh coin. The uniform conditional bound lets successive uniform thresholds plant iid sites.

Thin these sites to the left side of the second inequality. At each retained site sample the independent $r_i$ colours conditioned on getting at least one, elsewhere add none. The unconditional product law is restored (skip if all $r_i=0$). Every newly created edge touches a planted star and is covered by colour $b$.

## Limits

**CHECKED.** For $\Delta>0$ the best coin is $1/(1+\Delta^2)$ by logarithmic differentiation. The loss in $b$ is severe. Without thinning, on the integer line a successful star at $-1$ and a failed star at $0$ force site $1$ off, hence forbid success there. No monotonicity of general interactions follows.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED, untested.** A block expansion with independent repair marks could use this to absorb rare defects. Kill it if the repair probability tends to zero at fixed physical block size, or if a repaired star still leaves a winding obstruction. No such Wilson representation is given.
- Strict threshold improvement in dependent percolation (2026-12-28) · **PROVED** in §4 for the extra prime layer. For the triangle lattice the original site density at exponent one is already critical, so any positive increase suffices by the **CITED** critical value.
