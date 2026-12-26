---
name: Restoring deleted edges before replica cancellation
does: Transfer signed replica tests by overlap control and retain positive tail bounds under a disorder change.
use_when: A fourth-order replacement error is order one after absolute summation and the interaction is mean field.
kind: comparison
field: Spin glass universality
status: proved
checked: Diagonal cancellation and restoration order by hand (Codex)
source: https://hexagonmath.org/2612.08053v1 Theorem 1.1, §§2–4, pp. 2–6
found: 2026-12-26
---

## Statement

PROVED. Let $N\ge2$, $r\ge1$ fixed, and draw $r$ independent replicas from the same law on $\{\pm1\}^N$ proportional to $\exp(N^{-1/2}\sum_{i<j}J_{ij}\sigma_i\sigma_j)$. Let $F_\nu$ average also over independent couplings with common symmetric variance-one law supported in $[-b,b]$, $b\ge1$, and $F_G$ use standard normals. For deterministic tests $A$ of $r$ replicas and $R=N^{-1}\sum_i\sigma_i^1\sigma_i^2$,
\[
 |F_\nu A-F_G A|\le C_{r,b}\|A\|_\infty (F_G R^2+1/N),\qquad
 e^{-L_{r,b}} F_G A\le F_\nu A\le e^{L_{r,b}} F_G A\quad(A\ge0).
\]
The overlap expectation uses two replicas.

## Why it works

CITED ideas of Talagrand and Chen. PROVED. Mix the two laws independently on each edge with weight $s$. For a positive test, derivatives of the conditional expectation $g(x)$ after setting that edge to $x$ are bounded by $D_{r,k}N^{-k/2}g(x)$, $D_{r,k}=\prod_{j<k}2(r+j)$ with $j$ starting at zero. Compare $g(x)$ with $g(0)$ by $e^{2r|x|/\sqrt N}$. Matching through degree three and summing gives $|F_s' A|\le L F_s A$.

CHECKED. For a signed test expand through degree five. Only the fourth moment differs. Restore the missing edge in $g^{(4)}(0)$ by centering, at sixth-order cost $O(N^{-3})$ per edge. Under the now common law the fourth derivative divided by $N^{-2}$ inserts a product over $j=0,\ldots,3$ of $\sum_{\ell\le r+j}b_\ell-(r+j)b_{r+j+1}$, $b_\ell=\sigma_i^\ell\sigma_k^\ell$ on edge $ik$. Reduce squares. The constant term vanishes by testing unity at zero interactions, and coefficients sum to zero at all ones. Sum edges first. Each surviving monomial yields $(N^2 R_B^2-N)/2$ where $R_B=N^{-1}\sum_i\prod_{\ell\in B}\sigma_i^\ell$, $|B|=2,4$. The diagonal cancels and even fourth powers of correlations are bounded by squares. Use the positive comparison on $R^2$.

## Limits

The limit transfer in Corollary 1.2 is conditional on Gaussian convergence. I did not check that input. Exchangeable coefficients, complete edge summation and the normalization all matter.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. A diagnostic for a proposed action interpolation. Expand paired tori under one law before taking moduli. The SK square uses every pair of sites, so a sum restricted to plaquettes immediately loses this identity. No Wilson bound obtained.
