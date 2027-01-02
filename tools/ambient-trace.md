---
name: Moving an open trace problem to extension-by-zero coefficients
does: Compute compactly supported traces on an invariant Zariski open even when its own boundary obstructs the fixed-point formula.
use_when: An ambient étale map has a clean outer boundary but restricting the domain creates fixed boundary points.
kind: local-to-global
field: Rigid analytic geometry
status: proved
checked: CHECKED here, stalk bookkeeping and the tangent test, with a correction to p. 20
source: https://arxiv.org/pdf/2612.36460 Introduction p. 1, §§3.2–3.4 and 4.8 pp. 11, 19–20
found: 2026-12-27
---

## Statement

PROVED by the paper, stated in its taut separated finite-dimensional setting. Let $k$ be algebraically closed complete nonarchimedean of characteristic zero and residue characteristic $p>0$, $\ell\ne p$ prime. Let $X/k$ be quasi-compact rigid analytic and $f:X\to X$ étale. On the universal adic compactification require the extended graph projections to differ at every point outside $X$. At each classical fixed point require $1-df_x$ invertible on the tangent space. For a bounded Zariski-constructible $\mathbb Q_\ell$ complex $F$ with $\alpha:F\to f^!F\simeq f^*F$ and Zariski open $j:W\hookrightarrow X$ with $f^{-1}W=W$,
$$\operatorname{str}((f|_W)_!\ \text{via }\alpha\,;\,R\Gamma_c(W,F))=\sum_{x\in W(k),\, f(x)=x}\operatorname{str}(\alpha_x;F_x).$$
Here supertrace means alternating cohomological trace. The action pulls to the graph by its first projection, applies the correspondence, then uses the extraordinary pushforward counit for the second.

## Why it works

PROVED. The ambient categorical trace localizes by the boundary condition. Specialize at a fixed point to its normal cone, which embeds in the tangent space. The inverse cone automorphism also fixes only zero. Dualizing and applying the costalk calculation (Thm 4.1) to the transposed graph gives the ordinary stalk trace.

CHECKED. The invariant open gives a Cartesian square, so $j_!(\alpha|_W)$ lands in $f^*(j_!(F|_W))$ on $X$. Its stalk is zero off $W$ and the original map on $W$. A zero tangent to the fixed locus gives a reduced isolated point by Nakayama. Quasi-compactness of the closed fixed locus gives finiteness.

## Limits

On p. 20 the final display prints an identity map at the intermediate trace and keeps the ambient index on the last sum. Use the extended coefficient map, then restrict to $W$. On a point with $\alpha=2$ the identity would give 1 in place of 2. With empty $W$ the sum must vanish. I did not check the full six-functor or nearby-cycle arguments. No permission to ignore fixed points on the ambient boundary follows.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no application seen. A cohomological supertrace allows cancellations absent from the positive Wilson trace.
