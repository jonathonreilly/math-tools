---
name: Entropy regret with arbitrary common block decrements
does: Obtain a prefix bound independent of the time horizon using only oscillation within each fixed-mass block.
use_when: Costs decrease at different speeds across groups and all decisions have identical group marginals.
kind: bound
field: Online optimization
status: proved
checked: CHECKED here by the constrained entropy penalty, scalar derivative and sign of the comparator term. Numerical solver not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Almost-Linear-Approximation-Scheme-for-Edit-Distance-September-24-2026/paper.pdf §7 Monotone costs with fixed block masses and first crossing
found: 2026-12-22
---

## Statement

PROVED · Let \(Q\) be a nonempty compact convex subset of the probability simplex on \(d\) coordinates containing a strictly positive point. A fixed partition has the same mass in each block for all vectors in \(Q\). Let \(f_0,\ldots,f_S\in[0,1]^d\) be coordinatewise nonincreasing. Write \(\Delta_t=f_{t-1}-f_t\), take \(\eta>0,\ 0<\kappa<1/2\) and suppose each block range of every \(\Delta_t\) is at most \(\kappa/\eta\). Put \(u_t=-f_{t-1}+(1-2\kappa)\Delta_t\). Choose
\[
 \rho_t=\arg\max_{\rho\in Q}\{H(\rho)+\eta\langle\sum_{j<t}u_j-f_{t-1},\rho\rangle\}
\]
with natural entropy. For every \(s\le S\) and fixed \(\rho^*\in Q\),
\[
 \sum_{t=1}^s\langle f_t+\kappa\Delta_t,\rho_t\rangle
 \le\sum_{t=1}^s\langle f_t,\rho^*\rangle+(\log d)/\eta+2\kappa .
\]
Using vectors within \(\zeta\) in \(\ell^1\) of these optimizers on the left adds at most \(s\zeta\).

## Why it works

PROVED · For the maximum potential with linear parameter \(v\), the predicted increment \(-f_{t-1}\) costs at most its value at the new optimizer. The optimizer is positive by perturbation toward the positive feasible point. The constrained first-order inequality then leaves at least \(D(\rho\|\rho_t)\) in objective loss. Subtract the within-block minima of \(\Delta_t\) before paying for the correction. Their linear contribution is constant on \(Q\). Only the remainder needs the log moment-generating function bound from this KL penalty.

CHECKED · For \(0\le x\le\kappa\), the derivative of \(\log(1+(1-\kappa)x)-(1-2\kappa)x\) has numerator \(\kappa-(1-2\kappa)(1-\kappa)x\ge0\). Hence the total increase is at most \(-\eta\langle f_t+\kappa\Delta_t,\rho_t\rangle\). Evaluate the telescoped potential at \(\rho^*\). Since \(u_t=-f_t-2\kappa\Delta_t\) and \(\sum\Delta_t\le\mathbf1\) coordinatewise, the last charge is \(2\kappa\). In the paper the prefix ends before any feasible action first undershoots the true cost, after conditioning on child tables.

## Limits

Large block offsets can change the optimizer if block masses move. Monotonicity pays for the whole comparator correction. The inequality does not supply an efficient optimizer.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use. Wilson free-energy differences do not come with coordinatewise monotone upper tables and fixed block marginals. A single update changing the marginal invalidates the cancellation. Untested.
