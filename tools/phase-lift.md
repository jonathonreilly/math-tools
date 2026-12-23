---
name: Recovering a phase matrix from a dense restricted test
does: Transfer rank and entry-error obstructions from a full Fourier matrix to a nonlinear test of inner products on two dense sets.
use_when: The test has one nonzero Fourier coefficient and rows can be shifted along a few common directions.
kind: comparison
field: Combinatorial number theory and matrix rigidity
status: proved
checked: Codex checked second moments, row reuse and an explicit finite sufficient condition
source: https://hexagonmath.org/2612.05886v1 §3, interval matrix lemma
found: 2026-12-22
---

## Statement

PROVED method, CHECKED finite constants. Let $G=\mathbb F_Q^n$, $Q$ an odd prime, $N=Q^n\ge3$, and work over $\overline{\mathbb F}_2$ with $\omega$ of order $Q$. Assume $\sum_t\omega^{-t}f(t)\ne0$ for a scalar function $f$ on $\mathbb F_Q$. Let $A,B$ have densities $\alpha,\beta>0$. Choose $1\le k\le n$ such that
\[
 \frac{2}{\beta}(Q^{-k}+Q^{2-k}/\alpha)+\sum_{i=0}^{k-1}Q^{i-n}<1 .
\]
A rank-$r$ approximation to $(f(x\cdot y))_{A\times B}$ with $E$ wrong entries yields a full approximation to $(\omega^{x\cdot y})_{G^2}$ of rank at most $Lr$ with at most $LQ^k E$ errors, $L=\lceil18Q^k(\log N)^2/\beta\rceil$.

## Why it works

CHECKED. Pick uniform directions $v_i$, $v(c)=\sum c_i v_i$. For uniform $x$ and fixed nonzero $\lambda$, each slice $c\cdot\lambda=t$ supplies $Q^{k-1}$ pairwise independent points $x+v(c)$ when directions are still random. Variance and union over $t$ bound the expected fraction of bad $(x,\lambda)$ by $Q^{-k}+Q^{2-k}/\alpha$. Markov and the dependence bound give independent directions with fraction below $\beta/2$. Pigeonhole a common $\lambda=(v_i\cdot y)_i$ and good rows giving a rectangle of density at least $\beta/(2Q^k)$.

Choose one input row per shift $t$ and output row. Sum with weights $\omega^{-t}$ and divide by the nonzero coefficient. An input error affects at most $Q^k$ outputs. A set of density $\theta$ covers $G$ by at most $\lceil2\log N/\theta\rceil$ translates by the union bound. Take first-hit partitions on each side. Translation of the phase costs row and column scalings only. Sum the zero-extended rectangles.

## Limits

CITED Fourier rigidity is a separate input to the paper. The conversion can lose a large power of $Q$. I did not check its analytic prime distribution estimates.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No evident direct use for continuous Wilson transfer kernels. The exact additive shift law would fail for a generic noncommuting holonomy.
- Matrix rigidity and circuit lower bounds (2026-12-22). ARGUED · Open for other restricted predicates. Check the Fourier coefficient and rank loss first.
