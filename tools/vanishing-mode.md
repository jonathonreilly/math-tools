---
name: Reading a vanishing mode from a germ of the law
does: Separate limiting path laws at a common trace by normalizing a local projection before taking small times.
use_when: The mode vanishes, yet the local error vanishes faster uniformly over approximations.
kind: counterexample
field: Stochastic PDE
status: proved
checked: CHECKED by Codex for finite lists, passage to the germ and separation exponents
source: https://hexagonmath.org/2612.06941v1 §§3, 5 and 7, proof of main theorem at the observations L_q
found: 2026-12-26
---

## Statement

PROVED in the source setting. CHECKED abstract form. At dyadic \(q\downarrow0\) let \(X_q,U_q\) lie in real Hilbert observation spaces, with \(\|X_q\|\ge c q^\gamma\), \(c>0\). For each label \(b\in[0,1]\), suppose the finite lists of scalar observations
\[
L_q(Y)=\langle Y_q-U_q,X_q\rangle/\|X_q\|^2
\]
converge in law along a sequence of approximants to those of a limiting process. For every \(\eta>0\) suppose there are \(C,T>0,\delta>0\) such that for each finite list in \((0,T]\), with limiting inferior probability at least \(1-\eta\), simultaneously
\(\|Y_q-U_q-bX_q\|\le Cq^{\gamma+\delta}+o(1)\)
with deterministic errors tending to zero on the list. Then \(L_q\to b\) almost surely under the limit. Distinct labels are mutually singular on every initial time interval.

## Why it works

CHECKED. Cauchy–Schwarz leaves \(Cq^\delta/c\). Enlarge each bound by a fixed positive amount, use the closed-set direction of Portmanteau, then shrink the enlargement. Take decreasing intersections over lists before letting \(\eta\) vanish. No common coupling across labels is needed. In three dimensions \(q^{\lambda-1/2}\) gains \(q^{3/4}\) in the local norm. The paper takes \(\gamma=1/4+\lambda,\ \delta=a-\lambda,\ \lambda<a<2\lambda\). In its compactness contradiction a rescaled mode at fixed \(s\) costs \(O(s^{a'}q^{a-a'})\) with \(\lambda<a'<a\), killing the entire linear remainder.

## Limits

ARGUED. Marginal high probability at each time need not yield almost sure convergence. Fixed-time limits precede shrinking the observation ball. I did not verify the unstable profile, noise removal or centered energy compactness estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct gap use. Separating phases by a short-distance observable requires the signal to dominate the centered fluctuations. Failure already on smeared plaquette variance would kill that proposal. Untested.
- Navier–Stokes uniqueness (2026-12-26) — the singular-trace argument needs a positive margin. It does not give distinct regular solutions for smooth data.
