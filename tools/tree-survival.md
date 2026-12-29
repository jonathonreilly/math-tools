---
name: Bound surviving paths with shared tests and skipped sites
does: Bounds the chance that any path survives by a deterministic energy capacity and a worst fixed-path skip moment.
use_when: There are many correlated paths and local failures may disable tests in a location-dependent way.
kind: bound
field: Probability and potential theory
status: proved
checked: Codex checked the drift, the potential transfer, a conditional variant and a counterexample with negatively correlated siblings. The construction of all masks was not independently verified.
source: https://doi.org/10.5281/zenodo.25639955 §4, Lemmas 4.1–4.2, pp. 10–12 and application in §5.
found: 2026-12-28
---

## Statement

**PROVED.** Let $T$ be a finite rooted tree, $(S,\nu)$ a finite measure space. At each $z$ skip a measurable deterministic collection of nonroot vertices, common to every path using them. At a fixed $z$ test the other vertices by fair bits independent between depths. At each depth assume simultaneous complement symmetry and that each pair is independent or identical. Require measurability of survival probabilities. A leaf survives if every test on its path equals one. Write $s_v(z)$ for its skip count and $r(v,w)$ for the number of shared nonroot vertices, including a shared leaf. On leaf probabilities define
$$
\kappa^{-1}=\min_\mu\sum_{v,w}2^{r(v,w)}\mu_v\mu_w .
$$
Then
$$
\int_S\Pr(\text{some leaf survives at }z)\,d\nu\le128\kappa\max_v\int_S2^{s_v(z)}\,d\nu.
$$
The maximum is outside the integral.

## Why it works

**CHECKED.** Freeze $z$. With only tested shared vertices counted, write $b(v,w)$ and $\kappa_z$. Let $b_u$ count tests through $u$ and $\mu(u)$ be the mass below it. Telescoping the kernel gives energy $1+\sum_{u\ {\rm tested}}2^{b_u-1}\mu(u)^2$. Remove the 1 and add $\sum_{v\ {\rm leaf}}2^{b_v}\mu_v^2$. In a subtree count tests strictly below its root. Reciprocal minimum modified energy satisfies
$$
g(v)=1\ \text{at leaves},\qquad
g(u)=\sum_{i\ {\rm skipped}}g(i)+\sum_{i\ {\rm tested}}\frac{g(i)}{2+g(i)}
$$
over children, by minimizing a diagonal quadratic with child masses summing to one.

Carry surviving leaves forward. For consecutive sums $X,Y$ of $g$ on the live frontier, condition on the past. With $a=1/32$ and $X<a$, tested children have $g_i\le2a/(1-a)$ and
$$
0\le\Delta=E Y-X=\sum_i g_i^2/[2(2+g_i)]\le\min(X,\operatorname{Var}Y).
$$
Indeed pair covariances are nonnegative. Symmetry about the mean puts half the variance on the lower side. The tangent line to $(a-x)_+^2$ is a global lower bound, with an extra quadratic on that side. Hence $E(a-Y+\Delta)_+^2\ge(a-X)^2+\operatorname{Var}(Y)/2$. Removing the shift costs at most $4a\Delta$. Thus $1-(1-X/a)_+^2$ is a supermartingale, trivially also for $X\ge a$. It ends at the survival indicator. This gives $64g(\mathrm{root})$, bounded by $128\kappa_z$ if $\kappa_z\le1/2$ since subtracting one at most halves the energy. Otherwise use probability at most one.

**CHECKED.** For a minimizing $\mu_z$ the tested potential equals $1/\kappa_z$ on its support by mass variation. Off support, follow a leaf down to the last occupied ancestor and compare to a supported descendant. Its potential can only be smaller. There are finitely many skip patterns so minimizers can be fixed measurably. Form $\lambda=\int\kappa_z\mu_z\,d\nu$. Since $r(v,w)\le b(v,w)+s_v(z)$, the full potential of $\lambda$ at each $v$ is at most $\int2^{s_v}\,d\nu$. Its energy is at least $\|\lambda\|_1^2/\kappa$. Divide by the mass when positive.

## Limits

**CHECKED.** Conditional fairness, joint complement symmetry and nonnegative pair covariances given the past also suffice for the pointwise step. Complement symmetry alone fails. Give each binary sibling pair opposite bits with a fair orientation, independently across parents. Some path always survives. At depth $m$ the full energy minimum is $1+m/2$ by Cauchy–Schwarz on each level, attained by uniform leaf mass. The proposed right side would vanish with $m$.

**PROVED.** The source first couples sampling distinct slots in balanced blocks to sampling with replacement. For $b$ draws from $H$ slots the collision error is at most $b(b-1)/(2H)$. Applying the independent model directly to the balanced block could miss negative covariances.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), untested.** Organize a multiscale family of exceptional routes by their common prefixes. Check a single branching with the revealed exterior fixed. Complementary children or an unbounded skip moment already invalidate this use. No such conditional law is established for Wilson fields.
- **ARGUED · Dependent percolation.** The conditional version allows shared tests introduced by the past. It still needs a fixed skip pattern at each location.
