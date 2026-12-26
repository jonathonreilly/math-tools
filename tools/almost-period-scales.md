---
name: Recovering a logarithm from almost-period sets
does: Obtain a logarithmic lower bound for Fourier projection leakage without smoothness or finite perimeter.
use_when: A translation deficit is subadditive on both sides of a Fourier pair.
kind: multiscale
field: Harmonic analysis and free fermions
status: proved
checked: Small-shift volume, dyadic summation and collapse alternative (Codex, by hand)
source: https://hexagonmath.org/2612.07838v1 §§2–4 Lemmas 2.1, 3.1 and (4.1)–(4.4)
found: 2026-12-26
---

## Statement

PROVED. For measurable $A,B\subset\mathbb R^d$ of finite positive Lebesgue measure, $d\ge1$, set $X=|A||B|/(2\pi)^d$. With $\widehat f(h)=\int e^{-ihx}f(x)\,dx$, $\phi_E(h)=|E\setminus(E+h)|$, put
$$V=(2\pi)^{-2d}\int|\widehat{1_B}(h)|^2\phi_A(h)\,dh.$$
This is the squared Hilbert–Schmidt norm of the cross-boundary block of the projection onto frequencies $B$. For $X\ge1$, $V\ge c_d X^{1-1/d}\log(2+X)$ for some $c_d>0$. For $X\le1$, $V\ge X/32$.

## Why it works

For $S_E(t)=\{\phi_E\le t\}$, integrated overlap bounds $|S_E(|E|/2)|\le2|E|$. Subadditivity gives $S_E(t/2)+S_E(t/2)\subset S_E(t)$, so even the dilation $2S_E(t/2)$ gives volume decay by $2^{-d}$ in Euclidean space. By Plancherel and $|\widehat f|\le\|f\|_1$, at least half the Fourier mass of $f$ misses $S_B(t)$ for $t=(|B|/4)\min(2,((2\pi)^d/(4m|B|))^{1/d})$, $m=\|f\|_1^2/\|f\|_2^2$.

Set $t_j=2^{-j-1}|A|$, $\sigma_j=|S_A(t_j)|$, $a_j=\sigma_j/\sigma_{j+1}$, $f=(1-\phi_A/t_j)_+$. Then $\|f\|_2^2\ge\sigma_j/(4a_j)$ and $m\le4a_j\sigma_j$. Its squared translation difference is at most $2\sigma_j\min(1,\phi_A(h)^2/t_j^2)$. Integrating this difference against $|\widehat{1_B}|^2$ gives $2\int|\widehat f|^2\phi_B$ by Plancherel. Thus for $j<N=\lceil\log_2 X/(2d)\rceil$ and $X\ge16$ the integral with weight $\min(t_j,\phi_A^2/t_j)$ in place of $\phi_A$ contributes at least $c_d X^{1-1/d}a_j^{-1-1/d}$ after normalization.

CHECKED. These weights sum to at most $4\phi_A$. The product of the $a_j$ telescopes. If $\sigma_N/\sigma_0\ge2^{-3dN}$, AM–GM retains order $N$ equal contributions. Otherwise $\sigma_N\le2|A|X^{-3/2}$ and $|\widehat{1_B}|\le |B|$ puts at most half the mass inside this final set. Outside it $V\ge X\,2^{-N-2}$, enough by itself. For bounded $X$ apply the half-mass argument directly to $f=1_A$ with $A,B$ exchanged.

## Limits

Only a dimension-dependent comparison for large $X$. No assertion of exact ball minimizers. I did not check the lattice version or the sharp asymptotic refinements.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested as an obstruction. Apply to a proposed sharp spatial and spectral truncation of a nearly free channel. A logarithmic leakage lower bound kills a uniformly small discarded-error claim if one first proves the Fourier model remains a lower bound after gauge projection. No such comparison is known here.
