---
name: Affine endpoint boxes
does: Strict rational enclosures certify exact transfers for a continuum of input and target states.
use_when: A validated integrator gives endpoint error bars but equality is required.
kind: computation-to-proof
field: Polynomial control
status: proved
checked: Brouwer correction, regular word construction and enclosure error by Codex (hand check)
source: https://hexagonmath.org/2612.05806v1 §4, equations (4.1)–(4.5), pp. 13–15
found: 2026-12-22
---

## Statement

PROVED. For $\dot x=f(x,u)$ with rational polynomial $f$, use arbitrary finite words of constant controls, positive durations and real amplitudes. Write $\Phi(x,p)$ for the endpoint. On closed rational boxes $C,D\subset\mathbb R^n$ take rational affine parameters $p=p_0+Lw$ for $w\in[-1,1]^n$ with positive durations throughout. Require all solutions to exist and for rational $\rho>0$ require
$$\max_{x\in C,y\in D,w}\|\Phi(x,p_0+Lw)-y-\rho w\|_\infty<\rho.$$
Then every pair in $C\times D$ admits an exact transfer. Global controllability is equivalent to having finite such interior covers of each compact box of ordered pairs.

## Why it works

CHECKED. The residual correction $w-(\Phi-y)/\rho$ maps the cube to itself, so Brouwer supplies equality. Conversely Sard gives a full-rank word from each start since countably many everywhere singular images cannot cover the state space. Append a fixed transfer to the target. Its initial-state derivative is invertible. Scale a right inverse of the parameter derivative by $\rho$, then perturb to rational data using strict slack.

PROVED certificate. Rescale $k$ segments to unit times. On a radius $R$ box bound rescaled speeds by $B$ and Jacobian row sums by $L_0\ge1$. With $N$ Euler steps per segment add $B3^{kL_0}/N$ to the endpoint error, require this allowance below one and all vertices inside radius $R-1$. Grönwall up to first exit justifies the enclosure.

## Limits

A fixed-time word needs the duration constraint separately. The certificate requires strict slack and supplies no uniform complexity bound. I did not reproduce the paper's interval example.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Open for tuning finitely many renormalized couplings only. A verified box could force exact matching of selected observables. Reject if the smallest response singular value tends to zero or the untested fields lack uniform bounds. Exact matching alone gives no gap.
