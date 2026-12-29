---
name: Entropy accounting by reversing scheduled updates
does: Bound the loss of output entropy under postselection by a temperature sum, ignored interactions and a conditioning cost.
use_when: Parallel local changes are reversible only after omitting interactions touched twice in one round.
kind: bound
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex by deriving the path ratio, sign of the discarded term and postselection inequality.
source: https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/counting.pdf §3, Eq. (11), pp. 6–7 and §6, Lemma 12, pp. 13–14. Extension in https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/sparse.pdf §6, pp. 11–13.
found: 2026-12-28
---

## Statement

PROVED in Lemma 12. Start $N$ bits uniformly with an independent update schedule. Given this schedule and the frozen bits, let $Z$ count violated clauses. Use nondecreasing inverse temperatures $0=\beta_0\le\cdots\le\beta_T$. At step $t$, retain clauses containing at most one offered bit, let $Z_t^*$ be their violation count, $I_t=Z-Z_t^*$, and use a kernel reversible for $e^{-\beta_t Z_t^*}$ on the permitted coordinates. Frozen variables and thus the clause system must be identical on reversing. Let $Y_t$ be the state before step $t$. For any event $G$ of positive probability, even depending on later randomness, the final entropy in nats under conditioning satisfies
\[
 N\log 2-H(Y_{T+1}\mid G)
 \le -\log\Pr(G)+
 E_G\sum_{t=1}^T[(\beta_t-\beta_{t-1})Z(Y_t)+\beta_t I_t(Y_{t+1})].
\]
Here $H(\cdot\mid G)$ is entropy of the law given occurrence of $G$. Identity updates may be used throughout a frozen system rejected in advance.

## Why it works

A retained energy separates over offered bits. If flipping cures $A$ violations and creates $B$, flip with probability $e^{-\beta_t B}$. Both weighted directions then cost $e^{-\beta_t(A+B)}$ apart from unaffected terms. Let $P$ be the forward path law and $Q$ start the reverse sequence at a uniform final state with the original schedule law. CHECKED $\log(P/Q)=\sum_t\beta_t[Z_t^*(Y_t)-Z_t^*(Y_{t+1})]$. Restore the missing clauses, dropping $-\beta_t I_t(Y_t)$ and $-\beta_T Z(Y_{T+1})$. Since $P_G/P\le1/\Pr(G)$, data processing to the final state proves the estimate.
 
Paper 25 uses unequal flip factors for the two bits. Their log ratios cancel only in expectation up to the response error. In hard rounds a blocked reverse flip gets probability $\xi=w^{-100}$ instead of zero, buying reverse support. A blocked stay costs at most $2\xi$ and a reversed flip at most $100\log w$ after removal of the rate factor.

## Limits

An unconditioned drift bound alone does not bound the conditional expectation. Excluding every multiple offer may cost more than paying for ignored interactions. I did not check all local branch error estimates. The application needs sparse violations and a separate repair cost.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED use the Gibbs version in [the coverage report](../coverage.md#reversing-a-change-of-period). The excess expected work over the log partition ratio is exactly path relative entropy. A frozen old seam fails a one-plaquette test. A gauge-covariant transition with small total cost is open.
- Diagonal Ramsey growth (2026-12-28) — PROVED the counting application charges about one nat per expected initial violation after separate estimates. It does not settle Erdős 1029.
