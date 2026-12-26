---
name: Hidden flip tests for a deletion delay
does: Bound a squared stopping-time change by combining independent tests of pivotality with a duration bound in a larger filtration.
use_when: An omitted constraint has several ways of being repaired and all must fail at a pivotal prefix.
kind: concentration
field: Random constraint satisfaction
status: proved
checked: CHECKED by Codex for filtration order, collision count and endpoint conventions. Lower-bound inputs not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Variance-of-the-Random-k-SAT-Hitting-Time-September-27-2026/article.pdf §§3–4, root-flip lemma, weighted delay and incidence moments | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Linear-Variance-of-the-Random-3-SAT-Hitting-Time-October-5-2026/linear-variance-of-the-random-3-sat-hitting-time.pdf §§3–4 for the sharp three-root case | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Limiting-Satisfiability-Threshold-for-Every-Fixed-Clause-Size-September-25-2026/article.pdf §3 earlier pivotal-pair bound
found: 2026-12-22
---

## Statement

PROVED. For fixed $k\ge3$, $n\ge2k$ take independent uniformly signed clauses on uniform sets of $k$ distinct variables. Cap the first unsatisfiable index at $L=\lfloor Bn\rfloor\ge1$ with $B>0$ fixed. Omit clause $i\le L$ without renumbering and call the increase $D_i$. Condition on that clause, call its variables roots and their unique falsifying assignment $t$. Expose root sets and root signs at every other index through $L$. Leave hidden all clauses avoiding the roots and the nonroot parts of clauses meeting exactly one root whose literal is true under $t$. Expose everything else. Call this information $\mathcal E$, the number meeting roots $Z$, the number meeting at least two $V$, and $d=\max(1,Z)$.

With $\beta=k/(k-1)$ the general paper gives
$$E[D_i^2\mid\mathcal E]\le C_k d^{2\beta} h_k(L)1_{V=0}+C_k Ld^\beta1_{V=1}+L^2 1_{V\ge2},$$
$h_3(L)=1+\log L,\ h_k(L)=1$ for $k\ge4$. The three-clause paper removes the logarithm for $L=10n$, with constants $98,14,1$ respectively, by [test-potential](test-potential.md).

## Why it works

Write $A_m$ for pivotality at $i\le m<L$. Then $D_i=\sum 1_{A_m}$. Add only ordinary root-free clauses through $m$ to $\mathcal E$ to form $\mathcal G_m$. This determines the decreasing nonroot solution set $S_m$ with roots fixed to $t$, since the hidden tests are already satisfied. At least $k-V$ roots are available. A collision can veto just the root supplying its unique true root literal. Flipping any available root would repair the deletion if some member of $S_m$ satisfied that root's hidden tests. Thus for $1\le j\le k-V$,
$$P(A_m\mid\mathcal G_m)\le 1_{S_m\ne\varnothing} q_d(S_m)^j,$$
with the short-test probability of [test-lifetime](test-lifetime.md). Families for different roots remain independent.

CHECKED. Reveal past tests too, to know $A_m$. Still-fresh future ordinary clauses give a remaining expected duration at most $W_m=\min(L,\tau(S_m)+Z)$, measurable already in $\mathcal G_m$. Expand the square in time order, first bound the duration and then condition back to $\mathcal G_m$. Pay twice the sum of $W_m P(A_m\mid\mathcal G_m)$. For $V=0$, $W_m q_d^\beta\lesssim d^\beta$. First passage above $q_d=a$ bounds occupation there while alive by $\min(L,C_kd^\beta a^{-\beta})$. Integrating the remaining $q_d^{k-\beta}$ gives the logarithm only at $k=3$. For one collision use $k-1\ge\beta$.

For $M=L-1$ other clauses with one-trial hit and collision probabilities $p_1,p_2$, expand the falling factorial to get $E[f(Z)(V)_j]=(M)_jp_2^j E f(j+\mathrm{Bin}(M-j,p_1))$ for $j\le M$. Thus $E[d^a1_{V\ge j}]=O_{k,B,a,j}(n^{-j})$ for fixed $a\ge0,j\ge0$. Efron–Stein sums the omission second moments.

## Limits

Revealing the nonroot test parts to define the smaller filtration removes the probability power. Bounds count pivotal prefixes through $L-1$ for a capped first failure. The last-satisfiable convention in the earlier paper includes the cap.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use. Plaquettes can share several links after blocking and the nonabelian constraints couple repairs. First try to exhibit independent repair families conditional on the baseline configuration. Failure of product structure already invalidates the power.
