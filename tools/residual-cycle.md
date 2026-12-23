---
name: Rounding a resonant orbit with interior slack
does: Turn a balanced affine itinerary into arbitrarily large strict cycles of a floor map.
use_when: The slope product is one and simultaneous rounding must respect a prescribed residue word.
kind: construction
field: Arithmetic dynamics
status: proved
checked: CHECKED here by hand, weights, rational independence and the rounding margin
source: https://arxiv.org/pdf/2612.31378v1 Theorem 1, §§3–4 pp. 3–5
found: 2026-12-22
---

## Statement

PROVED. Set $A(x)=3^b x+b$, $b=x\bmod2$, and $F_d(x)=\lfloor A(x)/d\rfloor$ on nonnegative integers. Fix $0<k<\ell$, $\gcd(k,\ell)=1$, $d=3^{k/\ell}$. Every binary word $(b_i)_{0\le i<\ell}$ of weight $k$ occurs on a least-period $\ell$ cycle above any specified bound. Each edge satisfies $0<A(x_i)-dx_{i+1}<d$, so any finite collection persists on an open parameter interval about $d$.

## Why it works

Set $\alpha_i=3^{\sum_{j<i} b_j}/d^i$, $w_i=1/(d\alpha_{i+1})$, $\rho=\sum w_i b_i/\sum w_i$. Start at $z_0=N$ and solve $dz_{i+1}=3^{b_i}z_i+b_i-\rho$. CHECKED dividing by $d\alpha_{i+1}$ telescopes. Since $\alpha_\ell=1$, $z_\ell=N$ and $0<\rho<1$. Write $z_i=\alpha_i N+\beta_i$. The slopes including $1$ are independent over the rationals since $X^\ell-3$ is Eisenstein and the exponents of $3^{1/\ell}$ are distinct modulo $\ell$.

Take $N=b_0+2t$. By torus density (CITED Kronecker, also derived in Lemma 4), choose arbitrarily large integral $t$ making all $(z_i-b_i)/2$ within $\eta/2$ of integers, $1\le i<\ell$. Round with prescribed parity. The residual moves by less than $(3+d)\eta$, chosen below $\min(\rho,d-\rho)$. A repetition number would divide both $k$ and $\ell$.

## Limits

No uniform persistence interval over infinitely many cycles. Dependence among slopes can keep the torus orbit away from the desired residues. I did not check the density estimates for rational parameters.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. The slack controls finitely many edges and may vanish under refinement.
- Collatz conjecture (2026-12-22) — CHECKED direct resonance fails at 2 since $2^\ell\ne3^k$. Useful for counterexamples to arguments stable under divisor changes.
