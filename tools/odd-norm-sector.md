---
name: Odd multiplicity norm obstruction without complex linearity
does: Extracts a quadratic norm condition from Gram identities even when cyclic order can reverse.
use_when: Incidence intertwines cycle adjacency but individual blocks may conjugate a Fourier frequency.
kind: algebraic
field: Incidence geometry and quadratic forms
status: proved
checked: Codex checked the trace descent, local symbol ratio and odd multiplicity requirement
source: https://hexagonmath.org/2612.08075v2 §7, odd-sector theorem. Local criteria follow in §8
found: 2026-12-26
---

## Statement

**PROVED.** Take a square rational matrix $A$ with row and column sums $k\ge4$ and
$$AA^t=(k-1)I+J-R,\qquad A^t A=(k-1)I+J-C,$$
where $J$ is all ones and $R,C$ are adjacency matrices of disjoint unions of simple cycles. For $d\ge3$ let $m_d$ count the cycles of $R$ of length divisible by $d$. Put $\lambda=\zeta_d+\zeta_d^{-1}$ for a primitive root, $F=\mathbb Q(\lambda)$, $K=\mathbb Q(\zeta_d)$, $\Delta=\lambda^2-4$. If $m_d$ is odd, $k-1-\lambda$ is a norm of a nonzero element of $K$ down to $F$.

## Why it works

**CHECKED.** Both Gram matrices are positive definite, and $RA=AC$. Eigenvalue multiplicities for orders $d\ge3$ give identical cycle counts by descending divisibility. On the rational primitive sector the dot product is the field trace of $q=\perp_j\langle c_j,-\Delta c_j\rangle$ by Fourier orthogonality and $K=F+F\sqrt\Delta$ (the positive weights depend on cycle length). Adjacency makes $A^t$ linear over $F$. Insert any $u\in F$ into the Gram identity and use the nondegenerate trace pairing to obtain $q\simeq\alpha q$, $\alpha=k-1-\lambda$.

Locally, the binary symbol ratio is $(\alpha,\alpha)(\alpha,-\Delta c_j^2)=(\alpha,\Delta)$. Cross-plane terms do not change because determinants scale by squares. Odd multiplicity forces the symbol to be one at every place. **CITED** quadratic local-global norm criterion finishes.

## Limits

**ARGUED.** Even multiplicity removes this obstruction. A determinant over $K$ could be invalid because reversal acts by conjugation. I did not verify the subsequent complete list of local tests, density estimates or computer exclusions.

## Tried on

- **Yang–Mills (2026-12-26), no use seen.** Real Hilbert space transfer identities supply neither the rational form nor odd cyclotomic multiplicity. The obstruction concerns existence of an incidence matrix.
