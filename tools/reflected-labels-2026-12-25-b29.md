---
name: Matching and persistent labels from reflected entropy
does: Recover a common tail partition from independently fitted two-step classifiers.
use_when: Near-maximal shared information may be carried by different labels at consecutive steps.
kind: rigidity
field: Markov chains and information theory
status: proved
checked: CHECKED by Codex in nats on matching, subspace losses and the rare-label product
source: https://hexagonmath.org/2612.07446v1 §§1–4, recovery theorem and matching lemma
found: 2026-12-28
---

## Statement

PROVED. For a $q\times q$ joint probability table $p$, $q\ge2$, let $B_{ab}=\sqrt{p_{ab}}$, $x,y$ its row and column marginals (of $p$), $\lambda$ the eigenvalues of $BB^*$, $\alpha$ the smallest marginal mass, $e=1-\max_\pi\sum_a p_{a,\pi(a)}$. With entropy in nats,
\[
 \Delta=H(x)+H(y)-2H(\lambda)\ge0,\qquad e\le2q^3\Delta,\qquad \Delta\le8e/\alpha\quad(\alpha>0).
\]
For a possibly time-dependent Markov chain on finite sets with given marginals, let $T_i f=E[f(X_i)\mid X_{i+1}]$ between their $L^2$ spaces. Assume $s_{q+1}(T_i)\le\rho<1$ eventually, counting constants. Minimize $\Delta/\alpha$ over deterministic $q$-label maps of $X_i,X_{i+2}$ with positive masses, using 1 for no candidates. The minima are summable iff the future tail consists of exactly $q$ positive atoms. Any summable family of such fits can be relabeled to agree eventually almost surely, with summable mismatch probabilities.

## Why it works

Diagonalizing two rows of $G=BB^*$ gives $H(x)-H(\lambda)\ge G_{ab}^2/(x_a+x_b)$ by convexity of $t\ln t-t^2/(2(x_a+x_b))$ on the block range. Edges heavier than $2q\Delta$ form a matching. Otherwise a heaviest edge $M$ in a nontrivial component touches an edge $v$ there, giving $\Delta\ge Mv/(2qM)$ using rows or columns. Conversely, after matching, deleting off-diagonal entries of $B$ costs $e$ in squared Frobenius norm, hence at most $4e$ for the Gram off-diagonal sum. Use $\log t\le t-1$ with weights $1/x_a$ and repeat on columns.

Normalize each first classifier's indicators into isometry $U_i$. The second predicts them with total squared loss at most $b_i=2e_i/\alpha_i$. Both $T_i U_i$ and $U_{i+1}$ lie close to the top $q$ right directions of $T_{i+1}$, giving
\[
 L_i=q-\|U_{i+1}^*T_i U_i\|_F^2
 \le b_i+2(b_i+b_{i+1})/(1-\rho^2).
\]
For each old label the mean reverse conditional probability under its forward choices is at least $1-L_i$. If $L_i<1/2$, choosing such a reverse match is injective. Wrong choices have reverse probability at most $L_i$, so conditional mismatch is at most $2L_i$. Positive limiting masses follow from $\prod(1-2L_i)>0$ on a late tail. Extra orthogonal tail directions would be predicted arbitrarily well, violating the singular bound.

Conversely the posterior vector $M_i$ of the atoms is a martingale with finite squared increment sum. Its columns span asymptotically the top space by the gap and nonsingular limiting Gram matrix. The cutoff $(3/4-\max M_i)_+$ has vanishing support, so its projection there is little-oh of its norm. Its squared norm is therefore charged to the squared increments by the gap. Times with maximum at most $2/3$ are summable in probability, and all other changes of maximizer cost a jump of at least $1/3$. Use those maximizers as classifiers.

## Limits

CHECKED the matching constants and forward alignment, including the factor $1/\alpha$. The posterior argument uses the Markov property before identifying a martingale. Arbitrary fitted labels need not be Markov. I did not check the modular interpretation. The source uses bits, so its natural-unit deficit is the bit deficit times $\ln 2$.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open diagnostic. For successive physical slabs test two-step coarse labels on one consistent path law. A periodic trace alone need not give that Markov chain. Reject if the $(q+1)$st singular value approaches one, or if discretizing a slice loses the Markov property. Phase recovery alone does not bound excitations within a phase.
