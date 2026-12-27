---
name: Stable coefficients below a quadratic degree bound
does: Forces polynomial recurrence in the limiting coefficient sequence if mixed derivatives satisfy an algebraic relation.
use_when: A bivariate expansion has a quadratic edge and the coefficients a fixed distance from it become independent of the order.
kind: algebraic
field: Differential algebra and statistical mechanics
status: proved
checked: CHECKED in this scan by hand for the degree estimate, noncancellation and the first three Ising counts. No kernel check.
source: https://arxiv.org/pdf/2612.38610 §§2–7, Thm. 5, Props. 6–7, Cor. 9.
found: 2026-12-24
---

## Statement

**PROVED.** Let $`G\in\mathbb C[Q][[V]]`$ with $`\deg_Q[V^n]G\le n^2/4`$. For each integer $`j\ge0`$, let $`[V^{2k}Q^{k^2-j}]G=h_j`$ for all sufficiently large $`k`$ depending on $`j`$. If a finite family of distinct $`\partial_Q^a\partial_V^bG`$, $`a,b\ge0`$, is algebraically dependent over $`\mathbb C(Q,V)`$, then for some $`D\ge0`$ and polynomials $`p_d\in\mathbb C[X]`$ not all zero, $`\sum_{d=0}^D p_d(j)h_{j+d}=0`$ for every $`j\ge0`$.

## Why it works

**PROVED.** Use Euler derivatives and a polynomial relation of least total degree in them. Some evaluated first partial derivative of the polynomial is nonzero. At the first nonzero gradient layer $`V^s`$, write the coefficients as $`c_{abd}`$ at $`Q^d`$. Truncate each Euler series below order $`2k`$. At order $`2k+s`$ only one tail can enter. The truncated products have degree at most a fixed constant plus $`((2k-1)^2+(s+1)^2)/4`$, too small to reach $`k^2-j`$ for fixed $`j`$. The remaining identity is $`\sum c_{abd}(k^2-j-d)^a(2k)^b h_{j+d}=0`$. Compare powers of $`k`$. Some coefficient is nontrivial since the two substituted polynomials freely generate $`\mathbb C[k,j]`$ for fixed $`d`$.

## Limits

**CHECKED.** A single leading term at each order does not suffice. All series supported on $`Q^{\lfloor n^2/4\rfloor}V^n`$ are annihilated by $`(4Q\partial_Q-(V\partial_V)^2)(4Q\partial_Q-(V\partial_V)^2+1)`$. The obstruction concerns independent variables. Restriction to a diagonal can lose it.

## Tried on

- Anisotropic cubic Ising pressure (2026-12-24) · **PROVED.** The near-square counts have generating function $`(\sum_{d\in\mathbb Z} z^{d^2})\prod_{m\ge1}(1-z^m)^{-4}`$. Its natural boundary rules out the recurrence. Worked separately on the reduced pressure and its exponential.
- Yang–Mills pressure with the Wilson action (2026-12-24) · **ARGUED.** Test a proposed finite algebraic closure. First check if longitudinal degree is bounded at fixed transverse order. Open, with no such bound supplied.
