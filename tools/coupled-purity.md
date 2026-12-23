---
name: Coupled purity bootstrap on a rectangle
does: Two high purities at one scale give a uniform gap on every larger even ring.
use_when: A single array of partition functions is a positive power sum in either direction.
kind: decay-and-gaps
field: Quantum spin chains
status: proved
checked: Codex checked the purity defect, both recursions and the interpolation by hand. The finite seed calculation was not replayed.
source: https://github.com/openai/math/blob/main/preprints/The-periodic-spin-one-Haldane-gap-September-24-2026/build/bootstrap.tex Proposition 4.4 via https://arxiv.org/html/2610.17090v1 §9.2.4
found: 2026-12-22
---

## Statement

**PROVED.** Let $H_L$ be nonscalar self-adjoint matrices for even $L\ge4$. For some real $a$ and each $b>0$ assume common real numbers $\lambda_i(b)$ with $\sum_i|\lambda_i(b)|^4<\infty$ and
\[
 Z_L(b)=\operatorname{Tr}\exp[-b(H_L+aLI)]=\sum_i|\lambda_i(b)|^L .
\]
Write $S(n,b)=Z_{2n}(b)/Z_n(b)^2$, $T(n,b)=Z_n(2b)/Z_n(b)^2$. Choose even $n_0\ge4$, $b_0>0$, $0<u_0<1/6$ and
\[
 C\ge G(u_0),\quad G(u)=\tfrac12[(1-u)^{-1}+(1-u)^{-2}+(1-u)^{-3}]^2,\quad
 r=Cu_0<1,\quad C(1-3u_0)>3 .
\]
If $S(n_0,b_0),T(2n_0,b_0)\ge1-u_0$, every even $L\ge n_0$ has simple ground state and gap $>\log(1/r)/b_0$. At $n=2^jn_0,b=2^jb_0$ both seed purities are at least $1-u_j$, $u_j=r^{2^j}/C$.

## Why it works

**CHECKED.** A probability vector $p$ of purity $P=\sum p_i^2\ge1-u$ becomes $p_i^2/P$ on doubling. Its defect is $2\sum_{i<k}p_i^2p_k^2/P^2\le f(u)=u^2/[2(1-u)^2]$ by squaring $\sum_{i<k}p_ip_k$. Both $S,T$ are purities. The identity
\[
 S(n,2b)=S(n,b)^2T(2n,b)/T(n,b)^2
\]
gives at least $(1-u)^3$. Square in space to bound the defect of $S(2n,2b)$ by $f(1-(1-u)^3)=G(u)u^2\le Cu^2\le u$. Now
$T(4n,b)=T(2n,b)^2S(2n,2b)/S(2n,b)^2\ge(1-u)^3$.
Square in time to complete the induction.

For $n\le L\le2n$, power norm monotonicity yields $Z_L(2b)\ge Z_{2n}(2b)^{L/(2n)}$ and $Z_L(b)\le Z_n(b)^{L/n}$. Thus $T(L,b)\ge[T(2n,b)S(n,b)^2]^{L/(2n)}\ge1-3u_j$. The maximal temporal probability is at least the purity. The next probability divided by it is at most $3u_j/(1-3u_j)<r^{2^j}$. Take logarithms.

## Limits

The same spatial spectrum must serve all lengths at fixed $b$. An unrelated spectral representation at each size gives no interpolation. The absolute values are justified by even powers. Neither finite seed follows from log convexity. Additional spatial dimensions require their own rectangle comparisons.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, open upstream.** This is useful for checking the direction of the rectangular bootstrap. The team's S12 already addresses propagation. Try producing both initial purities at bounded physical scale. A proof using only positivity and valid unchanged on a gapless abelian control cannot produce such seeds.
