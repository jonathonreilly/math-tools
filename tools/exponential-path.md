---
name: Monotone path selection at several exponential ends
does: Replace a sequence of sign conditions at independently diverging lengths by one analytic path of finite weighted variation.
use_when: A small observable has a differential estimate but a bad sequence may jump between asymptotic regimes.
kind: local-to-global
field: Real analytic geometry and geometric analysis
status: proved
checked: Codex checked the variation deduction and a failure without end control. The multivariable analytic selection theorem and elliptic construction were not fully verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Path-selection-and-an-elliptic-inequality-on-degenerating-Ricci-flat-trees-September-24-2026/paper.pdf §3, path selection and variation corollary, §7 on scalar expansions and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-scalar-curvature-and-smooth-extension-of-four-dimensional-Ricci-flow-September-24-2026/paper.pdf §2 and §6, use of the static estimate
found: 2026-12-22
---

## Statement

**PROVED** in the static companion. Use finitely many lengths $L_i$ and ordinary parameters $z$ near a finite real point. An admissible finite family consists of holomorphic functions real under conjugation with the following properties, required also of recursively extracted coefficients.

1. They are bounded on products of $Q(A,c)=\{L:\Re L>A,\ |\Im L|<c(\Re L)^2\}$ locally uniformly in the ordinary variables.
2. In each length they have expansions $\sum_{d\in D_i}e^{-dL_i}\sum_{k=0}^{k_d}L_i^k P_{dk}(L_{\hat i},z)$ with locally finite $D_i\subset[0,\infty)$, finite degrees and degree zero at exponent zero. Truncating at any $B$ inclusive leaves $O_B(e^{-(B+\epsilon_B)\Re L_i})$ for some $\epsilon_B>0$ on possibly smaller quadratic regions, uniformly on smaller parameter polydiscs.
3. After expanding any subset, all orders of coefficients share a holomorphy domain $\Re L_j>A',|\Im L_j|<c'$ for each remaining length and one fixed open ordinary neighborhood. The estimate thresholds may depend on order.
4. For any subset with $\Re L_i=c_i U+o(U)$, $c_i>0$, iterated expansions group by locally finite weights $\sum c_i d_i$, with strictly better exponential error after each finite cutoff on the complex regions locally uniformly in ordinary variables. With no lengths use holomorphic germs.

A finite Boolean combination of signs, including equalities, realized along $L_i\to+\infty,z\to z_0$ is realized on a real analytic path for all sufficiently large real arguments with the same limits. The actual coordinates and any specified additional finite admissible list can be made eventually monotone or constant. Finite limits of admissible functions can be imposed using auxiliary ordinary variables.

**PROVED, deduction CHECKED.** For admissible $F,J$ with $J\ge0$ on real domains and
\[
 |dF|\le C\sqrt J\left(\sum_a|dz_a|+\sum_i e^{-cL_i}|dL_i|\right),\qquad c>0,
\]
there is no such sequence with $z_0$ interior, $F\to0$, $F\ne0$ and $F^2\ge c_0 J$ for fixed $c_0>0$.

## Why it works

**PROVED.** Group lengths by the fastest $X$. Write comparable ones as $c_iX+D_i$, recurse on unbounded slower differences and move bounded shifts into ordinary parameters. The delicate step adjoins $1/X$ when slower expressions cannot approximate $X$ to bounded error. Sector uniqueness prevents flat remainders from defeating sign detection. Prepare in a generic ordinary direction, eliminate real polynomial signs and lift back by ordered roots, midpoints or infinitesimal offsets. The selected germs lie in a differential field of real germs with eventual signs, giving monotonicity after undoing the coordinate changes.

**CHECKED.** On the selected bad path divide by $|F|$. The total variation of $\log|F|$ is bounded by $C/\sqrt{c_0}$ times the sum of ordinary coordinate changes and $c^{-1}\sum e^{-cL_i(u_0)}$. This contradicts $F\to0$. The same integration works with integrable weights when the same selection conclusion is available.

## Limits

**CHECKED.** Without a length weight, $F=e^{-L},J=F^2$ obey the unweighted estimate and violate the conclusion. A formal series, a finite expansion or analyticity at each finite cutoff does not establish admissibility. Even $1/L$ is outside the stated expansion class in $L$. No power rate is supplied.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), conditional lead.** Try the lemma on the *remainder* after matching an extensive counterterm, with $L=\log D$. First require a finite analytic family containing the actual integer boxes, an independently vanishing remainder, a weighted differential bound and all-order expansions. An uncancelled $1/\log D$ fails the expansion test immediately. No such family has been proved. The lemma cannot force the original defect to vanish from a bounded anchor.
- **ARGUED · Einstein deformation and gluing problems (2026-12-22).** Use for obstructed multi-neck degenerations when a uniform power-type gradient inequality is unavailable. The paper applies this to the renormalized Einstein–Hilbert functional.
