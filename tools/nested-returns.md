---
name: Simultaneous row minima by nested residue sets
does: Realize all instantaneous quadratic minima by one schedule with prescribed steps and individual returns.
use_when: Every coordinate has the same residue and changing its representative costs a monotone marginal.
kind: construction
field: Probability and optimal scheduling
status: proved
checked: Codex checked the row bound, tie convention and both transition cases by hand.
source: https://hexagonmath.org/2612.07523v1 §2, Theorem 1, p. 2
found: 2026-12-27
---

## Statement

**PROVED** Let p,q be coprime positive integers, n = p+q, s ≥ 1 an integer, u,v ≥ 0. Each of s labelled integer paths starts at zero, takes n steps in {p,−q}, and must finish at zero. For a row h of current positions charge u(Σ h_a)² + vΣ h_a². The minimum sum over ticks is Σ_{r=0}^{n−1} min_{0≤k≤s} F(r,k) over integer k, where F = u(sr−nk)² + v[(s−k)r²+k(r−n)²]. At time j use r = jp mod n in [0,n), put the first k(r) paths at r−n and the rest at r, with k the least minimizer.

## Why it works

**CHECKED** Write h_a = r−nb_a. For K = Σ b_a in [0,s], b_a² ≥ b_a gives the two-level optimum. For K outside, the absolute total already exceeds that at the nearer endpoint and Cauchy bounds the private cost by the endpoint cost from below. The forward difference un²(2k+1)+vn²−2n(us+v)r increases weakly in k and decreases weakly in r. Hence k is nondecreasing with k(0)=0 even for zero weights. Without a wrap the lower set only grows, giving −q to entrants. At a wrap it only shrinks, giving +p to leavers. The others take the residue increment. Return forces exactly p negative steps per path.

## Limits

**ARGUED** A different coupling matrix can destroy the common ordering. The proof uses the shortest clock and coprimality for the single pass over residues. I did not replay the paper’s Lean or verify its asymptotic optimizer claims.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. A scalar winding surrogate might admit nested representatives. Two boundary states with the same winding and different plaquette costs already defeat the row reduction for the full action.
