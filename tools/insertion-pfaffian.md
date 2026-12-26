---
name: Pfaffian on active Majorana insertions
does: Evaluates an ordered binomial trace with its sign using two indices per insertion.
use_when: Each factor couples two Majorana labels and a determinant square root leaves a phase ambiguity.
kind: algebraic
field: Fermionic statistical mechanics
status: proved
checked: Codex · Checked by a direct pairing expansion and the repeated-edge sign. No Monte Carlo replay.
source: https://arxiv.org/abs/2612.39786 §II equations (6)–(11), pp. 4–5, §§III–IV for reduction and updates
found: 2026-12-26
---

## Statement

**PROVED.** In the full Fock trace for $2n$ Majoranas $\{\gamma_i,\gamma_j\}=2\delta_{ij}$ take $k$ ordered factors with distinct labels $i_t\ne j_t$ within each, and $\alpha_t\in\mathbb C$. Choose $s_t^2=\alpha_t$. Order the $2k$ slots by factor and then by $(i_t,j_t)$, writing $\ell_{ta}$ for their labels. Define a skew matrix by $A_{t1,t2}=1$ and, for $t<u$,
\[
 A_{ta,ub}=-i s_t s_u\,1_{\ell_{ta}=\ell_{ub}}.
\]
Then $\operatorname{Tr}[\prod_{t=1}^k(1-i\alpha_t\gamma_{i_t}\gamma_{j_t})]/\operatorname{Tr}1=\operatorname{Pf} A$, in increasing order left to right.

## Why it works

**CHECKED.** Choose the within-factor pairs of a perfect matching. They are adjacent and contribute no crossings. Every surviving factor has both slots active, so the remaining scalar is $\prod_{\rm active}(-i\alpha_t)$. Group the active slots by label. Odd blocks give zero and an even block with every upper entry one has Pfaffian one by first-row expansion. The permutation sign is exactly the Clifford sign in grouping the ordered word. The full trace kills a word with any odd multiplicity by conjugation. Two identical ordered edges give $1+\alpha_1\alpha_2$.

## Limits

Use one root per factor. Flipping it changes two rows and columns. A parity-projected trace need not kill the full Majorana volume element. The formula resolves signs without guaranteeing positivity. If the existing matrix is invertible, a new leading pair with lower coupling $E$ and diagonal block $D$ gives ratio $\operatorname{Pf}(D+E^TA^{-1}E)$.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A fermionic auxiliary expansion would need an exact trace representation of the Wilson weights. Check the smallest overlapping plaquettes for the required Clifford sign before attempting resummation.
