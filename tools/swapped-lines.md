---
name: Trace detection by swapped projective lines
does: Express a trace-zero congruence at every odd prime power through fixed points of finite permutation actions.
use_when: A conjugacy condition is awkward for individual characters but visible as an involution on pairs.
kind: algebraic
field: Arithmetic statistics
status: proved
checked: Two split counts and normalization by Codex (hand check)
source: https://hexagonmath.org/2612.09532v1 §2, identity D_m and swapped-pair count
found: 2026-12-29
---

## Statement

PROVED. Let $R=\mathbb Z/\ell^m$, $\ell$ odd prime, $m\ge1$, $g\in GL_2(R)$. On pairs of rank-one direct summands of $R^2$ with distinct reductions, let $O$ count ordered pairs fixed by $g$ and $U$ unordered pairs stabilized setwise. Put $\Phi=2U-O$, $\epsilon=(-1/\ell)$ and $\chi=(\det g/\ell)$ in Legendre notation. Then
$$1_{\operatorname{tr}g=0\text{ in }R}=\frac{\Phi}{\ell^{m-1}(\ell+\epsilon)}
+\frac{\epsilon(1+\chi)\Phi}{\ell^{m-1}(\ell^2-1)}.$$
Here $(1+\chi)\Phi$ uses the same signed counts on products with the two cosets of the determinant-square subgroup.

## Why it works

CHECKED. Fixed ordered pairs cancel and each swap contributes twice. Distinct reductions make the two generators a basis, so a swap forces an antidiagonal representative. Conversely trace zero makes $g^2$ scalar. Each line moved modulo $\ell$ supplies one ordered swap upstairs per lift. There are $1+\epsilon\chi$ fixed residue lines, hence $\ell^{m-1}(\ell-\epsilon\chi)$ ordered swaps. The displayed coefficient simplifies to $(\ell+\epsilon\chi)/[\ell^{m-1}(\ell^2-1)]$.

## Limits

Distinct lifts of the same residue line need not span. The formula uses separability at odd primes. This finite identity does not establish the paper's analytic distribution hypotheses, automorphy inputs or sieve constants.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No direct use seen. A trace-zero class in continuous SU(2) has Haar measure zero and the finite counting normalization disappears.
- Lang–Trotter conjecture (2026-12-29), ARGUED, open. Compare the total degree cost of these virtual characters against the required distribution error before multiplying levels.
