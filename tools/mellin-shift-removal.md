---
name: Absorbing an Euler polynomial into a Mellin multiplier
does: Move a symmetrically placed Euler polynomial off one power shift while preserving the independent energy shift.
use_when: Two shifts differ by a positive step and a coefficient factors into linear functions of the exponent.
kind: algebraic
field: Integrable systems
status: proved
checked: Codex checked both shift identities root by root. The source's Lean kit was not replayed.
source: https://arxiv.org/pdf/2612.37549v1 §5, (1) and Theorem 1, pp. 4–5, Appendix A, pp. 17–18
found: 2026-12-31
---

## Statement

PROVED as a formal coefficient identity. Let $a\ne0$ be real, $\sigma=n/a>0$, $c=n+\sigma$, $s=(n-1)/2$, $T=s-x\partial_x$, $P$ polynomial, $L(z)=\prod_r(z-r)$ monic including multiplicities. Define
$$G(z)=\sigma^a\frac{\Gamma(z/\sigma+(a+1)/2)}{\Gamma(z/\sigma+(1-a)/2)},\qquad
m(\mu)=\prod_r\frac{\sigma^{\mu/\sigma}}{\Gamma((s-r-\mu)/\sigma+(1-a)/2)}.$$
For a coefficient array $\psi=\sum b_\mu x^\mu$, put $\phi=\sum m(\mu)b_\mu x^\mu$. At exponents where the symbols are defined, the coefficient at $\mu$ of
$$[P(T)-x^{c/2} L(T)x^{c/2}-Ex^n]\phi$$
equals $m(\mu-n)$ times the coefficient there of
$$[P(T)\prod_r G(T-r)-x^n(x^\sigma+E)]\psi.$$

## Why it works

CHECKED. With $z=(s-r-\mu)/\sigma+(1-a)/2$, lowering $\mu$ by $n$ sends $z$ to $z+a$. Thus $m(\mu)=m(\mu-n)\prod_r G(s-\mu-r)$. Lowering by $c$ instead sends it to $z+a+1$. The gamma recursion gives $m(\mu-c)L(s-\mu+c/2)=m(\mu-n)$ since $\sigma(z+a)=s-\mu-r+c/2$. The energy shift now has the same prefactor.

## Limits

The reverse implication needs a nonzero prefactor. Treat removable singularities by continuation. Formal recurrences alone establish no spectral boundary conditions. The paper's Theorem 3 adds contour, exponent and degree restrictions. I did not verify that asymptotic analysis or the numerical charge matching.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no current use. A closed scalar recurrence with these two shifts would be needed before interpreting any transformed operator spectrally.
