---
name: Quantitative relays from a near-certain box crossing
does: Turn a finite near-one crossing into percolation at a smaller parameter and read off the cost in scales.
use_when: A qualitative contradiction uses only one large starting box and fresh seeds across a boundary.
kind: multiscale
field: Bernoulli percolation
status: proved
checked: Four extension costs, conditioning order and site separation by hand (Codex)
source: https://hexagonmath.org/2612.08045v1 §§2–3 and 5, Proposition 2.1, Lemma 3.5, Appendix B
found: 2026-12-26
---

## Statement

PROVED using a CITED connection comparison. In independent nearest-neighbor bond or site percolation on $\mathbb Z^d$, $d\ge3$, write $\Lambda_m=[-m,m]^d\cap\mathbb Z^d$ and $M$ for the number of internal bits, respectively $2md(2m+1)^{d-1}$ or $(2m+1)^d$. Take $0<p<1$, integers $m,K,R,r\ge1$, and $f,\delta,\eta,\tau,\gamma\in(0,1)$ satisfying
\[
 f<1/2,\quad \sum_{n\ge1}2n\,3^n(2f)^{n/7}<1,\quad
 \delta+4(d+10)\eta/\delta<f,\quad
 \tau<\eta/4,\quad \gamma<\delta,\quad 2\gamma/\tau<\eta/4.
\]
Set $\rho=(p/2)^{M+1}$, $L=K(8m+5)^d$, $\alpha=(1-p)^L$. Require
\[
 4/(K\rho)<\eta/4,\quad R>m,\quad
 1/[\alpha(R-m)]<\eta/4,\quad 2r>(d+10)R+1 .
\]
If $\Pr_p(\Lambda_m\leftrightarrow\partial\Lambda_{10r}\text{ inside }\Lambda_{10r})>1-(\gamma/2)^{d2^d}$ then there is positive probability of an infinite origin cluster for some parameter in $(p/2,p)$.

## Why it works

PROVED. Positive association of decreasing failures on the $d2^d$ face orthants gives failure below $\gamma/2$ for each. Finite-event continuity permits lowering $p$ to $q$ with failure below $\gamma$ at radii $2r,2r+1,10r$. CHECKED extension. Among $R-m$ nested layers choose one where reaching the inner target with fewer than $L$ entrances costs at most $1/[\alpha(R-m)]$. Closing a nonempty small entrance set costs at least $\alpha$ and the closure events exclude each other. From the exterior pick $K$ spaced candidates. Fresh all-open boxes and entry bonds give independent successes of common probability $c\ge\rho$. Having fewer than $Kc/2$ successes costs at most $4/(K\rho)$. A success whose conditional probability to hit the next target is at most $1-\tau$ costs at most $c\gamma/\tau$ by association and Markov. Hence $Kc/2$ poor successes cost at most $2\gamma/\tau$.

Now condition on the interior bits alone. The set of good relays is fixed. CITED failure comparison charges at most $\tau$ to reaching some such relay but missing the target. PROVED. The extension error is below $\eta$. At most $d+10$ extensions link adjacent coarse cubes. A queue retains a conditional success probability above $1-\delta$ and charges at most $\delta+4(d+10)\eta/\delta$ to a bad step. The series excludes a surrounding bad contour with positive probability.

## Limits

At $p_c$ iterate the contrapositive on disjoint annuli. The next inner radius is $10r$ for bonds, $10r+1$ for sites. The seed and closure penalties make the radius doubly exponential in $m^d$ with fixed budgets. The number of factors to radius $N$ is only of order $\log^*N$. I did not verify the external gluing theorem, all relay geometry or the paper's numerical tables.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use as a gap estimate. A uniformly fresh conditional comparison would have to survive gauge constraints. Even this Bernoulli rate is too slow for a fixed physical mass. Test the cost of opening an entire microscopic block first.
- Critical one-arm decay in three dimensions (2026-12-26) — ARGUED. Try a seed of polynomial cost and a different layer selection simultaneously. Keeping either exponential bottleneck prevents the logarithmic-power rate by this argument.
