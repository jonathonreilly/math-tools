---
name: Full interpolation from finite blocks with repeated contacts
does: Bounds the true infinite solution even when tail input has a large effect on the fitted rows.
use_when: A finite inverse exists and propagation into the tail is much smaller than propagation back.
kind: computation-to-proof
field: Operator estimates
status: proved
checked: CHECKED by Codex · the signs after splitting, error budgets and the packing substitution by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-atomic-certificate-for-triangular-lattice-universal-optimality-September-26-2026/paper.pdf §5, solving every interpolation equation | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-optimality-of-the-triangular-lattice-September-23-2026/paper.pdf §4, exact interpolation | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-sharp-Fourier-certificate-for-planar-circle-packing-September-23-2026/paper.pdf §3, inversion on the whole coefficient space
found: 2026-12-22
---

## Statement

**PROVED.** Use two finite vectors $u_i$ and two summable tails $w_i$, indexed by $i=1,2$, with $j=3-i$. Suppose the equations, or error equations for an approximate solution, are
$$u_i=Ru_j+B w_j+r_i,\qquad w_i=C u_j+D w_j-Au_i+s_i.$$
All operators are bounded between the indicated spaces. $A$ records own-side copies of fitted data. For each $\epsilon=\pm1$ require $L_\epsilon=(I-\epsilon R)^{-1}$ to exist and
$$\theta_\epsilon=\|D\|+\|\epsilon C-A\|\,\|L_\epsilon B\|<1.$$
Then the full solution exists and is unique. For $z_\epsilon=z_1+\epsilon z_2$,
$$\|w_\epsilon\|\le\frac{\|s_\epsilon\|+\|(\epsilon C-A)L_\epsilon r_\epsilon\|}{1-\theta_\epsilon},\qquad
\|u_\epsilon\|\le\|L_\epsilon r_\epsilon\|+\|L_\epsilon B\|\|w_\epsilon\|.$$
Recover the two lists by half-sums and half-differences. For an approximate solution use right side minus left side as residual.

## Why it works

**CHECKED.** Substituting $u_\epsilon=L_\epsilon(r_\epsilon+\epsilon B w_\epsilon)$ leaves feedback $\epsilon D+(\epsilon C-A)L_\epsilon\epsilon B$. The minus on $A$ survives **both** choices of sign. Sum the geometric inverse on the full tail. Bounding the composite $L_\epsilon B$ directly can make the difference between contraction and failure.

In the packing case $A=0$. Taking the paper's input bounds $\|L_\epsilon\|\le90$, $\|B\|\le28$, $\|C\|,\|D\|\le5\cdot10^{-10}=\delta$ gives $\theta\le2521\delta$. For the sum norm the residual costs are at most $90+2521\cdot90\delta/(1-2521\delta)<91$ on the finite part and $2521/(1-2521\delta)<2540$ on the tail. The atomic version takes two blocks of size 20 after the split, with a nonzero $A$.

## Limits

**ARGUED.** The theorem concerns the chosen coefficient family. It gives no uniqueness among all interpolants. Large finite sections with tiny residuals alone do not bound $\theta$. The reported finite input inequalities have not been recomputed here.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, open and worth testing. For a proposed inverse on high and low representation sectors, bound the actual return product in a common weighted norm before estimating each factor. Include multiplicities, boundary constraints and any same-sector copies. Kill this certificate if the best demonstrated bound on the return plus the direct high-sector term reaches one along the cutoff sequence. Success would control a correction, with a separate low-sector contraction and a link to physical transfer still needed.
- ARGUED (2026-12-22) · Untested. Computer-assisted existence of solutions of nonlinear PDE. Apply to the linearized correction after a candidate and a rigorous quadratic remainder have been found.
