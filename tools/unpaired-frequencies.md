---
name: Power saving for unpaired rational frequencies
does: Remove all nonpairing zero sums from a squarefree Fourier moment with a power saving.
use_when: Geometric sum weights are large near zero and the spectrum has squarefree denominators.
kind: bound
field: Probabilistic number theory
status: proved
checked: CHECKED by Codex by verifying the near-length divisor saving and the split-edge norm test
source: https://hexagonmath.org/2612.09497v1 §§8–9 pp. 15–18, Lemma 8.1
found: 2026-12-29
---

## Statement

PROVED. Fix \(k\ge3\) and fixed \(b_*>0\), take integers \(h\ge2,1\le j\le h\). Let F consist of nonzero fractions mod one whose reduced denominator D divides a product of distinct primes at most \(h^{b_*}\). Put \(G_j(\alpha)=\min(j,1/\|\alpha\|_{\mathbb R/\mathbb Z})\). For some \(c_k>0,C_k>0\),
\[
 \sum_{\substack{\alpha_i\in F,\ \sum_i\alpha_i=0\\
 \alpha_i+\alpha_l\ne0\ (i<l)}}\prod_i
 \frac{G_j(\alpha_i)}{\varphi(D_i)}
 \ll_{k,b_*}j^{k/2-c_k}\log(2h)^{C_k}.
\]
This finite estimate uses no hypothesis on zeta zeros.

## Why it works

Group primes by their incidence set I among the denominators, product \(d_I\). No singleton occurs. Each group gives one independent modular sum constraint. Leave two variables for Cauchy–Schwarz and use \(L^1\) or \(L^2\) on the others. At fixed denominators this costs \(O_k(j^{k/2}\prod_i(D_i/\varphi(D_i))/\mathrm{lcm}(D_i))\). The lcm weight sums with logarithmic losses.

With \(\delta=1/(1000k^2),\tau=\delta/2^{k+2}\), the square sum saves a power for \(D_i<j^{1-\delta}\) or \(\|\alpha_i\|>j^{-1+\delta}\). A group of at least three indices with \(d_I\ge j^\tau\) allows one grid mean costing \(O(\sqrt{j/d_I}+\log(2j))\). At a vertex split pair factors into two products \(E_1,E_2\ge j^\tau\) of product at least \(j^{1+3\delta}\). The Schur bound \(\sqrt{(j/E_1+\log(2j))(j/E_2+\log(2j))}\) up to constants beats \(\sqrt j\). For \(D_i>j^{1+4\delta}\) failure to split at either endpoint leaves a single huge common factor and a residual pair sum with denominator at most \(j^{2\delta}\). Near zero this forces an excluded opposite pair.

Otherwise some pair factor \(d\ge j^{1/(2k)}\). Fix the rest, so \(D_i=db_i\) at its endpoints. Signed numerators satisfy \(|a_i|\le j^{5\delta}\). Now \(d\mid a_1b_2+a_2b_1\ne0\) by clearing the other coprime denominators. The divisor bound leaves total reciprocal cost \(\le j^{10\delta-1/(2k)+o(1)}\). This last saving would fail for opposite pairs.

## Limits

Repeated prime powers break the independent-group description. CITED earlier moment method. The long-range arithmetic transfer in the paper needs zero hypotheses in its stated larger ranges. I did not check tightness or that transfer.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen. Pair removals suggest a cumulant test, but tensor-product selection rules do not provide independent prime coordinates or the nonzero divisor constraint.
