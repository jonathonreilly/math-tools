---
name: Hamiltonian gluing modulo a central defect
does: Lifts first-order gluing data to all formal orders when every obstruction can be represented by locally constant functions.
use_when: Transitions act through a quotient and ordinary degree-two cohomology need not vanish.
kind: local-to-global
field: Complex deformation theory
status: proved
checked: Codex checked the quadruple-overlap identity and degree bookkeeping
source: https://hexagonmath.org/2612.05864v1 §3, Proposition 3.1, equations (13)–(16), pp. 10–12
found: 2026-12-22
---

## Statement

PROVED · Formal core. On a complex space with fixed cover assume every holomorphic Čech two-cocycle on that cover is \(c+\delta b\) for locally constant \(c\) and holomorphic one-cochain \(b\). Work over a formal power series ring with maximal ideal \(\mathfrak m\). Let \(P\in\mathfrak m\) be a formal Poisson bivector, and let \(\tau_{ij}\equiv1\bmod\mathfrak m\) be a cocycle of formal Poisson automorphisms fixing local constants. Given holomorphic \(h_{ij}=-h_{ji}\) with \(\delta h\) locally constant, one can find \(H_{ij}=h_{ij}+O(\mathfrak m)\) so
\(\exp(P^\sharp dH_{ij})\tau_{ij}\)
is a transition cocycle. If the Hamiltonian flows and translations fix pullbacks from a base, the gluing is over that base.

## Why it works

CHECKED · Multiply pairs by \((a,\tau)(b,\tau')=(a*\tau b,\tau\tau')\), with the Baker–Campbell–Hausdorff product for the Poisson bracket. Each bracket raises order. Choose inverse reverse transitions. For \(d_{ijk}=g_{ij}g_{jk}g_{ik}^{-1}\), associativity gives
\(d_{ijk}d_{ikl}=(g_{ij}d_{jkl}g_{ij}^{-1})d_{ijl}\).
If lower terms are constants they are central, and conjugation acts trivially in the next graded piece. Its defect is an ordinary two-cocycle. Subtract \(b\) at this degree, leaving only constants, which act trivially. The first-order vector field is unchanged.

## Limits

The recipe is formal. It needs the stated cover-level surjectivity. CITED · The paper uses a Bochner principle for commutation on fibers and a cohomological surjectivity result. I did not check the singular-space hypotheses, analytic realization or projectivity step. The abundance corollary assumes abundance.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Untested. For patchwise gauge choices test whether overlap defects are central and invisible to the actual observables. A fundamental Wilson loop can detect the SU(2) center, and formal order does not control a uniform remainder.
