---
name: Balanced recursion for a diffuse matching flow
does: Transport uniform rank layers by single-coordinate moves with a central edge bound independent of alphabet size.
use_when: Successive single-coordinate products accumulate a logarithmic loss and rank distributions are log-concave.
kind: local-to-global
field: Extremal combinatorics
status: proved
checked: Codex by hand, CDF coupling, scale summation, lower bound and top correction
source: https://arxiv.org/pdf/2612.40703v1, Thm. 1.7, §4, Lemma 5.1, pp. 14–19
found: 2026-12-26
---

## Statement

PROVED. On {0,…,q}ⁿ for integers q,n≥1, rank |x|=Σx_i, one can choose probabilities W_i(x) for legal increments x→x+e_i at every nontop x, sending uniform rank s to uniform rank s+1. For qn/4≤|x|≤3qn/4 every probability is ≤C/n with absolute C. If N_j is rank size, N_{−1}=0, the outgoing weight over the boundary of a down-set F equals
$$\sum_{x\in F}(1-N_{|x|-1}/N_{|x|})-\mathbf1_{\{\mathrm{top}\in F\}}\le\max_j N_j.$$

## Why it works

PROVED. Randomly permute coordinates and split recursively into halves differing in size by at most one. For blocks A,B and total s write p_s(a)=N^A_a N^B_{s−a}/N_s and G_s its CDF. Route to A a share (G_s(a)−G_{s+1}(a))/p_s(a) on the support. CHECKED. Log-concavity of B gives stochastic increase of A, and interchanging blocks gives G_s(a−1)≤G_{s+1}(a). Hence the share lies in [0,1]. Incoming mass from a−1 plus retained mass at a telescopes to p_{s+1}(a). Conditional uniformity now recurses. Summing divergence gives the formula, subtracting one at the top. Unimodality bounds the positive part by the largest layer.

PROVED. Lemma 4.5 uses tilted layer ratios to bound the deviation from ½ by C(|u−v|+m⁻¹ᐟ²) for comparable halves of size m,m±1 with means u,v normalized by q in [⅛,⅞], for m sufficiently large. The opposite linear Taylor terms cancel. Sampling without replacement gives sub-Gaussian errors of order m⁻¹ᐟ². CHECKED. These norms sum geometrically along a path. The exponential of their sum has bounded second moment without independence. Stopping at the first bad split costs O(Σ_m (m/n) exp(−cm)) over geometric sizes by Cauchy–Schwarz. The paths with no bad split cost O(1/n).

CHECKED by [exact finite tests](../work/2026-12-25/b10/examples.py) with results. At n=1 through 5 and q=1 through 3 the fixed split before random permutation gave the correct rational incoming probability at every nonbottom vertex. This does not check the asymptotic edge bound.

## Limits

I did not rederive the uniform local limit estimates in Lemmas 4.3–4.5. C must be ≥4 since three quarters of coordinates may be saturated. At rank qn−1 a single legal move precludes uniformity.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested. A diagnostic for positive integer block occupations would be adjacent-rank transport preserving conditional weights. Try two blocks with a shared gauge constraint. If increments must be paired or signed, this coupling fails. Even success would also fit abelian labels.
- Counting antichains in products of chains (2026-12-26). PROVED in the source for the large-alphabet regime using this flow and additional counting. ARGUED. The flow alone does not settle the intermediate range.
