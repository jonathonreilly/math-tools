---
name: Sparse signed switches for an entropy lower bound
does: Lower-bound the length of a real list that represents many increments repeatedly on disjoint subsets.
use_when: The same entries may be reused for different targets but each target has many disjoint realizations.
kind: counting
field: Online algorithms and information theory
status: proved
checked: Codex checked the thinning probability, conditioning direction and a direct bound for folded binomial masses.
source: https://arxiv.org/pdf/2612.40597#page=11 Theorem 4.1 proof, §§4.1–4.2, pp. 11–12
found: 2026-12-26
---

## Statement

**PROVED** in the argument for paging. **CHECKED** formulation. Let \(z_1,\ldots,z_m\) be real. In a fixed order consider increments \(d_j\), each given by \(s_j\ge1\) pairwise disjoint nonempty subset sums of these entries of sizes \(r_{jl}\). Across different \(j\) overlap is unrestricted. Let \(G_j\) be the integer span of the first \(j\) increments, \(G_0=0\). Suppose the order of \(d_j\) modulo \(G_{j-1}\) exceeds \(\sqrt{s_j}\), allowing infinite order. For \(0<\rho\le2/3\) let
\[
 p_r=2{r\choose a}(\rho/2)^a(1-\rho)^{r-a},\quad a=\lceil r/2\rceil,\quad
 h=-(1-\rho)\log(1-\rho)-\rho\log(\rho/2).
\]
For each \(j\) let \(T_j\) be a sum of independent Bernoulli variables of parameters \(p_{r_{jl}}\). Then
\[
 mh\ \ge\ \sum_j E\left[\max\{0,\tfrac12\log(1+T_j)-\log 5\}\right].
\]
The constant 5 is a convenient explicit choice here.

## Why it works

Form \(Z=\sum z_i X_i\) with independent signs of probabilities \((\rho/2,1-\rho,\rho/2)\) on \((-1,0,1)\). Its entropy is at most \(mh\) and dominates the sum of \(H(Z\bmod G_{j-1}\mid Z\bmod G_j)\). For one target, pair each pattern of \(\lfloor r/2\rfloor\) minuses and otherwise zeros with pluses on its complement and zeros elsewhere. The sums differ by \(d_j\). Retain the less likely pattern and thin its mate to equal probability, giving \(p_r\). Reveal all failures, outside signs and the successful pairs without their orientation. This determines the coarse residue and leaves a translate of \(d_j\operatorname{Bin}(T_j,1/2)\). Conditioning more only lowers entropy.

**CHECKED.** In a unimodal mass function sampled at spacing \(D\), bound the two points nearest the mode by the maximum atom and each further point by the average of the preceding \(D\) points toward the mode, using disjoint blocks on either side. The sum is at most twice the peak plus \(1/D\). The central binomial peak is at most \(\sqrt{2/(1+T_j)}\) by the even-step ratio \((2l+1)/(2l+2)\) and averaging for odd steps. Since \(D>\sqrt{s_j}\) the claimed 5 suffices. Entropy dominates negative log maximum mass.

## Limits

Without a large order the fair choices can fold together. Large representation sizes make the success probability tiny. The paging proof creates large orders with fresh prime denominators. Its asymptotic prime sums and policy construction were not checked.

## Tried on

- Yang–Mills (2026-12-26) — No direct use. For binary center labels each nonzero increment has order two, losing the required growth once \(s_j\ge4\). ARGUED, failed for that encoding.
- Disjoint recovery in batch codes (2026-12-26) — untested for large-order alphabets with linear sum decoders.
