---
name: Projected overlap of two half-box kernels
does: Certifies an upper bound on a gluing cost by optimizing an observable of two boundary slices.
use_when: The mixed box is available and its two artificial interfaces swamp a small bulk signal.
kind: bound
field: Positive integral kernels
status: conditional
checked: Codex derived the inequality, loss and local expansion by hand. The required interacting trial is open.
source: https://github.com/Jehu-Lara/yang-mills/blob/128eead22451eaf123e01aa6a4a3ad0e70166c7b/G24/paper/uniform-gap-excess.tex L128–149 for the gluing idea. Scan §5 for the projection applied to the mixed trace in opus56-pressure-run.md §3.2.
found: 2026-12-25
---

## Statement

CHECKED. On a common measure space take strictly positive real $a,b\in L^2$. Put $p=\log(\int b^2/\int a^2)$, $R=\log(\int b^2/\int ab)$. For example $a,b$ are symmetric kernels of $A^{l/2},B^{l/2}$ on pairs of slice variables for even $l>0$, with $A,B$ positive transfers. Put $P=b^2/\int b^2$ and $M=ab/\int ab$ as densities. For a finite measurable partition $J$, omitting null cells,
\[
 p\le 2R-\log\sum_j M(J=j)^2/P(J=j).
\]
More generally a real $g\in L^2(P)$ with $\int abg\ne0$ gives
\[
 p\le U_g=\log\frac{(\int b^2)(\int b^2 g^2)}{(\int abg)^2}.
\]

## Why it works

CHECKED. Project $a/b$ in $L^2(P)$ onto the span of $g$, or onto functions constant in each cell. The squared projection norm is a lower bound on $e^{-p}$. With partition data the loss in this squared norm is precisely $\mathbb E_P\operatorname{Var}(a/b\mid J)$. Refining the partition improves the certificate. For differentiable positive families with dominated derivatives and $a_0=b_0 g_0$, the coefficient of $s^2$ in $U_g-p$ is the variance under normalized $a_0^2$ of $\partial_s\log(a_s/b_sg_s)|_0$, by differentiating the normalized vectors.

## Limits

CHECKED. Full resolution is circular if it requires computing $a$. When $a/b$ is a product of $m$ independent factors under $P$ with second moments one and means $c<1$, keeping only $j$ costs $2(m-j)\log(1/c)$ despite complete independence. Small raw correlations do not control the error.

## Tried on

- Yang–Mills (2026-12-25) — ARGUED, open. Compare a joined time circle with two unjoined circles using spatial transfer on common link coordinates. Try a product of collar factors at both seams. Reject termwise control if the variance of the residual first derivative is extensive. A perfect trial still includes any genuine neutral massless sector.
