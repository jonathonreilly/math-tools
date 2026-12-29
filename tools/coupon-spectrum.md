---
name: Two truncations for a square root of a Gram mixture
does: Reduce optimal subset identification to two probability tails without a bound on the largest conditional eigenvalue.
use_when: A symmetric Gram matrix is a mixture of positive kernels of equal trace with a shared eigenspace decomposition.
kind: bound
field: Quantum information and probability
status: proved
checked: Codex checked the overlap mixture, eigenvalue products, trace estimates and sparse limit. A noncommuting transfer variant is derived here. Lean checked the four-weight numerical budget.
source: https://github.com/gjf-web/Jinfu-Gu-Research/blob/d16b2c87cd597f5d0a184f58314d3bf1092e336b/papers/quantum-coupon-cutoff.pdf §§2–3, (3)–(8), pp. 2–4
found: 2026-12-28
---

## Statement

**PROVED.** For $1\le k<n$, identify a uniform $k$-subset $S$ of $[n]$ by one joint measurement on $t\ge0$ integer copies of $k^{-1/2}\sum_{i\in S}|i\rangle$. Put $d=\min(k,n-k)$, $h=n-2d$. Let $p_m$ be the probability that $m$ of $d$ distinguished labels remain unseen after $t$ iid uniform draws from $k$ labels. Independently define
$$
 \Pr(R=r)=\frac{\binom n{d-r}-\binom n{d-r-1}}{\binom nd},\quad
 l_m(r)=\frac{\binom rm\binom{r+h+m}m}{\binom dm},\qquad 0\le m,r\le d,
$$
with impossible binomial coefficients zero. Optimal success is $(\mathbb E\sqrt{\sum_m p_m l_m(R)})^2$. Restricting to $m\le J$ in the sum and $R\in E$ in the expectation costs at most $\sqrt{\sum_{m>J}p_m}+\sqrt{\Pr(R\notin E)}$ in its square root.

## Why it works

**CHECKED.** Label columns by the smaller of each set and its complement. A Gram entry is the chance all sampled distinguished labels belong to the other label set. Conditional on $m$, the seen set is uniform, giving $W W^*/\binom dm$ for incidence $W$ between $d$-sets and their $(d-m)$-subsets. Each conditional diagonal is one. On level $i$ of the Boolean lattice, raising by inclusion $U$ and its adjoint $D$ obey $DU-UD=(n-2i)I$. On a vector raised $s$ steps from $\ker D$ at level $j$, lowering gives factor $s(n-2j-s+1)$. Since $W=U^m/m!$, the product yields $l_m$ at $r=d-j$. Transitivity makes the square-root Gram diagonal constant, so the square-root measurement attains the dual bound by Cauchy–Schwarz.

Every $l_m$ has mean one. Apply $\sqrt{a+b}-\sqrt a\le\sqrt b$ and Cauchy–Schwarz separately. This allows $R=0$ with probability tending to one even if the rare part carries substantial trace.

## Limits

Averaging square roots before mixing has the wrong direction. In the sparse limit $d\to\infty$, $d/(n-d)\to0$, $t=\lfloor k(\log d+c)\rfloor$, $R=0$ dominates and $l_m(0)=1_{m=0}$. The factorial moments of missing labels give the Poisson limit of mean $e^{-c}$, hence success tends to $\exp(-e^{-c})$. **PROVED** the other regimes use the coordinate $r(r+h)/d$ near half density and a geometric law away from it.

## Tried on

- Yang–Mills (2026-12-28) · **CHECKED, conditional transfer test.** On each of four successive axis doublings put $F=T^D\ge0$ nonzero trace class, $\rho=F^2/\mathrm{Tr}F^2$. Its cost is $2\log\mathrm{Tr}\sqrt\rho$. Choose any orthogonal resolution into finite shells $P_j$ of ranks $r_j$ with $r_0=1$. Then
$$
 \mathrm{Tr}\sqrt\rho\le1+\sum_{j>0}\sqrt{r_j\mathrm{Tr}(P_j\rho)}.
$$
Apply Hilbert–Schmidt Cauchy–Schwarz to $P_j,P_j\sqrt\rho$ and sum. No commutation is needed. Under a positive mixture of $\rho$, average each shell mass **before** taking its root. A sum $\le1/3000$ on each rectangle suffices since the weights add to 15 and $\log(1+x)\le x$. For instance bounds $\mathrm{Tr}(P_j\rho)\le4^{-j}/(3000^2 r_j)$ suffice. **ARGUED, open.** Start by bounding the first omitted shell for a proposed coarse vacuum. A single shell with $r_j\mathrm{Tr}(P_j\rho)>1/3000^2$ kills this budget. Even a tiny total omitted probability can fail for many modes. An estimate derived only from positivity would apply to U(1) as well.
- Quantum state discrimination (2026-12-28) · **PROVED** coupon application above. The original probability-tail bound uses a normalized multiplicity measure, which is unavailable on an infinite-dimensional transfer space.
