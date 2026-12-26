---
name: Gaussian projection of a spin transition amplitude
does: Remove the variance damping exactly and reduce the relative error of a lowest-degree path sum to parity counts.
use_when: A short-time Taylor term is too large because higher orders contain correlated repetitions of the same edges.
kind: bound
field: Gaussian chaos and quantum sampling
status: proved
checked: CHECKED by Codex by an independent Hermite expansion in the Gaussian edge variables.
source: https://arxiv.org/pdf/2612.40968v1 — Appendix B.2–3, (B31)–(B40), Theorem 2
found: 2026-12-26
---

## Statement

PROVED. Let $B$ be an $n\times n$ array of independent standard real Gaussians. Choose row and column sets $R,C$ each of size $2\le m\le n$. For independent uniform sign vectors $x,y$ of length $n$, write
$$F(t)=E_{x,y}\left[\prod_{i\in R}x_i\prod_{j\in C}y_j\,e^{-it x^T B y}\right],\qquad A(t)=e^{-n^2t^2/2}(-it)^m\operatorname{per} B_{RC}.$$
Then $E_B\overline A(F-A)=0$ and for $0<mn t^2\le\kappa<1$,
$$
\frac{E_B|F-A|^2}{E_B|A|^2}=\sum_{\alpha\ge1}\frac{t^{4\alpha}D_{m+2\alpha}^2}{m!(m+2\alpha)!}
\le\frac{\kappa^2}{1-\kappa^2},
\quad D_k=k![z^k](\sinh z)^m(\cosh z)^{n-m}.
$$

## Why it works

CHECKED. Expand each exponential in probabilists' Hermite polynomials $H_j$ using $e^{uz-u^2/2}=\sum H_j(z)u^j/j!$. The constant Gaussian factor over all edges is the displayed damping. Sign averaging retains exactly the multiplicity tables with prescribed odd row and column sets. Degree $m$ consists of bijections, orthogonal to every higher chaos. At degree $k$, a table of counts $a_{ij}$ contributes inverse factorial weight $1/\prod a_{ij}!$ to the squared norm after extracting $t^{2k}e^{-n^2t^2}$. Ordering the edges gives $k!/\prod a_{ij}!$ sequences. Choosing row and column words independently counts $D_k^2$ such sequences.

Coefficientwise $\sinh z/z\preceq e^{z^2/6}$ and $\cosh z\preceq e^{z^2/2}$. Hence $D_{m+2\alpha}\le(m+2\alpha)!((3n-2m)/6)^\alpha/\alpha!$. Pair successive factors in $(m+2\alpha)!/m!$ to bound each series term by $(mnt^2)^{2\alpha}$.

## Limits

The error is in Gaussian mean square, with no pointwise relative guarantee for small permanents. The analytic projection uses the same deterministic squared phase length for all sign assignments. The separate hardness assumptions were not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. A Gaussian weak-field expansion has fluctuating coefficients and a nonquadratic action. Check constant squared phase length and Gaussian orthogonality before importing the damping.
