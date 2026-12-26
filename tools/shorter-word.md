---
name: Shorter-side bound for Pauli commutator comparisons
does: Controls the thermal cost of every partial check by the shorter of its two complementary supports.
use_when: Right multiplication in a Gibbs norm is expensive but the finished word commutes with each check.
kind: comparison
field: Quantum Markov dynamics
status: proved
checked: Codex checked the anticommuting sets, the split-site count and the Gibbs multiplier.
source: https://arxiv.org/pdf/2612.40063#page=11, Lemmas 4.4–4.5
found: 2026-12-25
---

## Statement

PROVED (Artymowicz). On finitely many qubits let $H=-\sum_i g_i$ with commuting Hermitian Pauli strings, each supported on at most $w$ sites and each site touched by at most $\ell$ strings. Put $\rho=e^{-\beta H}/\operatorname{Tr}e^{-\beta H}$, $\beta\ge0$. Factor a check into its single-site letters on distinct sites, replacing each $Y$ by consecutive $X,Z$ up to phase. For any suffix $P$ and matrix $A$,
\[
 \|AP\|_\rho\le\|\rho^{-1/2}P\rho^{1/2}\|\,\|A\|_\rho
 \le e^{\beta\ell\lceil w/2\rceil}\|A\|_\rho,\qquad
 \|A\|_\rho^2=\operatorname{Tr}(\rho A^*A).
\]

## Why it works

CHECKED. Factor $AP\rho^{1/2}$ at $\rho^{1/2}$. Commuting Gibbs factors cancel. Each check anticommuting with $P$ costs at most $e^\beta$. The complementary prefix anticommutes with those same checks. Only one site can be split across the boundary, so the lesser support has size at most $\lceil w/2\rceil$.

## Limits

CHECKED. Both commutativity and exact sign flips are essential to this count. Unbounded check weight or coordination destroys the uniform constant.

## Tried on

- Yang–Mills (2026-12-25) — ARGUED, failed as a direct physical gap comparison. A partial large loop can have unbounded cost and the source dynamics is a thermal bath. Count violated terms on an intermediate cut before using the final symmetry.
