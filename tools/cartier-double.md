---
name: Separating Cartier smoothness from Frobenius flatness by doubling
does: Turn the difference between ordinary and Frobenius powers of an ideal into two distinct smoothness tests.
use_when: A non-Noetherian ideal splits into products indefinitely but contains an element avoiding all pure power generators.
kind: counterexample
field: Commutative algebra in positive characteristic
status: proved
checked: CHECKED by hand the annihilator computation, relative Frobenius and finite-stage monomial obstruction.
source: https://arxiv.org/pdf/2612.36809v1 pp. 1–4 Lemmas 2–3 and Theorem 1
found: 2026-12-29
---

## Statement

PROVED. Let $p$ be prime and $R\to S=R/I$ a surjection of Cartier smooth $\mathbb F_p$-algebras. This means the cotangent complex over $\mathbb F_p$ is a flat module in degree zero and inverse Cartier $\Omega^i\to H^i(\Omega^\bullet)$ is an isomorphism in every degree. Then
$$A=R\times_S R=\{(a,b):b-a\in I\}\text{ is Cartier smooth}\iff I^2=I.$$
If $R$ is a domain with flat Frobenius, then $A$ has flat Frobenius iff $I^{[p]}=(r^p:r\in I)=I$. The latter test needs no Cartier assumption.

## Why it works

PROVED. The split projection makes $I/I^2$ a summand of the pulled-back differentials. If flat, its tensor square injects into $(R/I^2)\otimes_R(I/I^2)$ with zero image since $I$ annihilates it. Over reduced $R$ it vanishes (CITED Lazard, express a flat module as a filtered colimit of finite free modules and test a pure tensor square). Conversely idempotence kills $L_{S/R}$ by transitivity and surjectivity. CITED derived tensor and excision results then kill $L_{A/R}$ for the diagonal. Tensor the exact difference sequence $0\to A\to R\oplus R\to S\to0$ by flat exterior powers over $R$. Naturality and surjectivity on forms transfer the Cartier isomorphisms to the kernel.

CHECKED. For $0\ne r\in I$ both $(r,0)$ and $(r^p,0)$ have annihilator $0\times I$. Flat Frobenius must carry the former annihilator onto the latter, giving $I^{[p]}=I$. Conversely in coordinates $R\oplus I$, relative Frobenius is identity on the first summand and injective with image $I^{[p]}$ on the second by flatness on $R$. Thus absolute Frobenius is a flat base change when equality holds. The zero ideal is immediate.

## Limits

PROVED witness. At level $n$ take a polynomial ring over $\mathbb F_p$ with one variable per binary word of length $n$. Send $x_w$ to $x_{w0}x_{w1}$. Take the direct limit and the augmentation to $\mathbb F_p$. The hypotheses pass to the limit. CHECKED. Distinct monomials stay distinct, every variable splits, and the original variable remains squarefree forever. Membership in the ideal of $p$th powers would be witnessed at a finite stage, impossible. I did not independently rebuild the derived excision result.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no use seen. Ordinary idempotence in positive characteristic has no evident transfer-operator consequence.
