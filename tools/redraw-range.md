---
name: Range obstruction by transferring local variations
does: Proves a lower bound on the residual of any bounded-range local trial from a much smaller torus.
use_when: A trial subtracts conditional means from a cut score and seeks bounded total error as the slice grows.
kind: counterexample
field: Lattice gauge theory
status: proved
checked: Codex derived the transfer and surface comparisons by hand and independently counted crossed faces at two radii in work/geometry.py.
source: https://doi.org/10.5281/zenodo.25687462 §5 for the crossing setup, coverage/su2-lattice-2026-12-notes.md (B)–(D) for the new statement
found: 2027-01-01
---

## Statement

CHECKED. Let $s=4q+2$ with integer $q\ge1$, $N=(2s)^3$, $\beta>0$. Use 4D SU(2) periodic Wilson with temporal period $s$ and spatial periods $2s$, changing both steps $0,s/2$ to coupling $t\beta$. Let $S_0$ sum the $3N$ deficits $1-\operatorname{tr}U_p/2$ across step zero. Take
$G=\sum_e(I-P_e)h_e$ with single-link conditional projections $P_e$ at $t$. In maximum periodic distance use only positive links $e$ rooted at times within $r$ of zero and let $h_e$ depend only on links rooted within $r$ of the root of $e$. Allow arbitrary size and parameter dependence, square integrable in the field and uniform $t\in[0,1]$. For integer $r\ge1$, $a=12r+6\le s$, $D=4(4r+1)^4$, $m=I_2(\beta)/I_1(\beta)$,
\[
 \beta(3N-E_1 S_0)-\beta^2\int_0^1 E_t(2S_0G-G^2)\,dt
 \ \ge\ \frac{N\,m^{4a}}{32a^7D}
 \exp[-\beta(96(4r+1)^3+96(a^3+1)+12+32a)] .
\]

## Why it works

Convexity permits averaging over spatial translations. The resulting templates can be reused on the $a^4$ cube at the two equal cuts. Write $U=S_0-G$, $E$ for the sum of its single-link conditional variances integrated over the field and $E_*$ the corresponding quantity in the small box. At each $t$,
\[
 D\operatorname{Var}U\ge E\ge(N/a^3)e^{-96\beta(4r+1)^3}E_*,
 \qquad E_*\ge (4a^4)^{-1}e^{-\beta(96(a^3+1)+12)}\operatorname{Var}_*U_*.
\]
Color links with separation greater than $2r$ within colors. Each local summand sees at most one such link and these links are conditionally independent, proving the first bound. Each nonnegative one-link variance depends on a root cube of radius $2r$. Its internal weights are identical on the two tori. At most $24(4r+1)^3$ faces cross its boundary, costing $4\beta$ each in log density for comparison via the common open cube law.

For the last bound, replace one small-box sample by an independent copy in lexicographic root order, one link at a time. Each prefix cuts at most $24(a^3+1)$ faces, since every coordinate line crosses a complete prefix at most twice, with at most 24 more faces touching a partial root. Swapping prefixes in the pair costs $4\beta$ per crossing face. Cauchy costs $4a^4$ along the path. A single replacement from an independent sample has Haar law. Conversion to a conditional redraw costs $e^{12\beta}$. The two-copy factors of two cancel.

The left side dominates $\beta^2\int\operatorname{Var}U\,dt$ by [cut-redraws](cut-redraws.md). The small-box variance dominates its opposite-cut covariance by conditional projection. Its integral times $\beta^2$ is at least the squared endpoint angle in [diagonal-seam](diagonal-seam-su2-lattice-2026-12.md). To lower-bound this angle, remove spatial weights touching a chosen spatial face's four links. At most 16 factors are lost. With free temporal convolution there, the constant and character on this square times the remaining unprojected vacuum are invariant eigenvectors of relative values $1,m^4$. Testing their span after undoing the returning half weights costs at most $e^{32\beta}$ in the eigenvalue ratio. The largest thermal share, hence purity, is at most $1/(1+y)$ with $y=(e^{-32\beta}m^4)^a$. Squared angle is at least $2(1-(1+y)^{-1/4})\ge y/8$.

## Limits

Only local trials in this additive form are covered. A global nonlinear predictor is outside the hypotheses. The obstruction also holds for U(1) with $I_1/I_0$. It is not a lower bound on physical correlation length.

## Tried on

- Fixed-coupling Wilson test (2027-01-01), CHECKED. At any fixed positive coupling a bounded total cost requires $r\gtrsim_\beta(\log N)^{1/3}$ eventually. Exact incidence counts on the 18 and 30 cubes are recorded in the log (work file, not in this library).
