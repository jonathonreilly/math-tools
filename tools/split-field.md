---
name: Split-field pressure bound for exchange cycles
does: Bound the response to a noncommuting field using a cycle expansion with the field inserted at one time.
use_when: The zero-field Hamiltonian permutes spins and an inhomogeneous source is diagonal in the spin basis.
kind: comparison
field: Quantum statistical mechanics
status: proved
checked: Component summation, field factor and convex secant estimate by Codex (hand check)
source: https://hexagonmath.org/2612.09521v1 §6, high-temperature disorder theorem
found: 2026-12-29
---

## Statement

PROVED. On finite periodic spin-$1/2$ crystals take translation-invariant exchanges $H=-\sum_P\operatorname{sgn}(P)J_PP$, with $P$ acting by a single cycle on $\ell_P$ sites, inverse cycles included at the same positive rate. At $T>0$ assume a common $a>0$ and a uniform strict margin in
$$\sup_x\sum_{P:\,Px\ne x}(e^{J_P/T}-1)e^{a\ell_P}(1+a)^{\ell_P-1}<\log(1+a).$$
For real $|f_x|\le1$ and $D=\sum_x f_x\sigma_x^z$, let $p(t)=N^{-1}\log\operatorname{Tr}e^{-H/T+tD}$. Then $0\le p(t)-p(0)\le Ct^2$ for small real $t$, uniformly in volume and the profile. Hence $|p'(t)|\le4C|t|$ on half that interval.

## Why it works

CHECKED. Expand the split trace $\operatorname{Tr}(e^{-H/T}e^{tD})$ in exchange words. Relative to $\prod_x2\cosh(tf_x)$ a permutation contributes factors $\cosh(t\sum_{x\in C}f_x)/\prod_{x\in C}\cosh(tf_x)$ over cycles $C$, by tracing constant-spin assignments. On a connected support $A$ the extra cost is at most $e^{2r|A|}$ for $|t|\le r$ sufficiently small. Shuffles cancel the factorials and summing repetitions costs $e^{J_P/T}-1$ per distinct exchange.

PROVED. Delete all exchanges through the root. Attach each remaining component to one of the other sites of these exchanges. Rooted connected-set sums with weights $y_P$ are bounded by the iteration $1+A_n\le\exp(\sup_x\sum_{P\ni x}y_P(1+A_{n-1})^{\ell_P-1})$. Use the strict slack to accommodate the field in the exponential weight. CITED Kotecký–Preiss gives a uniform analytic split pressure, even by spin flip. CITED Golden–Thompson majorizes the true trace by the split one with equality at zero. CHECKED convexity bounds the derivative for $t>0$ by the secant to $2t$, and symmetry gives the other sign.

## Limits

No extrapolation to large inverse temperature. I did not verify the frequency tables, simulations or perturbative low-temperature phase argument.

## Tried on

- Yang–Mills (2026-12-29), CHECKED, failed as a gap criterion. With no exchanges, $H=0$ has the same response bound but all $2^N$ states have zero energy. A uniform field response does not price the normalized excited trace or certify vacuum simplicity.
