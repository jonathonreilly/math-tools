---
name: Separated children under simultaneous linear and quadratic caps
does: Construct separated probability transitions even when a few large ranges could exhaust a quadratic budget.
use_when: Every level in many bins is detected with bounded squared cost and candidates can be colored into separated sets.
kind: multiscale
field: Combinatorial modulus
status: proved
checked: CHECKED by Codex by deriving a finite sufficient inequality with explicit constants and no measurable path choices. The geometric detection construction was not reverified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Modulus-Proof-of-Cannons-Conjecture-September-23-2026/paper.pdf §5, separated capacity (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Modulus-Proof-of-Cannons-Conjecture-September-23-2026/build/sections/04_flow.tex#L187-L337)
found: 2026-12-28
---

## Statement

PROVED mechanism, CHECKED finite formulation. A finite conflict graph of candidates is $C$-colorable. Each $y$ has a measurable range $I_y\subset J$ of relative length $t_y=|I_y|/|J|$ in an interval of finite positive length, and meets at most $d$ of $B$ bins ($d\ge1$). Fix $\alpha,\beta>0$. Call $y$ large for $t_y\ge\alpha/\beta$. For each bin and level $t$ outside the ranges of incident large candidates, suppose the incident small candidates with $t\in I_y$ have weights $\sigma_y\ge0$ summing to at least one. The same weights work everywhere and $\sum\sigma_y^2\le E$, $E>0$.

If $B>dC/\alpha$ and
$$\beta(B-dC/\alpha)^2\ge C d^2 E,$$
some independent class supports a probability distribution with
$p_y\le\min(\alpha t_y,\beta t_y^2)$.

## Why it works

CHECKED. If every class has capacity less than one, total capacity is below $C$, so large ranges have total relative length below $C/\alpha$. Use counting measure on bins times normalized length. At least $B-dC/\alpha$ mass is unmarked. Integrate the detection inequality there to get
$$B-dC/\alpha\le d\sum_{\rm small}\sigma_y t_y\le d\sqrt{E\sum_{\rm small}t_y^2}.$$
The small capacities alone now sum to at least $C$, impossible. Normalize the winning class by its total capacity. The parent length has canceled.

PROVED application. At subdivision depth $D$ take $\alpha=a^{-\gamma D}$, $\beta=a^{\tau D}$, and about $a^{D'}$ intermediate radial bins with $D'=\lceil\eta D\rceil$, $\gamma<\eta<1$. Packing keeps $C,d$ bounded. Pullback of crossing weights gives $E\lesssim a^{QD'}M(D-D')$. Subexponential modulus growth and $\tau>(Q-2)\eta$ suffice for large $D$.

## Limits

A different weight vector for each level would invalidate the integration. Coloring must track the separation required after enlargement. Large ranges need to mark only boundedly many bins.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · untested. For a multiscale response use bins of log size and ranges of a bounded defect test. Reject if the only available common detector pays separately for each microscopic plaquette, or if one large response reaches unboundedly many bins. This is a routing lemma and supplies no group-specific estimate.
