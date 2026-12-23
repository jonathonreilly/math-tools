---
name: A short prediction list from triangular constraints
does: Guarantee that at least one withheld symbol lies in a short list determined by the other symbols.
use_when: A record has a short description and there are spare symbols of arbitrary quality.
kind: counting
field: Learning theory and complexity
status: proved
checked: Codex by hand, verified the first feasible index and the negative off-diagonal term
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000156-ma-not-fixed-polynomial-size/tex/prediction.tex#L5-L55 (Prediction lemma)
found: 2026-12-22
---

## Statement

PROVED. Let $\Sigma$ be finite nonempty, $S\ge1$, $u=\Gamma(\tau^*)$ for a map $\Gamma:\{0,1\}^S\to\Sigma^{S+1}$, and $v\in\Sigma^S$ arbitrary. Let $G:\Sigma\to\mathbb F_2^S$ have all nontrivial parity means at most $\beta$ in absolute value under uniform input. Define
$$l_{j,a}(\tau)=\tau_j+\sum_{t<j}G(a)_t\tau_t,\quad
A_j=\{\tau:\Gamma_i(\tau)=u_i\ (0\le i<j),\ l_{i,v_i}(\tau)=0\ (j<i\le S)\}.$$
Put $P_j=\Gamma_j(A_j)$ for $0\le j\le S$ and $Q_j=\{a:l_{j,a}=1\text{ on }A_j\}$ for $1\le j\le S$. For every integer $\theta\ge1$, some $u_j\in P_j$ with $|P_j|\le\theta$, or some $v_j\in Q_j$ with $|Q_j|\le(\beta+1/\theta)|\Sigma|$.

## Why it works

CHECKED. Choose the first $j$ with $u_j\in P_j$, guaranteed by $\tau^*$ at $S$. If its list is too big, $j>0$ by triangularity. Infeasibility one step earlier says exactly $v_j\in Q_j$. The mean over $A_j$ of $(-1)^{l_{j,a}}$ is then $-1$ on $Q_j$. In its second moment over $a$, distinct candidates differing before $j$ contribute at most $\beta$. If their earlier bits agree they must differ at $j$ because later bits are forced, so they contribute $-1$. Diagonal mass is $1/|A_j|$.

## Limits

The good index depends on the record. List definition is not an efficient enumeration procedure. I did not verify the oracle learner, class separation or reported Lean proofs.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. There is no known short exact description of all boundary configurations at the required precision.
- Uniform circuit lower bounds (2026-12-22) — ARGUED, open. Test whether a self-reduction can supply spare symbols and list recovery without nonuniform choices.
