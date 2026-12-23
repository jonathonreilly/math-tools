---
name: Tail contraction by restarting on a reinforced block
does: A large local time amplifies all conductances in a fixed block and converts qualitative transience into uniform polynomial tail bounds of every order.
use_when: At a stopping threshold the process restarts in its original class with larger coefficients, and a square-root average controls the next doubling probability.
kind: concentration
field: Random walks in random environments
status: proved
checked: Codex checked the clock change, the moment inequality giving 120 and the dyadic summation. The mixing law and its monotonicity are cited.
source: https://raw.githubusercontent.com/nitromannitol/Vertex-Reinforced-Walk-Homogenization/main/paper/vrjp.pdf §§1.2, 2.4, 3.1–3.4, especially (3.5)–(3.10), pp. 16–18
found: 2026-12-22
---

## Statement

PROVED. Let $d\ge3$ and let $\beta>0$ be in the transient phase of the continuous-time vertex-reinforced walk on $\mathbb Z^d$. Wire the exterior of a finite $U\supseteq K_R=[-R,R]^d\cap\mathbb Z^d$ to $\delta$, summing parallel weights. Each original edge has weight $\beta$. Start at 0 with $L_i=1+$ occupation time and jump rate $W_{ij}L_j$ from $i$ to $j$. Let $T_U=L_0$ at the first hit of $\delta$ and $F_U(a)=\Pr(T_U>a)$. For integer $R\ge1$, $a\ge2$, $N>0$,
\[
 F_U(2a)\le120\big(1-b_R+dR/\sqrt{\beta a}\big) F_U(a)+C_{d,R,N,\beta}a^{-N}.
\]
Here $b_R=\mathbb E\sqrt{|K_R|^{-1}\sum_{x\in K_R}\psi_x}\to1$. To define $\psi$, take the potential with Laplace transform, for finitely supported $s\ge0$,
\[
 \mathbb E e^{-s\cdot V}=\prod_i(1+2s_i)^{-1/2}
 \exp[-\beta\sum_{i\sim j}(\sqrt{(1+2s_i)(1+2s_j)}-1)]
\]
using unordered edges. On growing cubes solve $(\mathrm{diag}(V)-\beta\,\mathrm{Adj})\psi=0$ inside with exterior values one and take the martingale limit. For each $q>0$ there is an $R(q,d,\beta)$ such that $\sup_{U\supseteq K_R}\mathbb E T_U^q<\infty$.

## Why it works

PROVED. Stop when $L_0=a$ and freeze $\phi_i=L_i$. CHECKED $ds=dt/\phi_{\text{current}}$ makes $L_i/\phi_i$ start at one and grow at unit speed on visits. The new weights are $W_{ij}\phi_i\phi_j$. Except for probability $O(a^{-N})$, every site of $K_R$ has $\phi_i\ge\sqrt a$. Lemma 3.4 gets this by tracing the time-changed walk on $\{0,x\}$, using a Poisson sum of exponential excursions and bounding resistance along a path by Thomson's principle. Internal weights now exceed or equal $M=\beta a$.

CITED root change and the inverse Gaussian conditional law in §2. In the modified wired environment write $\xi=\psi_0$ for the finite rooted field. Given the potential away from 0, its mean is one, variance $1/\lambda$, fourth central moment $3/\lambda^2+15/\lambda^3$, and the annealed doubling probability is $\mathbb E e^{-\lambda}$. CHECKED conditionally
\[
 8(1-\mathbb E\sqrt{\xi})\ge(\mathbb E|\xi-1|)^2
 \ge 1/(3\lambda+15)\ge e^{-\lambda}/15
\]
by Cauchy–Schwarz, moment interpolation and $e^\lambda\ge1+\lambda$. Changing the root across an internal edge bounds $\mathbb E(\sqrt{\psi_i}-\sqrt{\psi_j})^2$ by $1/M$. Minkowski along paths and then across sites loses $dR/\sqrt M$. Monotonicity of the expected square root of the average under increasing weights and conditional Jensen leave at least $b_R$ before that loss. Transience supplies mean one and ergodic averaging. This proves the recurrence.

## Limits

CHECKED. Choose $R$ first, then $a_0$ so the coefficient is at most $2^{-q-2}$ for $a\ge a_0$. Take $N=q+1$. The recurrence for $a^{q+1}F_U(a)$ has multiplier at most $1/2$ and bounded additive error. Dyadic iteration and integration give the stated moment. The estimate is uniform in the box at fixed $\beta$. No uniform rate for $b_R\to1$ through a phase transition is supplied.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED try square-root affinities of opposite slice laws. The exact finite-volume reduction is in the accompanying coverage study. Kill the restart analogy unless conditioning actually strengthens the next block and a uniform average tends to one. A U(1) test is essential. Open.
- Anderson delocalization (2026-12-22) — ARGUED a candidate test for related random operators. Check positivity and the change of reference measure first. Generic oscillatory resolvents lack both, so a direct extension fails.
