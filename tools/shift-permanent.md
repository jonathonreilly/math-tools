---
name: Gram permanents for shifted and multiscale Fourier products
does: Control shifted products from above by bounded sum multiplicity and products at different radii from below by permutation diagonals.
use_when: Several Fourier factors come from the same set with different phases or radial weights.
kind: comparison
field: Additive combinatorics
status: proved
checked: CHECKED both orbit multiplicities and the polar excision exponent by hand. Later numerical thresholds not checked.
source: https://github.com/pxawtyy/math/blob/8cfa7f518609080d224b51427bc765d32bd3c69a/Erdos28/papers/paper12/paper12.pdf Theorems 2.1 and 5.10, pp. 3–5, 23
found: 2026-12-28
---

## Statement

PROVED. Let $\varnothing\ne A$ lie in a finite abelian group, $f(\xi)=\sum_A\xi(a)$, $\gamma=f/|A|,\ Z=|f|^2/|A|$. If every sum has at most $K$ unordered $h$-multiset representations, $h\ge2$, then for arbitrary shifts in the dual group
\[
E_\xi\prod_{j=1}^h Z(\xi+\alpha_j)\le K\,\operatorname{per}[\gamma(\alpha_j-\alpha_l)]_{j,l}.
\]
For $a,b$ copies of two shifts the permanent is $a!b!\sum_{j=0}^{\min(a,b)}\binom aj\binom bj|\gamma(\alpha-\beta)|^{2j}$.

PROVED (different regime). For $A\subseteq\mathbb N$, $f(z)=\sum_A z^a$, assume an eventual basis of order $h\ge3$ with bounded representation count, $f(r^2)\asymp(1-r^2)^{-1/h}$ and $(1-r^2)\int|f(re^{i\theta})|^{2h}d\theta/(2\pi)=O(1)$. For $1\le k<h$, $r_i=e^{-s_i}$, $s_i$ fixed positive multiples of $s\downarrow0$, the normalized circle integral of $\prod_{i=1}^k |f(r_i e^{i\theta})|^2/f(r_i^2)$ outside $|\theta|\le s^{1-1/(2h)}$ is at least $\operatorname{per}[f(r_i r_j)/\sqrt{f(r_i^2)f(r_j^2)}]-o(1)$.

## Why it works

CHECKED. Parseval groups the shifted product by total. Each multiset contributes a phase permanent divided by its stabilizer $d=\prod m_i!$. Cauchy over multisets costs $K$. Replace $d^{-2}$ by $d^{-1}$, then sum squared permanents over ordered columns and divide by $h!$. Expanding both permutations leaves the relative permutation and the Gram matrix. For radial inputs all surviving terms are positive. Retain distinct tuples and their permutations. Coincidences lose a factor $O(s^{1/h})$ relatively, and Hölder on the deleted arc loses $O(|\mathrm{arc}|^{1-k/h})$ after normalization.

## Limits

ARGUED. The upper bound uses a cap on unordered representations. The lower bound uses positivity, fixed scale ratios and k strictly below h. Neither is generic for complex signed coefficients.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Untested. Try a character expansion only after a multiplicity bound. Tensor powers of the SU(2) doublet already have growing singlet multiplicity, killing a uniform naive version.
- Erdős–Turán on additive bases (2026-12-28) · PROVED necessary correlations for bounded representations. Compare against a candidate with independent scale bands.
