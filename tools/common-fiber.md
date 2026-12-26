---
name: Capturing all optimal subvarieties on one section
does: Pay the parameter dimension once by passing to one more relative power.
use_when: Each missed fiber component forces an integer defect gain but different choices may be coupled.
kind: local-to-global
field: Unlikely intersections
status: proved
checked: Codex checked the two projections, prefix quantifiers and telescoping under the stated dimension assumptions.
source: "[Projection gain](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L518-L532) · [Common section lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L972-L1113)"
found: 2026-12-26
---

## Statement

PROVED reduction for closed projective families over $\mathbb C$. Let $\mathcal X\subset B\times S$ with $\dim B=t$, $R_i$ the $i$-fold fiber product of $\mathcal X$ over $B$, $R_0=B$. On irreducible subvarieties of the products and subproducts take an integer function $a$ monotone under inclusion. Assume a very general point of any such variety has its $a$ value, and for every coordinate projection $\pi$, $a(V)-a(\pi V)$ is nondecreasing under inclusion. In $Y$ call irreducible closed $Z$ optimal if every strict irreducible closed enlargement in $Y$ has strictly larger defect $a-\dim$.

Put $m=t+1$. If $R_m$ has finitely many optima, every nonempty fiber $\mathcal X_b$ admits one prefix $(b,x_1,\ldots,x_{i-1})$, $1\le i\le m$, such that every optimum in the fiber occurs as a component of a section of some optimum $T$ of $R_m$ projected to $R_i$ at this prefix. The sum of their Segre degrees is at most that for $R_m$.

## Why it works

CHECKED. For a finite target list preselect very general points for each target at each step so every possible prefix realizes the value of its product. While possible append a point of an optimum $Z_i$ missed as a component by every candidate. If all $m$ succeed, enlarge $P=\{b\}\times\prod Z_i$ to a maximal-dimensional $T$ of defect at most that of $P$. It is optimal. Each corresponding section of $T_i$ contains $Z_i$ in a strictly larger component $W_i$. Write $\Delta_i(V)=a(V_i)-a(V_{i-1})$. Project away the last factor, then project the two prefix slices onto the last factor. The very general choice gives equality for the product in the first comparison. Hence
$$\Delta_i(T)-\Delta_i(P)\ge a(W_i)-a(Z_i)\ge1+\dim T_i-\dim T_{i-1}-\dim Z_i.$$
Here fiber dimension is at least the generic one. Summing yields defect increase at least $m-\dim T_0>0$. Thus a common section exists. Projection and fixing a prefix do not increase total degree by the multidegree formula and linear section bound. This bounds every finite sublist and gives finiteness, so use the whole list.

## Limits

The projection gain is substantial. CITED here for its proof for special dimension of mixed Shimura products. Without it coupled parameters can erase the unit gains. I did not check the individual arithmetic bounds.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A finite-dimensional parameter must remain fixed through all replicas. A running effective action need not have that property.
- Uniform Zilber–Pink problems (2026-12-26) · CITED use to move from variable parameters to one fixed ambient family.
