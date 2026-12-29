---
name: Two-time test for changing packet density
does: Turn tight logarithmic density increments along energy-weighted rays into uniform observation under a diffuseness hypothesis.
use_when: No single overlap scale fits each whole ray but short time blocks have comparable typical densities.
kind: concentration
field: Dispersive control
status: proved
checked: CHECKED by Codex on the conditional median equivalence and the short-gap scale sum.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/stairs.pdf §§1 and 3–5, Theorem 1, pp. 1–2 and 3–8
found: 2026-12-28
---

## Statement

PROVED. On $[0,1]\times\mathbb R$ take a sequence $u=e^{it\partial_x^2}f$ with unit $L^2$ data of compact Fourier support, varying freely. Take a fixed smooth nonnegative partition $\sum_{k\in\mathbb Z}\psi(\xi-k)=1$, $\operatorname{supp}\psi\subset(-1,1)$. Set $u_k=\psi(D_x-k)u$, $p_k=(1+y^2)^{-10}*|u_k(0)|^2$, $D_k(t,x)=p_k(x-2kt)$ and $D=\sum D_k$. Sample $(k,t,x)$ proportionally to $D_k\,dt\,dx$ with counting measure in $k$. Divide time into $M\ge1$ equal blocks and pick $s$ uniformly in the block of $t$. Suppose
\[
 \log\frac{D(t,x)}{D(s,x+2k(s-t))}
\]
is tight along the sequence. If $M$ is unbounded require also $M\log(2M)D_k/D\to0$ in this sampling probability. Then for any measurable moving sets occupying at least fraction $\eta>0$ of every interval of fixed length $\ell>0$ at almost every time, the observed space-time squared norm has strictly positive lower limit.

## Why it works

CHECKED given $k$, $x-2kt$ and the block, the two times are independent uniform draws. If a log density differs from its conditional median by more than $b$, the other sample is on the opposite side with probability at least half. Conversely twice the median tail at $b$ bounds the difference tail at $2b$. Thus a predictable scale exists without constructing one.
 
The source propagates small observation in cones, stops a shifted tree separately on each level $\lambda\le D<2\lambda$, then smooths block labels along moving frames. The extra Fourier overlap at dyadic gap $m<M$ costs $M/m$. CHECKED the $O(m)$ choices with selected packet density $\le\epsilon\lambda/(M\log(2M))$ cost $O(\epsilon\lambda/\log(2M))$ per gap scale, summable over these levels. Fixed $M$ uses the paper's necessity $D_k/D\to0$ for invisible waves. CITED spatial $L^1$ sampling finishes.

## Limits

Failure of tightness is inconclusive. Constants are qualitative and the diffuseness rate is sufficient only. I did not verify all selector convolution estimates.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Wilson paths lack this free transport and the signed near-frequency sampling bound.
- Arbitrary moving thick detectors (2026-12-28) — ARGUED look for data with non-tight increments at every admissible subdivision. One block alone is insufficient by the paper’s branching example.
