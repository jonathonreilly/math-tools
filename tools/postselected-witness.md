---
name: Local witness tails from coherent rank bounds
does: Convert a pure tensor overlap estimate into an exponential local-test tail for correlated blocks.
use_when: Low rank survives conditional measurements but linear combinations may have huge coefficients.
kind: concentration
field: Quantum information
status: proved
checked: Codex checked the discarded-history budget and the probability-vector contraction.
source: https://hexagonmath.org/2612.08234v1 §§1.2, 2.1 and 3, local witness theorem
found: 2026-12-26
---

## Statement

PROVED with CITED pure-state input. On $n$ marked blocks of $b$ qubits each and arbitrary ancillary qubits take a unit vector $v$. Let $\chi$ count the minimum pure stabilizers in a linear decomposition (a stabilizer is fixed by a maximal consistent Pauli subgroup). For a real $\ell^1$-unit vector $w$ on the nonidentity unsigned Hermitian Pauli words, sample $P$ independently per block with probabilities $|w_P|$ and record the outcome times $\operatorname{sign} w_P$. Let $h$ maximize the mean over one-block stabilizer mixtures. For a fixed positive integer $b$, fixed $w$ as above and $\delta>0$, there are $c,d>0$ so for all large $n$, $\chi(v)\le e^{cn}$ implies $\Pr(\bar Y\ge h+\delta)\le e^{-dn}$.

The input for every fixed biased positive binary law $q$ is $|\langle q^{\otimes m},u\rangle|^2\le s^m\|u\|^2\chi(u)e^{-\gamma(q)m}$ for large $m$, $s=\|q\|^2$, $\gamma(q)>0$.

## Why it works

PROVED. Expose a putative limiting mean outside the polytope by maximizing a separating functional plus a small squared norm. Expansion gives a quadratic cost for marginal deviations, valid blockwise on average by selecting a positive fraction in one small ball. A nonintegral nonzero Pauli coordinate gives $q$. Randomly halve an outcome string and condition on a good half. A bad remaining average is exponentially rare. Conditioning on $m$ further outcomes with path probability at least $e^{-4m}$ preserves this for sufficiently small linear $m$.

CHECKED. For each ordered sample with table $p$, histories below threshold cost at most $e^{-4m}$ in both $\sum p^2$ and $\sum p q^{\otimes j}$ since the other factor sums to one. Averaging samples, these moments propagate with upper factor $s+\xi$ and lower factor $s-\xi$ respectively, plus that error. Copying measured indices and summing unmeasured indices between $v$ (after conditioning and basis change) and its conjugate makes the exact table as amplitudes with rank at most $\chi(v)^2$. The resulting overlap lower base $(s-\xi)^2/[s(s+\xi)]$ approaches one. The cited input rules this out at subexponential rank. A second random split turns a subexponentially likely excess into a forbidden conditional mean.

## Limits

ARGUED. Keep block size fixed. Do not apply the quadratic contraction directly to approximate vectors. I did not reproduce the CCZ overlap result, concentration instrument or matching ensemble exponent.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use. A Haar boundary state has no supplied rank monotone preserved under the conditional measurements.
