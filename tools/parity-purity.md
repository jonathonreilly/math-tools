---
name: A local parity obstruction to exact gauge links
does: Rule out a sharp parity-flipping link using the purity of a bosonic Gaussian marginal.
use_when: A proposed exact enlargement must realize link eigenvalues inside an existing oscillator space.
kind: counterexample
field: Mathematical physics
status: proved
checked: CHECKED by Codex by a thermal-mode parity sum and the anticommutation identity.
source: https://arxiv.org/pdf/2612.40998v1 — Supplement III.B–C, (III.5)–(III.16)
found: 2026-12-26
---

## Statement

PROVED using a CITED Gaussian identity. Let a normalized vector have a centered Gaussian reduced state $\rho$ on finitely many bosonic modes with total parity $P=(-1)^{\sum n_i}$. No self-adjoint involution $U$ on the whole space with $UPU=-P$ can have that vector as an eigenvector. More quantitatively, for either $\sigma=\pm1$,
$$\|(U-\sigma)\psi\|\ \ge\ \operatorname{tr}\rho^2.$$
The inequality is a CHECKED extension here.

## Why it works

The parity expectation reverses sign under $U$. The absolute difference of expectations in unit vectors $U\psi$ and $\sigma\psi$ is at most twice their distance. For a centered Gaussian the expectation equals purity. CHECKED via the standard Gaussian normal form. A centered symplectic change preserves parity and purity. A thermal mode with probabilities $(1-q)q^k$, $0\le q<1$, has parity $(1-q)/(1+q)$, exactly its sum of squared probabilities. Multiply over modes.

In the source, bounded mean total occupation for every vector of an orthonormal ground basis forces finite degeneracy by projection below twice the bound. A bosonic zero mode would instead give infinite degeneracy or no normalized ground state. The quadratic normal form is an external input.

## Limits

Displacement changes the identity. An odd fermionic occupation is a different representation. The argument concerns sharp link operators with this transformation law. The main text's independent topological argument uses a cited filling constraint and was not rederived.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. The Wilson center involution is not oscillator parity in a centered Gaussian state. A local parity expectation near zero can coexist with high purity outside that class, as a pure equal superposition of even and odd states shows.
