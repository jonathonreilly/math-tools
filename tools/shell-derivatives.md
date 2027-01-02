---
name: Differentiating real-axis locality on shrinking complex discs
does: Preserve a tunable fraction of a small real-axis bound in high derivatives despite large complex growth.
use_when: Real dynamics is unitary or contractive but analytic continuation costs the volume of a growing shell.
kind: multiscale
field: Quantum many-body dynamics
status: proved
checked: Codex checked harmonic measure, shell radius and an optimized radius alternative. Full dressing induction not replayed.
source: https://arxiv.org/pdf/2612.35653v1 Lemmas 3.1 and 3.3 pp. 8–10, Lemmas 5.1–5.2 p. 19, Theorem 2.3
found: 2026-12-26
---

## Statement

PROVED mechanism. Let a Banach-valued $f$ be holomorphic near $|z-s|\le\eta$, $s$ real, with norm at most $0<m\le M$ on the real diameter and at most $M$ on the circumference. For $0<r<1$ and integer $j\ge0$,
$$\|f^{(j)}(s)\|\le j!(r\eta)^{-j}m^{1-\alpha}M^\alpha,\qquad \alpha=4\arctan(r)/\pi.$$
At $r=1/2$, $1-\alpha>1/3$.

PROVED application. For nested finite regions $Z'\subset Z$ containing the support of $A$, let $H_U$ on $U=Z',Z$ be self-adjoint on the real axis and analytic on $|z-s|<\rho$, with norm bounded there by $J|Z|$. Write $f(z)=e^{itH_Z(z)}Ae^{-itH_Z(z)}-e^{itH_{Z'}(z)}Ae^{-itH_{Z'}(z)}$ with the usual identity extension. Suppose $\|f\|\le e_n(t)\|A\|$ on the real diameter below, $0<e_n(t)\le2$. Take
$$\eta=\rho/(4\max(1,J|Z|(1+|t|))).$$
Then $\|f^{(j)}(s)\|\le4j!(2/\eta)^j e_n(t)^{1/3}\|A\|$. For a shell of radius $n$ the paper uses a CITED Lieb–Robinson estimate plus Duhamel to take $e_n=\min(2,C|Z||t|e^{\mu(v|t|-n)})$ for $n\ge1$. Zero follows by continuity.

## Why it works

CHECKED. Cauchy on discs of radius $\rho/2$ bounds the Hamiltonian derivative by $2J|Z|/\rho$. Comparing each exponential with its unitary real-axis evolution costs at most $\exp(2J|Z||t||\Im z|/\rho)$, hence $M=2e\|A\|$ for the difference. Map the rescaled upper half disc by $(1+z)/(1-z)$ to the quadrant. On the inner semicircle the argument is at most $2\arctan r$. The two-constants principle on each half, applied to norm-one scalar functionals, then Cauchy give the result. The paper's factor 4 uses $(2e)^{2/3}<4$.

CHECKED refinement. For $j>0$, $L=\log(M/m)>0$, take $r=\min(1/2,\pi j/(4L))$. Since $\arctan r\le r$, the price above $m$ is at most $j![e\max(2,4L/(\pi j))/\eta]^j$. This avoids sacrificing a fixed fraction of a very large decay exponent at low derivative orders.

## Limits

PROVED in the source with additional hypotheses. The superadiabatic theorem needs a uniform spectral gap and analytic exponentially summable interactions on a polynomial-growth lattice. With stretch exponents $0<a<b<1$, its cost per order scales as $N^{3p}$, $p=(d+1)/b+2d/a$. Truncating at $N$ of order $\epsilon^{-1/(3p)}$ beats the polynomial light-cone loss. Do not infer the gap from that theorem. The diameter estimate above needs no gap.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, open as an auxiliary step. If a Wilson block subtraction has small real errors on a coupling interval, apply this bound **after** removing the common extensive term. Test the first derivative's radius against block volume as the cutoff shrinks. Zeros of either partition function in the proposed disc, or a nonsummable volume price, kill the design. Free-energy analyticity and real smallness are separate open inputs.
