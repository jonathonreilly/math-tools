---
name: Sum variable ranks after diagonalizing quiver links
does: Evaluate the grand sum of an open or cyclic Hall–Littlewood chain, including the exact winding factor.
use_when: A node rank bounds partition length while adjacent kernels use the same orthogonal basis.
kind: counting
field: Symmetric functions and supersymmetric indices
status: proved
checked: Codex checked the rank shift and independent multiplicity sum analytically.
source: https://arxiv.org/pdf/2612.41172v1, Appendix B.1, printed pp. 48–49, (B.1)–(B.8)
found: 2026-12-26
---

## Statement

PROVED for the unframed chains in (B.2)–(B.6). Take \(K\ge1\) ordered nodes on a directed cycle or path with free ends, a common \(0<t<1\), node weights \(f_i\) and link weight \(h\) formal. Sum over all ranks \(r_i\ge0\) with weight \(\prod f_i^{r_i}\). At node \(i\), integrate \(r=r_i\) circle variables with
\[
d\mu_r=\frac1{r!(1-t)^r}\prod_a\frac{dz_a}{2\pi i z_a}
\prod_{a\ne b}\frac{1-z_a/z_b}{1-tz_a/z_b}.
\]
Multiply over directed links \(w\to z\) the kernels \(\prod_{a,b}(1-th z_a/w_b)/(1-h z_a/w_b)\). The answer is
\[
\prod_{i=1}^K\prod_{j\ge0}(1-f_it^j)^{-1}
\quad\text{times}\quad
\begin{cases}1&\text{path},\\
\prod_{j\ge1}(1-(\prod_i f_i)h^{Kj})^{-1}&\text{cycle}.\end{cases}
\]

## Why it works

CITED Hall–Littlewood Cauchy expansion puts \(h^{|\lambda|}b_\lambda P_\lambda(z)P_\lambda(w^{-1})\) on each edge, summed over partitions, with \(b_\lambda=\prod_{j\ge1}(t;t)_{m_j}\) and \((t;t)_l=\prod_{a=1}^l(1-t^a)\). Node orthogonality matches adjacent labels and pays \(1/[b_\lambda(t;t)_{r-\ell(\lambda)}]\) for length at most \(r\). An absent edge means the empty partition. CHECKED on a cycle all \(b_\lambda\) cancel. Shift each rank down by the common length, sum the free ranks by the geometric product identity, then sum each part multiplicity \(m_j\) with ratio \((\prod f_i)h^{Kj}\). This also explains why the first extra term needs rank at least one everywhere.

## Limits

Extra insertions alter the diagonal matrix element. The zero-flux decorated link (B.7) requires another identity. I did not check that identity, localization, or the proposed duality.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no direct use. The ranks here vary and there are no branching vertices. In a Wilson surface expansion, test one branching Haar integral. More than one surviving label or intertwiner destroys the single-partition formula.
