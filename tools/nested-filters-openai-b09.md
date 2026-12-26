---
name: Adaptive rank selection on nested subsystems
does: Turn a small optimized product norm into orthogonal low-rank alternatives at different cuts.
use_when: A common truncation radius is costly but inverse filters can be optimized over nested supports.
kind: construction
field: Tensor networks
status: proved
checked: Codex checked stationarity including the zero eigenvalues and the ordered inverse expansion. The gap-based norm growth estimate was not verified.
source: OpenAI math, [§4, variational filters](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-PEPS-approximation-of-gapped-square-grid-ground-states-September-24-2026/build/sections/03-patches.tex#L24-L207), [§4, ordered expansion](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-PEPS-approximation-of-gapped-square-grid-ground-states-September-24-2026/build/sections/03-patches.tex#L470-L604)
found: 2026-12-22
---

## Statement

**PROVED · Finite-dimensional core.** On a finite tensor product take a unit $\Omega$, nested sets $X_1\subseteq\cdots\subseteq X_m$, $a_j>0,\ \sum a_j=\kappa,\ 0<b\le1$. Minimize $N=\|L_m\cdots L_1\Omega\|$ over density matrices $x_j$ on $X_j$, where $L_j=(x_j+bI)^{-a_j/2}$ acts trivially outside. At any minimizer let $\phi=L_m\cdots L_1\Omega/N$ and $\rho_j$ be its marginal on $X_j$. Then $[x_j,\rho_j]=0$ and for some $0<\lambda_j\le1$,
$$
 x_j+bI=\max(\rho_j/\lambda_j,bI)
$$
by spectral calculus. There is a projection $P$ which is the sum of mutually orthogonal projections of the form $|v\rangle\langle v|_{X_j}\otimes I_{X_j^c}$, at most $m/b$ summands in total, with
$$
 \|(I-P)\Omega\|\le N(2b)^{\kappa/2}.
$$

## Why it works

**CHECKED.** Existence follows from compactness. Descend in $j$. Vary $x_j$ unitarily with anti-Hermitian generator $B$. In the derivative of the log norm, larger filter conjugations drop out by cyclicity against their commuting marginals. Thus $\Re\operatorname{Tr}L_j^{-1}\rho_jL_jB=0$ for every $B$. This says $L_j^{-1}\rho_jL_j$ is Hermitian, giving commutation. A diagonal probability transfer equalizes $p_i/(x_i+b)$ at positive $x_i$ and bounds $p_i/b$ above by the same value at zero. Summing gives $\lambda_j\le1$.

Write $L_j^{-1}=H_j+T_j$ by splitting $x_j$ at $b$. The upper piece has inside rank $\le1/b$, while $\|T_j\|\le(2b)^{a_j/2}$. Expand $L_1^{-1}\cdots L_m^{-1}$ at the first $H_j$ from the left. All preceding factors act inside $X_j$, preserving its rank bound. The all-tail term gives the error. Orthogonalize in increasing radius by projecting each new inside range off the earlier span extended to that radius.

## Limits

**CHECKED.** Intersecting with the orthogonal complement can lose directions. The bound counts inside vectors. Tensoring by exterior identities can multiply their rank. **PROVED** in the paper for logarithmic patches is a bound on $N$ using the global gap and a **CITED** area law. Without a norm bound the conclusion can be vacuous.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Test on a gauge-invariant truncation of nested boundary patches. The first veto is growth of $N b^{\kappa/2}$ that does not decrease uniformly in the representation cutoff. Even a good ground-state truncation leaves the thermal trace open.
- **ARGUED · Efficient ground-state tensor representations in three dimensions (2026-12-22), open.** Compare the area of the junction with the log of the permitted rank.
