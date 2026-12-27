---
name: Exact within-label loss and redraw comparison for doubled purity
does: Turns a change of conditional output law under a reversible input update into an upper bound on swap loss.
use_when: Overlaps can be estimated for inputs related by a local move and a Poincaré estimate is available on the first record.
kind: comparison
field: Operator theory and conditional probability
status: conditional
checked: CHECKED by hand in the scan, including the two-label rate, fair signs and the gauge-orbit obstruction. No new kernel check. The earlier C242 simulation was not rerun.
source: https://github.com/nihilist-narwhal/yang-mills/blob/89789ccddce611f1d4f8fb92f65bbecbbb62f37c/codex/research/241-bridge.md and 242-records.md §§3–5, 22 December library entry label-purity. https://doi.org/10.5281/zenodo.25552433 Thms. 2–3 for the exchange setting. Scan §10 for the redraw extension.
found: 2026-12-24
---

## Statement

**CHECKED.** Write $`R(dx,dy)=r(dx)p_x(y)\nu(dy)`$ on standard Borel spaces with measurable probability densities against common sigma-finite $`\nu`$. Let $`F_x`$ be the orthogonal projector onto $`\sqrt{p_x}`$, $`k(x,x')=\operatorname{Tr}(F_xF_{x'})`$, $`P=\int k\,d(r\otimes r)>0`$. This is the affinity of $`R^{\otimes2}`$ with its second outputs swapped. For a finite label $`A`$ of $`X`$ with masses $`r_i>0`$, write $`q=k(r\otimes r)/P`$, $`H_A=\sum_i q(A=A'=i)/r_i`$, $`\rho_A=E_r[F_X\mid A]`$. Then

```math
PH_A=\sum_i r_i\operatorname{Tr}\rho_i^2=1-\eta_A,\qquad
 \eta_A=E_r\|F_X-\rho_A\|_{\rm HS}^2 .
```

For a stationary reversible update $`X'\sim K(X,\cdot)`$ under $`r`$, assume $`\langle g,(1-K)g\rangle\ge\lambda\operatorname{Var}g`$ with common $`\lambda>0`$ for the scalar coordinates of $`F`$ in an orthonormal basis. Then

```math
1-P\le E[1-k(X,X')]/\lambda .
```

For the equal mixture of two conditional redraws given $`B_i(X)`$ with maximal correlation $`c<1`$ between the retained sigma fields, one may take $`\lambda=(1-c)/2`$. The resulting bound is at most $`4\sum_i E\operatorname{TV}(p_X,E[p_X\mid B_i])/(1-c)`$.

## Why it works

**CHECKED.** The projector has Hilbert–Schmidt norm one. Its mean has squared norm $`P`$. Conditional independent copies give the label formula and for a refinement $`B`$, $`P(H_B-H_A)=E\|\rho_B-\rho_A\|^2`$. The Dirichlet form summed over coordinates equals $`E[1-k]`$. On centered functions the map adding one vector from each retained range has norm squared at most $`1+c`$. Composing it with its adjoint gives the sum of the projections. To bound each residual, try the projector onto the square root of the corresponding averaged density and use $`2(1-k)\le4\operatorname{TV}`$.

**CHECKED.** For even $`D`$, take symmetric nonnegative $`M=T^{D/2}`$, $`L=M^2`$ with positive finite traces $`Z_D=\operatorname{Tr}L,Z_{2D}=\operatorname{Tr}L^2`$ and the diagonal defined by gluing. Use $`r(dx)=L(x,x)dx/Z_D`$, $`p_x(y)=M(x,y)^2/L(x,x)`$ off null rows. Then $`P=Z_{2D}/Z_D^2`$, $`q(dx,dx')=L(x,x')^2dx\,dx'/Z_{2D}`$. Hence $`\log H_A>0.01`$ excludes that box.

## Limits

**CHECKED.** A shared nonconstant retained reading forces $`c=1`$. A gauge change acting only within orbits can have zero cost with no positive rate on invariant coordinates. Use the short-period law in every denominator. Refinement alone gives a lower test on the log defect.

## Tried on

- Yang–Mills one-fold (2026-12-24) · **ARGUED.** Apply to the records after the action cut. Winding readings nearly fixed under both redraws would kill a uniform angle estimate. Open. **CITED.** The 22 December entry cites [C242](https://github.com/nihilist-narwhal/yang-mills/blob/89789ccddce611f1d4f8fb92f65bbecbbb62f37c/codex/research/242-records.md#L21-L32) for an unmatched finite simulation with 48 labels. It supplies no rigorous rejection on the target sequence.
