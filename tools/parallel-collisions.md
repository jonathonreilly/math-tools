---
name: Parallel strips forced by collisions with shared coefficients
does: Recover many original planar edges near parallel lines from small restricted sumsets at many dilations.
use_when: A graph sumset bound must give structure on actual incidences even though the edges vary with the dilation.
kind: rigidity
field: Additive combinatorics and Kakeya theory
status: proved
checked: Codex checked the transverse collision bound, edge counts and slope recovery.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-four-dimensional-Kakeya-set-has-full-Hausdorff-dimension-September-24-2026/paper.pdf) §7, planar graph data, flat coefficients, weighted parallel strips and retained-edge rigidity [TeX lines 394–535](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-four-dimensional-Kakeya-set-has-full-Hausdorff-dimension-September-24-2026/build/sections/06a-retained-edge.tex#L394-L535)
found: 2026-12-22
---

## Statement

PROVED. As $h\downarrow0$, write $K=h^{-o(1)}\ge1$. Let $A,B\subset h\mathbb Z^2\cap[-K,K]^2$ have sizes between $1/(Kh)$ and $K/h$. A probability on indices with scalar labels $\kappa$, $K^{-1}\le|\kappa|\le K$, has interval masses at most $K|I|^S$ for $h\le|I|\le1$, fixed $S>0$. For every represented index let $G_\kappa\subset A\times B$ have $\ge h^{-2}/K$ edges, with $x+\kappa y$ on the edges covered by $\le K/h$ squares of side $h$. Under the uniform edge law assume $\Pr(x_1\in I,y_1\in J)\le Kh^2$ for length-$h$ intervals. Then for some represented index and $K_*=h^{-o(1)}$, at least $h^{-2}/K_*$ original edges satisfy
$$
 |x_2-\lambda x_1-c_A|+|y_2-\lambda y_1-c_B|\le K_* h,\qquad
 |\lambda|+|c_A|+|c_B|\le K_*.
$$

## Why it works

PROVED. Round the dilated graph. Refine to two large endpoint sets retaining many actual edges with many three-step walks between every selected pair. Alternating sums of the three edge sums control the unrestricted sumset. Average intersections of these rectangles to fix a reference index and use Ruzsa covering and fixed iterates to control sums of dilates by bounded-length signed sums of products of label ratios. A multiplicative Fourier decay theorem of Orponen, de Saxcé and Shmerkin (CITED), followed by fixed additive convolution, makes such random coefficients have interval masses $\lesssim_e h^{1-e}$ at width $h$ for any fixed $e>0$.

CHECKED central comparison. Sample $m$ edges twice independently from the retained reference law. Sum first and second endpoints with $2m$ independent flat coefficients, using the **same** coefficients on both samples. Given coefficients, at most $K_m/h$ output cells force collision probability $\ge h/K_m$, with subpower $K_m$. If parallel strips of width $w=h^{1-\epsilon}$ capture at most $h^c$ mass, put $q=h^{\epsilon/2},\ \Delta=qw/10$. Either all $m$ first-endpoint differences are shorter than $q$, costing $(h^{-o(1)}q)^m$, or one fixes an axis. If every wedge is $\le\Delta$, the other edges then cost at most $m h^{c(m-1)}$ by conditioning on the primed edges. Make both costs $O(h^3)$ by fixing $m$ large. Otherwise freeze all but the coefficients of a transverse pair. The preimage parallelogram meets $h^{-o(1)}/\Delta$ mesh squares by area and perimeter. Collision costs at most $h^{1+\epsilon/2-2e-o(1)}$, impossible for $e<\epsilon/8$. The rectangle cap rules out near-vertical axes since projecting both strips gives joint mass at most $O(K)(O(K)|\cos\theta|+w+h)^2$.

## Limits

Constants can change by subpower factors. Choose fixed tolerances before a slow diagonal. This need not give positive constant density. I did not verify the external decay theorem or every scalar closure step. Unrelated coefficients across the two copies would lose the conditional collision lower bound.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. The support closure is additive and commuting. A Lie algebra linearization would need a commutator error below the mesh on all retained configurations.
- Inverse projection problems — ARGUED, untested for higher-dimensional targets. Check wedge rank and covering growth together.
