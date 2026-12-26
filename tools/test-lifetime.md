---
name: Replacing shorter tests by blocks with a uniform lifetime bound
does: Convert the probability that short random clauses eliminate an arbitrary assignment set into a bound on its lifetime against longer clauses.
use_when: Test constraints have lower arity than the actual dynamics and a direct hazard comparison fails at a small number of frozen coordinates.
kind: comparison
field: Random constraint satisfaction
status: proved
checked: CHECKED by Codex for the exceptional case, ceiling and sharpness scales. No claim about all constrained subclasses.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Variance-of-the-Random-k-SAT-Hitting-Time-September-27-2026/article.pdf §2 replacement and Appendix A sharpness | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Limiting-Satisfiability-Threshold-for-Every-Fixed-Clause-Size-September-25-2026/article.pdf §2 integrated forcing and §3 pivotal pairs
found: 2026-12-22
---

## Statement

PROVED. Fix integers $k\ge3,\ u\ge k,\ d,g\ge1$. A proper $a$-clause uses a uniform $a$-subset of $u$ variables and independent fair signs. Draw whole clauses independently, allowing repetitions. For $S\subseteq\{0,1\}^u$ write $q_d(S),R_g(S)$ for the probabilities that respectively $d$ proper $(k-1)$-clauses or $g$ proper $k$-clauses leave no assignment in $S$. Let $\tau(S)$ be the expected number of $k$-clauses through elimination (zero for empty $S$). With $r=k-1,\ \beta=k/r,\ K=(2^kr)^r$,
$$R_{dg}(S)\ge q_d(S)-dK g^{-r},\qquad \tau(S)q_d(S)^\beta\le4(2K)^{1/r}d^\beta.$$

## Why it works

For nonempty $S$ with $b$ frozen coordinates the one-clause hazard is $h_a=(b)_a/[2^a(u)_a]$ with falling factorials. If $b\ge k$, $h_k\ge h_r^{1+1/r}/k$. Either $g h_k\ge2h_r$, so $1-e^{-g h_k}\ge h_r$, or $h_r<(2k/g)^r$. If $b=r$, $h_k=0$. CHECKED. For $g<2^{k+1}u$ use $h_r\le(r/(2u))^r$, otherwise even the entire cube survives with probability at most $2^u e^{-g/2^k}$. For $b<r$ there is nothing to pay.

Replace one test at a time conditional on the other clauses, using the bound for the resulting arbitrary residual set. When $q_d>0$ take $g=\lceil(2Kd/q_d)^{1/r}\rceil$. Each independent block of $dg$ long clauses kills the original set with probability at least $q_d/2$. The ceiling costs at most a factor two. CITED precursor is Carenini's sequential replacement.

PROVED second use in the limiting-threshold paper. On $n\ge k+1$ variables let $b_j$ count frozen variables after $j$ proper $k$-clauses, zero on failure. For any integer cap $M\ge0$ put $g=\lceil2kn^{1/k}\rceil$, $\epsilon=n^{-r/k}$. Then
$$\sum_{j=0}^M E(b_j/n)\le(kM/n)e^{kM/n}g+kM(M+1)\epsilon/(2n).$$
Erase a tagged variable from its $d$ incident clauses. If forced, the untouched formula is satisfiable and the shortened clauses eliminate it. The one-step proof above uses error $\epsilon$ here since $b=r$ gives $h_r\le1/n$. Replace the $d$ tests. The difference of survival probabilities at indices $j-d$ and $j-d+dg$ sums to at most $dg$ at fixed $d$. Bound its binomial weight by $(kM/n)^d/d!$ and average the separate $d\epsilon$ error exactly.

## Limits

PROVED sharpness over arbitrary sets. Freeze $b=N^{2k}$ out of $u=N^{2k+1}$ coordinates. In order $N^k$ clauses overlap probability is $O(1/N)$ by a pair bound, giving lifetime of order $q_1^{-\beta}$. Taking $b=g^{k+1},u=g^{k+2}$ instead gives $q_1-R_g\sim2^{-k}g^{-r}$. Extra structure is needed to improve the powers.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No use seen directly. A finite-temperature plaquette weight is strictly positive, so one insertion cannot eliminate any positive-measure set. A proposed replacement must first identify a genuinely decreasing support and fresh tests.
