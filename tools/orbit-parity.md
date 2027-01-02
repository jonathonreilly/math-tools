---
name: Two-frequency expansion for sparse signed orbits
does: Approximate a permutation multiplier to arbitrary polynomial precision using one product polynomial and its parity translate.
use_when: A fixed histogram is close to independent sampling but parity survives at the opposite corner.
kind: multiscale
field: Discrete harmonic analysis
status: proved
checked: Codex · rederived the collision estimate and the two-peak error bound by hand
source: https://hexagonmath.org/2612.09420v1 §§4–6, especially §5 centered moments and uniform approximation
found: 2026-12-29
---

## Statement

PROVED · Fix $1\le q<\infty$, integer $B\ge2$, fixed positive $c,C,C'$ and large dyadic $N\le n<2N$. Let $\rho=n/d\le 1/100$, $J=\lceil C'\log(2N)\rceil$. Give magnitude $j\ge1$ probability $p_j=2z^{j^q}/(1+2\sum_{h\ge1}z^{h^q})$ with $0<z<1$ chosen for mean $q$-energy $\rho$. Permute $m_j$ copies of $j\le J$ and zeros uniformly into $d$ slots, then choose independent fair signs. Assume $\sum m_j\le n$, $m_1\ge cn$ and $|m_j-dp_j|\le CN^{5/8}$.

Write $F(x)=\prod_i(1+\sum_{j\le J}x_j(\cos(j\theta_i)-1))$. On monomials of degree at most $d$, set $L(x^\alpha)=\prod_j(m_j)_{\underline{\alpha_j}}/(d)_{\underline{|\alpha|}}$ using falling factorials. Let $Q(\theta)$ be $L$ applied to the Taylor polynomial of $F$ at $(p_j)_{1\le j\le J}$ through degree $4B+8$. Uniformly in $\theta$, the characteristic function is
$$Q(\theta)+(-1)^{\sum j m_j}Q(\theta+\pi\mathbf1)+O_{q,B,c,C,C'}(N^{-B}).$$

## Why it works

CHECKED · The full polynomial gives the exact multiplier by sampling distinct slots. For degree $l\le\log^5(2N)$ expand centered indicators over distinct indices by signed permutations. A singleton cycle costs $CN^{5/8}$, a longer cycle at most $2n$ by summing one absolute factor. Dividing by $(d)_{\underline l}\rho^l\ge n^l/2$ leaves at most $2l!(C_1 N^{-3/8})^l$ for each centered moment in units of $\rho$. At $\nu=\rho\sum_i(1-\cos\theta_i)=O(\log N)$ the coefficient mass of degree $l$ in $F(p+\rho t)$ is at most $(C_2 J^3\nu)^l/l!$. Beyond the logarithmic range the rough moment bound $2^l$ suffices by the factorial.

Pair each one with a zero and randomize their order. In the half with mean cosine nonnegative at least a third of slots have cosine $\ge-1/2$. After removals a random partner still has this property with probability at least $1/4$, losing at least $(1-\cos\theta_i)/32$ on average. The symmetric mean inequality gives exponential decay in $\nu$. The parity shift handles the other half. Each fixed Taylor degree also decays away from zero by the untouched product factors, and the two distances sum to $2n$.

## Limits

Multiplier accuracy alone gives no small total variation error. PROVED · §6 uses forward differences at step $N^{-1/8}$ in the scaled variables to realize derivatives by probability kernels. I did not recheck the maximal interpolation or the separate dense argument. All-even support would introduce more peaks.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No direct use identified. Center parity is suggestive, but the conditional spin labels on adjacent plaquettes need not even be exchangeable. Reject this model at a single shared link if the admissible histograms depend on placement. Untested.
