---
name: Relative Taylor approximation for Wilson trace ratios
does: Certifies a finite-volume thermal log ratio from a finite Gram matrix with explicit accuracy.
use_when: Operator norm approximation is insufficient because the sum over excited levels matters.
kind: computation-to-proof
field: Lattice gauge theory
status: proved
checked: Checked the scalar remainder, chain inequalities and reduction of polynomial features by hand. No Lean replay.
source: https://github.com/adambetka2/solved-conjectures/blob/2b9874b515ca8f6fd8381b28f19ff91f212fc128/yang-mills/proofs/wilson-gram/PROOF.md, Trace bounds and The thermal test
found: 2026-12-27
---

## Statement

PROVED in the note. On a finite periodic rectangular SU(2) spatial lattice of $n$ positive links let $K$ be the Wilson transfer kernel at $\beta\ge0$ including gauge projection and spatial half-weights. Use the same normalization throughout. Set $d\ge0$ integral with $d+1\ge4e\beta$, $\rho=(2\beta)^{d+1}/(d+1)!$, $q=(1-\rho)^n$. Replace each link factor $e^{\beta u\cdot v}$ by $e^{-\beta}\sum_{j=0}^d\beta^j(1+u\cdot v)^j/j!$. Let $G$ be the slice Haar Gram matrix of the resulting weighted, gauge-averaged features. For integer $s>0$ and periodic chain integral $Z_K$,
$$
0\le 2\log\operatorname{tr}G^s-\log\operatorname{tr}G^{2s}-2s\log q-
(2\log Z_K(s)-\log Z_K(2s))\le8sn\,2^{-d-1}.
$$

## Why it works

Taylor remainder on $[0,2\beta]$ gives relative error $\rho\le2^{-d-1}$. Tensoring and the positive gauge and spatial operations give $qK\le A\le K$ pointwise for the new kernel. Multiplication around a periodic chain costs $q^s$ at length $s$. Integrating feature products gives $\operatorname{tr}G^s$. The log error is at most $-4s\log q$. CHECKED reduction. Use $u_4^2=1-\sum_{i<4}u_i^2$ to reduce each link to at most $\binom{d+3}{3}+\binom{d+2}{3}$ monomials. If the original feature vector is $L$ times that list, replacing $L$ by $(L^*L)^{1/2}$ preserves the kernel.

## Limits

The product dimension is still exponential. Strict inequalities admit finite witnesses at fixed size. Equality can require taking a limit. Estimating the remaining integrals is a separate problem.

## Tried on

- Yang–Mills (2026-12-27), CHECKED. At $s=D$, spatial side $2D$, the price is at most $192D^4 2^{-d-1}$. Open. Reject a compressed approximation if it loses the uniform pointwise lower ratio, beginning with antipodes. No bound on the sign of the needed thermal inequality follows.

