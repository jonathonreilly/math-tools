---
name: Failure of uniform postselection mixing with stretched tails
does: Quantify how many rare boundary constraints can amplify tiny long-range flip amplitudes into maximal conditional influence.
use_when: A proposed mixing estimate divides by a rare marginal or takes a supremum over arbitrarily large supports.
kind: counterexample
field: Quantum statistical mechanics
status: proved
checked: Codex checked the spacings, the first-flip and missed-interval costs and both limiting obstructions. The return-rate theorem is taken from the paper.
source: https://arxiv.org/pdf/2612.37553v1 Main result 3, p. 5 and Appendix B, pp. 17–28, B.1–B.6, especially (B3), (B15)–(B17)
found: 2026-12-31
---

## Statement

PROVED. On a finite integer interval $V$ with open ends, take site basis $0,1,b,f$, basis projectors $\Pi^\alpha$, and $X=|0\rangle\langle1|+|1\rangle\langle0|$. Use $0<\gamma<1$, $J_k=e^{-k^\gamma}$ and
$$H_V=-\sum_{i<j\in V}\big(J_{j-i}\Pi_i^1X_j+e^{i-j}X_i\Pi_j^f\big).$$
Write $\omega_V$ for the Gibbs state at inverse temperature $\beta>0$. The threshold is specified by the return weights of $n$ working spins with a fixed occupied source immediately to their left,
$$R_n(t)=\langle0^n|e^{tK_n}|0^n\rangle,\qquad
K_n=\sum_{j=1}^n\left(J_j I+\sum_{1\le i<j}J_{j-i}\Pi_i^1\right)X_j.$$
PROVED in B.3–B.5. The continuous rate $p(t)=\lim n^{-1}\log R_n(t)$ crosses 4 once. Require $p(\beta)>4$ for the conditional upper bound below.

For integer $r\ge1$, put $m=\lceil e^{3r}\rceil$, $d_1=2^{\lceil\log_2(8(r+1))\rceil}$ and **$d_{j+1}=2^{d_j}$**. Set
$$A=[-r-d_{m+1},-r],\quad C=[0,r-1],\quad I_j=[-r-2d_j,-r-d_j-2],\quad 1\le j\le m.$$
Let $P$ select zeros on $\bigcup I_j$ and blanks $b$ on the rest of $A$. Let $Q$ exclude blanks on $C$. For every $V\supset A\cup C$, with $\delta=\tfrac14\exp[-2\beta\sum_{k\ge1}(J_k+e^{-k})]$,
$$\omega_V(P)\ge\delta^{|A|},\qquad \delta^r\le\omega_V(Q)\le(1-\delta)^r.$$
For sufficiently large $r$ and some $c=c(\beta,\gamma)>0$, uniformly in $V$,
$$1-\omega_V(Q\mid P)\le r\left[e^{-(m-1)(1-e^{-1})e^{-2r}}+m e^{-c d_2}\right].$$
Here $\omega_V(Q\mid P)=\omega_V(PQ)/\omega_V(P)$. In the limiting state $\omega$, at any fixed minimum separation, the supremum of $|\omega(EF)/\omega(E)-\omega(F)|$ over positive $E$ of positive mean and contractions $F$ on separated finite intervals is two. Restricting $F$ to positive contractions of positive mean and dividing this expression by $\omega(F)$ gives infinite supremum.

## Why it works

PROVED. Deleting one site costs at most $2\sum_k(J_k+e^{-k})$ in operator norm. On the blank sector it costs zero. Comparing partition functions after each blank exclusion gives the equilibrium upper bound. The lower bounds follow by retaining the prescribed basis vector and using convexity of the exponential on its diagonal matrix elements.

CHECKED. Pair time-ordered return paths for the weights $W_b,W_f$ of $P$ with site $x\in C$ blank or emitting. All weights are nonnegative. Replacing $b$ by $f$ adds $e^{i-x}$ to the amplitude of a flip at $i<x$. At the first flip of $I_j$ other occupied sources on the left are at least $D_j=2^{d_j}-2d_j$ away. Their total contribution is at most $\sum_{k\ge D_j}J_k\le e^{-2d_j}\le e^{i+r}$ for large $r$. Summing possible emitters to the right gives a total amplitude including both contributions at most $e^{i+r}/(1-e^{-1})$. The blank-to-emitter ratio thus loses at least $(1-e^{-1})e^{-2r}$ at each first flip.

Let $M_j$ be emitter weight missing $I_j$ entirely. For $2\le j\le m$, insert one flip of its left endpoint in each of two time strips of length $u=(\beta-t)/2$, choosing $t<\beta$ with $p(t)>4$. Hold that endpoint occupied in between. Keeping just this nonnegative subset, with all other cross terms dropped, gives
$$W_f\ge M_j u^2 e^{-2r-4d_j-2x}R_{d_j-2}(t).$$
Choose $4+2c<p(t)$. Since $r/d_2\to0$, the gain is at least $e^{cd_j}$ for large $r$. Omit $I_1$ because its size may fail this test. Union bound over missed intervals and then over $x$. The conditional error decays at least as fast as $\exp(-c' e^r)$ for some $c'>0$. Use $2Q-I$ for the absolute obstruction and $Q$ for the relative one.

## Limits

The support contains an exponential tower. This gives no obstruction at a fixed support size or for finite range. The rate condition is sufficient here. The transition for a specific placement can change when the intervals move (B.7). I did not independently prove existence of the rate or of the infinite-volume state.

## Tried on

- Yang–Mills (2026-12-31). ARGUED. The generic inference from small tails to uniform conditioning fails. Before taking a worst exterior, ask whether a boundary reading with this amplification could fit in the allowed support and whether division by its probability is actually needed. The Wilson action is finite range. No Wilson counterexample follows. An averaged test such as [moving-slab-probe](moving-slab-probe.md) avoids this particular supremum.
