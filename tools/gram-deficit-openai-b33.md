---
name: Rank recognition from spectral squared deficit
does: Detect a well-conditioned block with positive probability and bound the chance of a rank loss exponentially.
use_when: Mixed moments are accessible even though different samples carry different directions.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: Codex checked the sign average, both deficit constants, block selection and the direction of semicontinuity. Arithmetic inputs were not reconstructed.
source: "[Polarization and rank](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L926-L1056) · [Exact dimension](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L44146-L44194) · [Stabilizing the joint law](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L52792-L52834) · [Sign average and exponential estimate](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L52904-L52972)"
found: 2026-12-26
---

## Statement

PROVED. Let $r\ge1$ be integral, $d=4r$ and $G_m$ a random real positive semidefinite $m$ by $m$ matrix of rank at most $d$. List the positive eigenvalues of $A=G_m/m$ and append zeros to length $d$. Suppose
$$E\left[(\operatorname{tr}A-r)^2+2\sum_{j=1}^d(\lambda_j-1/4)^2\right]\le C/m.$$
Then $\Pr(\operatorname{rank}G_m<d)\le8C/m$. If only $E[\operatorname{tr}A^2-\operatorname{tr}A/2+r/4]\le C/m$ is available the bound is $16C/m$.

PROVED. Suppose also that every principal $d$-block for $m\ge d$ has law $G_d$ and disjoint principal blocks are independent. Then there exist $0<b<B<\infty$ with $p=\Pr(bI\preceq G_d\preceq BI)>0$, and
$$\Pr(\operatorname{rank}G_m<d)\le(1-p)^{\lfloor m/d\rfloor}.$$
This last bound also holds for a PSD matrix $H_m$ if there are coupled PSD refinements $H_{m,l}$ with $E[H_{m,l}\mid H_m]=H_m$ converging in law to $G_m$.

## Why it works

PROVED. To vary a first moment at fixed scalar costs the paper uses a mean-zero unit quaternion $\gamma$ with covariance $I_4/4$. On a bounded interval $I$ of length at least one take $P=e^{-x/2}1_I(x)(B_0+4\langle\gamma,q\rangle)/|I|$ with $B_0\ge8|q|$. Both integrals of $EP$ against $dx,e^x dx$ ignore $q$, while $\int e^{x/2}E[\gamma P]\,dx=q$. Use simultaneous variations to polarize. The actual second variation estimate is an additional input.

CHECKED. For independent fair signs independent of $G$,
$$E_\epsilon(\epsilon^tG\epsilon)^2=(\operatorname{tr}G)^2+2\|G\|_F^2-2\sum_iG_{ii}^2.$$
Distinct unordered off-diagonal pairs are orthogonal. Thus bounded diagonal second moments cost only $O(1/m)$ after normalization. Completing squares gives the weaker deficit above. A missing direction costs $1/8$ in the stronger budget, $1/16$ in the weaker. More generally the stronger bound puts probability at most $C/(2m\delta^2)$ on any padded eigenvalue straying by at least $\delta>0$.

Take $m>8C$ and $m\ge d$. Some fixed $d$-subset succeeds with positive probability by the finite union bound. Exhaust positive definite matrices by bounded spectral intervals and use independent disjoint blocks. For descent let $P$ project onto $\ker H_m$. Then $E\operatorname{tr}(P H_{m,l})=0$, so $H_{m,l}P=0$ almost surely. Failure for $H_m$ implies failure on refinement. Rank $<d$ is closed, so the limiting failure probability bounds the limsup from above.

## Limits

A uniformly random coordinate projection times $d$ has identity mean and rank one. A second moment of the mean cannot replace the sampled deficit. Independence across blocks enters only at the exponential step. Recovering rational points requires additional comparisons and descent.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open. Look for a sampled Gram deficit on a fixed collection of coarse reflected observables. Test the same estimate after adjoining a slow direction orthogonal to every probe. It survives unchanged, so a completeness or tail estimate is essential.
