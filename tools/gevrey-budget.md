---
name: One Gevrey radius for a whole Galerkin family
does: Choose a Fourier weight from initial energy and time that bounds every truncation of the cubic defocusing wave.
use_when: A weighted nonlinear energy almost cancels and the remaining multiplier loses at most one derivative.
kind: bound
field: Nonlinear PDEs
status: proved
checked: CHECKED here, the cubic commutator and reciprocal-energy constants
source: https://arxiv.org/pdf/2612.36466 §2.1, equations (5)–(10), pp. 8–9
found: 2026-12-27
---

## Statement

PROVED. Use normalized measure on the $2\pi$ circle. Let $W_\sigma$ multiply Fourier mode $k$ by $e^{\sigma |k|^{1/q}}$ for fixed integer $q\ge1$. For real data assume $\|(W_{\sigma_0}f,W_{\sigma_0}g)\|_{H^1\times L^2}\le A$ with $A>0$, $0<\sigma_0\le1$. On any $[0,T]$ take $E_*=A^2+A^4$ and $\sigma=\min(\sigma_0,1/[96E_*(1+T)])$. For $P_N$ the projection onto $|k|\le N$, solve
$$u_{tt}-u_{xx}+u+P_N(u^3)=0,\quad (u,u_t)|_0=(P_N f,P_N g).$$
Uniformly in $N$ and time the weighted pair at $\sigma$ has norm at most $2A(1+A)$.

## Why it works

CHECKED. Write $U=W_\sigma u$, $a=1/q$. The multiplier in $U^3-W_\sigma(u^3)$ is $1-\exp[-\sigma(\sum |k_i|^a-|\sum k_i|^a)]$. Bound it between 0 and $\sigma\sum|k_i|^a$. Place the differentiated factor in Fourier $\ell^2$ and the others in $\ell^1$, each at cost $2\|U\|_{H^1}$ since $\sum (1+k^2)^{-1}<4$. The defect is at most $12\sigma\|U\|_{H^1}^3$ in $L^2$. For energy $E=(\|U_t\|_2^2+\|U\|_{H^1}^2)/2+\|U\|_4^4/4$ the projection disappears against $U_t$, so $E'\le48\sigma E^2$. Initially $E\le E_*$, hence $E\le2E_*$ by reciprocal comparison.

## Limits

One dimension supplies the cheap Fourier summability. The sign of the quartic term matters. This is the uniform energy estimate only. I did not verify the full Taylor solver or oracle complexity.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. In four dimensions $H^1$ fails to control Fourier $\ell^1$ and the Euclidean measure is not a classical wave solution.
