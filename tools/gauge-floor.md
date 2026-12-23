---
name: Gauge average for a two-terminal Chernoff bound
does: Find the global minimum over temperature and tilt of a random Ising bond cost.
use_when: A decimation leaves signed couplings with a known gauge orbit law.
kind: bound
field: Disordered statistical mechanics
status: proved
checked: Codex checked the orbit multiplicity, equality criterion and single-edge normalization by hand.
source: https://hexagonmath.org/2612.05760v1 §9, proposition on the Nishimori floor for contour weights
found: 2026-12-22
---

## Statement

PROVED. Let $H=(V,E)$ be finite with distinct terminals $a,b$, no fields, independent edge signs $J_e$ negative with probability $0<p<1/2$. At real $\beta$, let $Z_x$ sum $\exp(\beta\sum_{ij}J_{ij}\sigma_i\sigma_j)$ over interior Ising spins with terminal values $(1,x)$. Write $K_\beta=\tfrac12\log(Z_+/Z_-)$, $A_\beta=\sqrt{Z_+Z_-}$ and $\gamma=\tfrac12\log((1-p)/p)$. Then for all real $\beta,s$,
$$\mathbb E e^{-2sK_\beta}\ge \mathbb E e^{-K_\gamma}.$$
A strict upper threshold on the minimum over $0\le s\le1$ is attainable at some positive temperature iff attained at $\gamma$.

## Why it works

Average over all vertex flips $\tau$. Each orbit substitution sends $K_\beta$ to $\tau_a\tau_bK_\beta$ while the disorder density becomes a Boltzmann factor at $\gamma$. For fixed terminal product $x$, the two choices of $\tau_a$ give twice $Z_x(\gamma)$. The result is exactly
$$\frac{2^{2-|V|}}{(2\cosh\gamma)^{|E|}}\sum_J A_\gamma(J)\cosh(K_\gamma(J)-2sK_\beta(J)).$$
All summands attain their individual minimum together. CHECKED equality requires $K_\gamma=2sK_\beta$ for every sign array. For one edge the minimum is $2\sqrt{p(1-p)}$.

## Limits

The minimization controls a contour test. Failure says nothing decisive about actual order. The decorated example combines parallel long paths and a direct edge to cap the effective strength on frustrated realizations. I did not replay its interval certificates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open only as a diagnostic. For a centre-flip comparison, compute the conditional odds of the two sectors after holding plaquette data fixed. Stop if their log odds are not twice the proposed matched coupling or the cost has no such tilt. Pure gauge Haar changes preserve every closed plaquette, so ordinary vertex flips supply no disordered sign law.
- ARGUED — a way to screen proposed contour tests for reentrance in the undecorated square-lattice random-bond Ising model.
