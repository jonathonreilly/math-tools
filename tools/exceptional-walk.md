---
name: Propagation of bias through exceptional rows
does: Express a deviation from equilibrium using only paths that visit an exceptional row at every step.
use_when: All ordinary rows of each transition kernel coincide but the exceptional rows vary wildly.
kind: decay-and-gaps
field: Probability on finite state spaces
status: proved
checked: Codex checked the centered recurrence and an exact signed version. The separate transfer-operator application is a new hand argument.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000107-tweakable-spn-half-rounds/tweakable-spn-half-rounds.pdf §6.3, Lemma 6.4, p. 12
found: 2026-12-22
---

## Statement

**PROVED** (§6.3, abstracting the doubly stochastic kernels there). For $i=r,\ldots,1$ let $K_i:V_i\to V_{i-1}$ be doubly stochastic transition matrices between sets of the same size $N$. Outside $C_i\subseteq V_i$ all rows of $K_i$ equal a probability row $q_i$ with entries at most $\theta_i$. Start with any law on $V_r$. Let $\Delta_i$ be the law at level $i$ minus uniform, and fix a target $C_0$. Then
$$
 \sum_{x_0\in C_0}|\Delta_0(x_0)|
 \le\sum_{x_i\in C_i,\ 0\le i\le r}
 |\Delta_r(x_r)|\prod_{i=1}^r\left|K_i(x_i,x_{i-1})-q_i(x_{i-1})\right|.
$$
**CHECKED** this version keeps the difference before taking absolute values. The source uses $K_i(x_i,x_{i-1})+\theta_i$ as the majorant. The same formula holds for differences of any two initial laws pushed by the same stochastic kernels, without column constraints.

## Why it works

**CHECKED**. At every step $\Delta_i$ has total mass zero. Subtract $q_i$ from every row before estimating anything. Only exceptional rows remain, so the signed identity on each target is
$$
 \Delta_{i-1}(y)=\sum_{x\in C_i}\Delta_i(x)(K_i(x,y)-q_i(y)).
$$
Iterate. With the source majorant each term chooses either the original transition or a restart charged at $\theta_i$. Simply killing a chain when it hits a good row would miss the restart terms.

## Limits

Approximate row equality leaves an additive forcing $\sum_{x\notin C_i}\Delta_i(x)(K_i(x,y)-q_i(y))$ at each step. A small stationary exceptional probability need not suppress trajectories trapped there. This is a bound for signed propagation. A trace requires its own argument.

## Tried on

- Yang–Mills (2026-12-22) — **CHECKED** a separate four-slice criterion by hand, with scalar constants checked in Lean. Positivity allows one to charge the probability of four exceptional slices together plus a rank-one approximation error on the ordinary block. **CHECKED** the raw commutator split fails to save work when the disjoint-link mixing error is small. **ARGUED** open for other events. Reject a split if its one-slice probability exceeds $1/15$ or the ordinary block has a second normalized eigenvalue above $1/15$. No approximation estimate follows from the source.
- Mixing of Markov chains (2026-12-22) — **ARGUED**, untested for cutoff in chains with a common refresh distribution. A persistent exceptional communicating class kills a small path bound immediately.
