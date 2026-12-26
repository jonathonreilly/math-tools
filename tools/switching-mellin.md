---
name: Mellin threshold for switching memory kernels
does: Decide diffusive tightness of a signed memory walk from a zero test on the averaged kernel.
use_when: The recall profile scales with age and coefficients have Cesàro means but do not converge row by row.
kind: multiscale
field: Probability and Volterra operators
status: proved
checked: Codex checked the centered product, the half-plane boundary test and uniform sampling.
source: https://arxiv.org/pdf/2612.41078v1 pp. 4–7 and 32–38, Theorem 2.2, Lemma 4.4, (4.12)
found: 2026-12-26
---

## Statement

PROVED. Let $X_j\in\{-1,1\}$, with arbitrary first sign law and conditional means given the past $\sum_{k<j} C_{jk}X_k$ for $j\ge2$. Require $\sum_k|C_{jk}|\le1$, $C_{jk}=\sum_{h=1}^J a_j^h P^h_{jk}$ with finite $J$, bounded real coefficients of Cesàro means $a^h$, and deterministic probability rows on $k<j$. For each rule put $f^h_n(x)=nP^h_{n+1,\lceil nx\rceil}$ on $(0,1]$. Require for some $1<p<2<r<\infty$ uniformly bounded $L^p$ histogram norms, $\|uP^h\|_{\ell^r}\le C\|u\|_{\ell^r}$ for every finitely supported row $u$, and $N^{-1}\sum_{n\le N}\|f^h_n-f^h\|_1\to0$ for probability densities $f^h$.

Then $S_n/\sqrt n$ for $S_n=\sum_{j\le n}X_j$ is tight iff $M(z)=\int_0^1 x^{z-1}g(x)\,dx\ne1$ throughout $\Re z\ge1/2$, with $g=\sum_h a^h f^h$. In that case $S_{\lfloor nt\rfloor}/\sqrt n$ converges in law in Skorokhod $J_1$ on compact time intervals to $\int_0^t R(\log(t/x))\,dB_x$ for standard Brownian motion and the locally bounded solution $R(v)=1+\int_0^v g(e^{-u})R(v-u)\,du$.

## Why it works

PROVED. Embed cells in $L^2[1,\infty)$. Write $C=Q+D$ with $Q$ using the means and $D$ the centered multipliers times their sampling operators. The discretization lemma makes $Q-A$ compact for $Au(t)=\int_{1/t}^1 g(x)u(tx)\,dx$. The crucial cancellation is
\[
(I-C)(I+D)=I-A-(Q-A)-CD .
\]
CHECKED. Although $D$ can preserve size, each term of $CD$ sandwiches a centered multiplier $\phi$ between samplers. For interval densities away from zero the inner integral is over a subinterval of $[y,cy]$ with measure $\phi(u)du/u$. Integration by parts and $\int_1^x\phi=o(x)$ give uniform $o(1)$ for fixed $c$. This kills the tail in operator norm, leaving compact truncations. Log time gives kernel $e^{-v/2}g(e^{-v})$ and transform $M(z+1/2)$. CITED. Half-line Paley–Wiener, Fredholm and martingale limit results complete sufficiency.

PROVED. Tightness bounds normalized innovation row norms by some $K$ via removal of a density-zero low-variance set and Paley–Zygmund. Testing against $n^{-1/2}(t/n)^{z-1}$ on $[1,n+1)$ gives $1/|z|\le K|1-M(z)|/\sqrt{2\Re z-1}$. CHECKED. A boundary zero gives $O(\sqrt u)$ on the right after displacement $u>0$, impossible. Uniform sampling $g=a$ gives $M=a/z$ and variance $1/(1-2a)$ for $a<1/2$.

## Limits

The mean of the histogram errors is essential. Error of the mean can hide oscillations. Compact changes need injectivity for invertibility. No uniform inverse size follows from exclusion of roots alone. I did not replay the discretization estimates, probability limit arguments or critical regimes.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, untested. For a signed linearized blocking recursion, first check if centered scale dependence is actually sandwiched between two smoothing maps. A multiplier followed by an identity shift can preserve norm and defeats that compactness step. Even successful linear stability would need nonlinear and nonabelian control.
