---
name: Classical error dynamics for the low Davies spectrum
does: Identifies a quantum generator below a local energy threshold with a reversible chain including multiplicities.
use_when: Commuting Pauli checks permit a character basis and a separate estimate on charged modes.
kind: comparison
field: Quantum statistical mechanics
status: proved
checked: Codex · Checked the equivariant lift, rate action and half-support energy cost. Did not rederive both full form comparisons.
source: https://arxiv.org/abs/2612.40063 §§2–4, Theorems A–B, Corollary 2.6, Lemmas 3.7 and 4.5
found: 2026-12-26
---

## Statement

**PROVED.** On $n$ qubits let Pauli checks $g_i$ generate $S$ excluding $-I$, with weights at most $w\ge1$ and each site in at most $\ell\ge1$ checks. Put $H=-\sum g_i$, $\beta>0$, and take positive continuous $\gamma$ with $\gamma(u)=e^{-\beta u}\gamma(-u)$. For each one-site $X,Z$ jump $P$ set $J=P(u)=\sum_{E'-E=u}\Pi_{E'}P\Pi_E$ using spectral projectors of $H$. Sum $\gamma(u)(J^*AJ-\{J^*J,A\}/2)$ over jumps and frequencies to obtain $L_q A$.

On Paulis modulo phase, let $\chi_g(\eta)=\pm1$ be the commutation sign and $H_c=-\sum\chi_{g_i}$. Use the same jumps $\eta\mapsto P\eta$ at rate $\gamma(H_c(P\eta)-H_c(\eta))$ to define $L_c$. The spectra of $-L_q,-L_c$ coincide with multiplicities on
\[
 [0,c),\qquad c=\frac{\min_{|u|\le2\ell}\gamma(u)}{w\ell(\ell+1)e^{\beta\ell(w+1)}} .
\]

## Why it works

**CHECKED.** On invariants under stabilizer translation or conjugation, send $\chi_Q$ for $Q$ commuting with $S$ to a Pauli lift of $Q$. Choose one lift per stabilizer coset and extend by the actual checks. This respects multiplication by checks and converts each jump into the same commutation sign. Energy-change projectors are functions of checks, so frequency selection survives the map. No multiplicativity on logical Paulis is needed.

**PROVED.** Compare the complementary sectors with random check flips. Split each check into single-site factors, with the two factors of a $Y$ adjacent. A suffix and its complementary prefix anticommute with exactly the same checks. Their support sizes sum to at most $w+1$, so at most $\ell\lceil w/2\rceil$ checks can be violated. This bounds the Gibbs norm cost before squaring. Telescoping the flips and counting frequencies gives the displayed threshold.

## Limits

The threshold decays with inverse temperature. This is a relaxation spectrum. An identification of physical Hamiltonians does not follow.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed for a direct transfer.** A neutral-sector analogue would need an exact intertwiner and a uniform bound on all remaining charges. One noncommuting pair of overlapping terms defeats the character argument. Even a sampler gap would need a separate transfer comparison.
- Self-correcting quantum memory in three spatial dimensions — **ARGUED, open.** For candidate bounded-check stabilizers, test slow classical modes at fixed temperature before attacking the quantum dissipator. A long lifetime requires an observable with the requisite overlap.
