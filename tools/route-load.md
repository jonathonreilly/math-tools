---
name: A lower bound on the overlap cost of a local exchange
does: Tests a proposed low-overlap change of measure against many bounded observables odd under the required exchange.
use_when: Averaging sparse changes should erase a pairing, but each change can affect only a few visible measurements.
kind: comparison
field: Probability and transfer operators
status: conditional
checked: Codex derived the probe inequality and the product example. Lean checked scalar inequalities in work/Routes.lean. No Wilson-law route is known here.
source: https://doi.org/10.5281/zenodo.25643796 §§3–4, Props. 3.1 and 4.3 inspire the method. The obstruction is a separate deduction in this batch.
found: 2026-12-28
---

## Statement

**CHECKED, derived here.** Let a reference experiment have environment $E$, remaining randomness $U$ and visible output $Z=Z(E,U)$ of law $P$. Let $S$ be an involution of the outputs. Given $E$, draw two proposals $r,r'$ independently of one another and of $U$. A proposal accepts according to $E,r$ with conditional probability $a(E)$ after averaging over $r$. Let $m=\mathbb E a>0$. Let $R_r(E,U)\ge0$ be zero on rejection with $\mathbb E_U[R_r\mid E,r]=1$ on acceptance. Suppose the measure $\mathbb E[R_r\mathbf1_{\{Z\in\cdot\}}]$ is $S$-invariant. For double acceptance $A$, $\kappa>0$ and $J=J(E,r,r')\ge0$, put
$$
B=\frac{\operatorname{Var}(a)+\mathbb E[\mathbf1_A(e^{\kappa J}-1)]}{m^2}.
$$
If $\mathbb E_U[R_r R_{r'}\mid E,r,r']\le e^{\kappa J}$ on $A$ using the **same** $U$, then $\operatorname{Aff}(P,S_*P)\ge1/(1+B)$, where affinity integrates the geometric mean of densities.

Now let $f_j(Z)\in[-1,1]$, $1\le j\le N$, be odd under $S$, with $\mu_j=\mathbb E f_j$. Assign accepted proposals sets of touched tests $H_r$ determined by $E,r$. On each accepted miss $j\notin H_r$ require $\mathbb E_U[(R_r-1)f_j\mid E,r]=0$. Suppose $J\ge|H_r\cap H_{r'}|$ on $A$. Then for every nonzero real vector $b$ and $d=e^\kappa-1$,
$$
\boxed{\displaystyle B\ge\frac{d(b\cdot\mu)^2}{d\operatorname{Var}(\sum_j b_j f_j)+4\|b\|_2^2}.}
$$
This necessary cost needs no likelihood product bound.

## Why it works

**CHECKED.** Condition the pooled weight on $Z$ and divide by $m$ to obtain $L$ of mean one. Jensen and two proposals give $\operatorname{Var}_P L\le B$, since $\Pr(A)=\mathbb E a^2$. Relative to $P+S_*P$, write $p,q$ for the two densities and $s=Lp$ for the invariant density. On their common support let $h=2pq/(p+q)$ and set it zero elsewhere. Then $\int s^2/h=\mathbb E_P L^2$ by symmetry, with null terms omitted. Cauchy gives $\int\sqrt{pq}\ge\int h\ge1/(1+B)$. This part uses the weighted replica switch from the existing library.

For the lower bound put $\pi_j=\Pr(\text{accept},j\in H_r)/m$ and $t=\sqrt{\operatorname{Var}a}/m$. Swap invariance forces $\mathbb E R_r f_j=0$. Replacing $R_r$ by the acceptance indicator costs at most $2m\pi_j$ since both conditional integrals have mass one on success. Replacing $a(E)$ by $m$ in the weighted sum costs at most $mt\sigma$, with $\sigma^2=\operatorname{Var}(\sum b_j f_j)$. Thus
$$
|b\cdot\mu|\le t\sigma+2\|b\|_2\|\pi\|_2.
$$
For integer $k\ge0$, $(1+d)^k-1\ge kd$. Conditional independence gives expected common hits at least $m^2\sum_j\pi_j^2$ by Jensen. Hence $B\ge t^2+d\|\pi\|_2^2$. Apply weighted Cauchy. The [Lean calculation](../work/2026-12-26/b31/Routes.lean) checks the final polynomial inequality.

## Limits

**CHECKED.** This obstructs a particular proof cost. It gives no lower bound on the true loss of affinity. A common low acceptance rate cancels under normalization, while large variation of the rate still costs. A route missing a geometric block need not preserve even its conditional mean after a nonlocal tilt. Charge every affected probe, or prove the stated miss condition. If a single encounter can account for $c$ common tests, use $\kappa/c$ in the lower bound.

## Tried on

- **CHECKED · Product channel (2026-12-28), obstruction works.** Take $N$ independent fair sign pairs of correlation $\rho=1/(100\sqrt N)$ and an independent replica. Swap the second members of all pairs. For $f_j=(x_j-x'_j)(y_j-y'_j)/4$ one has $\mu_j=\rho/2$ and $\operatorname{Var}(\sum f_j)\le N$. Taking all $b_j=1$ forces $B\ge d/[40000(d+4)]$. Yet the affinity is $(1-\rho^2/2)^N\ge1-1/20000$. A vanishing route cost at fixed $\kappa$ is impossible even here.
- **ARGUED · Yang–Mills (2026-12-28), open.** Replace the signs by normalized traces of disjoint based loops and their opposite-slice partners. The observable mean is half the cross-slice covariance. A lower test above $1/1500$ excludes this uniform per-rectangle budget. The [worked Wilson test](../work/2026-12-26/b31/wilson.md) explains the normalization, a center-sensitive control and its limitations. No such covariance estimate is assumed.
