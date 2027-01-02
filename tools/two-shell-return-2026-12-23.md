---
name: Two-shell return from a limiting decay rate
does: Transfers homogeneous block decay to unlimited distances by exchanging the roles of two martingale increments.
use_when: One has a decay estimate without extra pins and bounded conditional odds on a second separator.
kind: multiscale
field: Statistical mechanics
status: conditional
checked: CHECKED by Codex — range comparison, both reveals, centered correlation and displacement loss
source: https://github.com/david44hello/paper_3d-ising-magnetic-mass-gap/blob/14b1891ffa4ef98c8f511a0575a574c5c429c010/paper/3d_ising_magnetic_mass_gap_v3.pdf §3 (3.1) and §6.2–6.3 pp. 13–15, Proposition 6.1 p. 12. Extends the earlier library entry based on https://github.com/david44hello/paper_3d-ising-massive-continuum-limit/blob/de5346b6d852a691efe39d15ae8434f05f2be5a4/paper/3d_ising_massive_continuum_limit_v1.tex#L3866-L3955 (CITED for provenance only)
found: 2026-12-26
---

## Statement

PROVED as an implication. In translation-invariant nearest-neighbor ferromagnetic Ising states with finite local fields and positive cylinder probabilities let $R\to\infty$, $Q(z)$ a cube of radius $\lfloor\lambda R\rfloor$ ($0<\lambda<1/10$). For increasing local $F$ put $D(F,B)=E[F\mid B+]-E[F\mid B-]$ and $W_B^\pm=\pm1_{B\pm}/P(B\pm)$. Fix $0<\rho<1/4$. For each sufficiently large fixed $r$ and all sufficiently large $R$ assume the following uniformly in translations.

* Both Euclidean shells of thickness one starting at $rR,(1+\rho)rR$ separate their interiors from the exterior. Partition each into at most $Cr^3$ patches each contained in a $Q(z)$ centered on that shell. Let $E$ be the open ball of radius $rR+1$.
* On inner centers $z$, $\max_\pm D(W_{Q(0)}^\pm,Q(z))\le C e^{-m_*r}$ for $m_*>0$. On any subset of the outer shell both conditional means of $W_E^\pm$ have modulus at most $C_\rho$. Constants are independent of $r,R$.

Then for $F$ supported at radii $\ge 2rR$,
$$D(F,Q(0))\le C'_\rho r^6 e^{-m_*r}\max_{z\text{ outer}}D(F,Q(z)).$$
Thus $\liminf_{R\to\infty}R\liminf_{n\to\infty}-n^{-1}\log\operatorname{Cov}(\sigma_0,\sigma_{ne_1})\ge m_* /(1+2\rho)$. If available for every such $\rho$, the loss disappears.

## Why it works

CHECKED. A separating reveal writes covariance as the sum of expected products of martingale differences, by conditional independence. For increasing $G$ the expected range on the next patch after prior pins is at most its unconditional range. Indeed the earlier spins are stochastically larger under plus than unconditioned, and smaller under minus, and the conditional means increase in those spins. Thus the mean absolute increment is bounded by the same range.

Inside, bound the $F$ increments pointwise by $D(F,E)$ and the indicator increments in mean by the small homogeneous range. Outside, bound the $W_E^\pm$ increments pointwise by $2C_\rho$ and $F$ in mean by the translated ranges. Add the two signed covariances on each shell. Take $\nu(1+2\rho)<m_*$ and absorb the polynomial for large fixed $r$. Each step moves at most $(1+2\rho)rR$. Iterate until less than $2rR$ clearance remains. All spin ranges are at most 2 and the starting range dominates the centered correlation, since conditioning on one spin gives covariance $2p(1-p)D$ with $p=P(\sigma_0=+)$.

## Limits

At zero field in a spin-flip symmetric state the centered correlation equals the two-point function, recovering the earlier library application. Use centered correlations in a field. The uncentered two-point function can stay positive. The inner estimate is separate work. In §6.2 average-to-pin and pin-to-pin estimates are combined with weights $4M,1$ to get $P(r)\le P(r-b)/2+C e^{-m_*r}$, where $e^{m_*b}<2$. This preserves the rate. I did not rederive the critical inputs.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as a transfer only. Try replacing pin indicators by normalized gauge-invariant events. Reject a candidate if conditioning on earlier patches increases the mean oscillation beyond a scale-independent factor or outer odds diverge. No limiting rate or Wilson order obtained.
