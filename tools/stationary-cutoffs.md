---
name: Stationary path tightness by resolvent cutoffs
does: Turns uniform cutoff recovery and strong resolvent convergence into tightness of stationary reversible paths.
use_when: Energy controls the right spatial tests but their discrete generators blow up.
kind: local-to-global
field: Reversible Markov processes
status: proved
checked: CHECKED here by expanding the mixed energy, recomputing the maximal constant and conditioning on the selected index.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Random-Walks-on-Critical-FK-Ising-Maps-and-Liouville-Brownian-Motion-October-5-2026/fk-ising-walk-limit.pdf — §§3–4, especially §4 resolvent approximation and stopping-time increments
found: 2026-12-22
---

## Statement

**PROVED** (§4, abstracted from the sphere). Let $Y^n$ be finite continuous-time chains with generators $-G_n$, reversible with respect to their positive stationary starting probabilities $\pi_n$. Map the states by $z_n$ into a compact metric space $K$. For each $d>0$ take a finite open cover $O_i$ and functions $0\le f_i\le1$ vanishing on $O_i$, equal to one at points at distance at least $d$ from some point of $O_i$. Assume the following for each such $f$.

* Isometrically embed the discrete $L^2$ spaces and a limiting $L^2(K,\mu)$ in one Hilbert space. Let $G\ge0$ be self-adjoint there on the limiting space, with form $E(f)=\|G^{1/2}f\|^2<\infty$. Write $g_n=f\circ z_n$. Require strong convergence of $g_n$ to $f$ and of $u_n=\alpha(\alpha+G_n)^{-1}g_n$ to $u=\alpha(\alpha+G)^{-1}f$ for each fixed $\alpha>0$.
* There exist $w_n$ with $\|w_n-g_n\|_\infty\to0$ and $\limsup E_n(w_n)\le E(f)$ where $E_n(v)=\langle v,G_nv\rangle$.

Then $z_n(Y^n)$ is tight in the Skorokhod $J_1$ space on each bounded time interval. If the largest jump tends to zero in probability, all limits are continuous. Identification also needs finite-dimensional convergence.

## Why it works

**CHECKED.** $G_nu_n=\alpha(g_n-u_n)$ converges strongly. Expand the square of the form on $w_n-u_n$, putting the operator on $u_n$ in both mixed terms. The limsup of squared norm plus energy is at most
$\int (1+\lambda)(\lambda/(\alpha+\lambda))^2\,d\nu_f(\lambda)\to0$ as $\alpha\to\infty$, by the form-domain assumption.

For any $v$, the forward martingale and its time reversal have terminal second moments $2TE_n(v)$ each. Subtract their increments so the drifts cancel. With $a,b$ their absolute maxima one gets $\sup|v(Y^n_t)|\le |v(Y^n_0)|+a/2+b$ (first at countably many deterministic times, then by right continuity). Squaring costs $2|v_0|^2+a^2+4b^2$. Doob gives $2\|v\|_2^2+40TE_n(v)$ in expectation. Apply to $v=w_n-u_n$.

At stopping time $\tau$ choose the first covering set containing the position. Its cutoff starts at zero and detects displacement $\ge d$. For $\tau\le\sigma\le(\tau+s)\wedge T$, optional sampling on the selected index gives probability at most
$\alpha s+2\sum_i\mathbb E\sup_{t\le T}|g_{n,i}-u_{n,i}|(Y^n_t)$.
The drift costs only $\alpha s$ since the selection events partition the past and the Markov resolvent preserves $[0,1]$. Take limsup in $n$, then $s\downarrow0$, then $\alpha\uparrow\infty$. **CITED** Aldous tightness criterion.

## Limits

Stationarity enters twice. A rare starting vertex can invalidate the maximal estimate. Uniform approximation alone cannot replace the energy limsup. **CITED** the geometric and operator inputs from the spectral companion are separate obligations, not checked here in full.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed as a gap test.** A reversible auxiliary dynamics can have tight paths while its rates go to zero. Rescale any two-state chain by $1/n$. The limiting generator vanishes. The same issue separates sampler time from physical transfer time.
