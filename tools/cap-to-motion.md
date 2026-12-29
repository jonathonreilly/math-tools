---
name: Transfer between narrow planar caps and moving line detectors
does: Relate subquadratic frequency cutoffs for periodic planar observation to unrestricted moving observation in one dimension.
use_when: A static thin-shell quasimode can be interpreted as a paraxial evolution with a very long longitudinal coordinate.
kind: comparison
field: Dispersive control
status: proved
checked: CHECKED by Codex by expanding the demodulated residual, checking the Duhamel loss and the period ratio.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/strips.pdf Theorems 1–2 and Proposition 3, pp. 1–2, §§4.1–4.2, pp. 7–8
found: 2026-12-28
---

## Statement

PROVED. Let $P(F)$ mean the following for $F:[1,\infty)\to[0,\infty)$. For each $0<\eta\le1$ there are $T_0,c>0$ so for all $T\ge T_0$, integers $N\ge1$ and measurable static $N\mathbb Z^2$-periodic masks occupying fraction at least $\eta$ in every integer unit cell, every unit $L^2$ wave on the plane supported in Fourier space on $|p|\ge F(M)$, $M=\max(1,N/T)$, has $T^{-1}\int_0^T\|1_A e^{it\Delta}f\|_2^2dt\ge c$. Let $L$ denote the analogous uniform statement on the line without frequency cutoff for arbitrary measurable moving masks covering fraction $\eta$ of every interval of length $\ell$ in almost every slice, with constants allowed to depend on $\ell>0,\eta$.
 
For any $c_0>0$, $P(c_0 M^2)$ holds. For $F=o(M^2)$, $P(F)\Rightarrow L$. If also $F\ge c_0 M^{4/3}$ eventually, the converse holds.

## Why it works

The paper reduces a failed estimate above the lower cutoff to invisible sums on shells $||p|^2-R^2|=o(1)$ in caps of radius $O(\max(1,M^2/R))=O(\sqrt R)$. Further fixed-ratio disk selection and a diagonal limit give $o(\sqrt R)$. Pass to broad envelopes on the plane, rotate to longitudinal coordinate $a$ and demodulate by $e^{iRa}$. The residual reduces to $2RD_a+D_z^2$ up to $o(1)$ because $|p_a-R|=o(1)$. Average the detector a fixed distance along $a$ using that derivative bound, then threshold to get thick transverse slices. Set $t=a/(2R)$. CHECKED if the resulting space-time residual has norm $\epsilon$, integrated squared Duhamel error over sliding windows averaged up to duration $S$ is at most $S^2\epsilon^2/3$ by translation invariance and Cauchy–Schwarz. Take $S\to\infty$ slowly.
 
Conversely take a failing smooth line trial of duration $L_0\to\infty$, taper in time and space to $g$, and wind $e^{iRa}g(a/(2R),z)$ on a square torus in direction $(Q,1)/s$, $s=\sqrt{Q^2+1}$. Take $N=\lceil H_0s\rceil$, $P=Ns$, $H=N/s$, $R=P/(10L_0)$, $T=\sqrt{L_0}$. Fix $H_0$ large for the support first. CHECKED the demodulated Laplacian plus $R^2$ leaves $(i\partial_t+\partial_z^2)g+(4R^2)^{-1}g_{tt}$ and $R/M^2=1/(10H)$. Choose $Q$ last so $F(M)<R/2$. Cutting to energy half-width $L_0^{-3/4}$ costs vanishing mass and phase error.

## Limits

The source's cap reduction requires quantitative separation of short integer shifts and transverse period replacement. I did not rederive that whole reduction. No implication here settles $L$, or removes the low-frequency range.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. The transfer uses the free quadratic dispersion and changing the period after the trial.
- Planar Schrödinger observation (2026-12-28) — PROVED a reduction for the indicated frequency range. Even a logarithmic saving over the quadratic cutoff would imply $L$.
