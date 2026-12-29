---
name: Dyadic quarter-turn rigidity for flat Fourier values
does: Force the ratio of two quarter-shifted character values to reduce to one at every place over two.
use_when: A cyclic Fourier spectrum has fixed norm and descent assigns its frequencies to odd-order cosets.
kind: rigidity
field: Finite Fourier analysis
status: proved
checked: Weighted valuation, equality case and odd-root separation by Codex
source: https://hexagonmath.org/2612.07921v1 §5, Dyadic residues and Same coset across a quarter turn
found: 2026-12-26
---

## Statement

PROVED. Let $d=2^a$, $a\ge2$, $z$ a primitive $d$th root, $G$ finite abelian of odd order and $\chi$ a nontrivial character. For $b_{jx}\in\{1,-1,i,-i\}$ set $Y_k=\sum_{j=0}^{d-1}\sum_{x\in G}b_{jx}z^{kj}\chi(x)$. If $Y_k\overline{Y_k}=N$ for every $k$ and the same positive integer $N$ with $v_2(N)\le a$, then $Y_{k+d/4}/Y_k$ is a unit of residue one at every place above two in $\mathbb Q(z,\chi)$.

## Why it works

Set $\pi=1-i$. Subtracting 1 from each coefficient does not affect the sum, so the polynomial $F(Z)=\sum b_{jx}\chi(x)z^{kj}Z^j/\pi$ is integral. Multiply by its coefficient conjugate at $Z^{-1}$ modulo $Z^d-1$. All $d$ evaluations give $N/2$. Write the degree $<d$ representatives in $T=Z-1$ as $f,g$. Then $fg=N/2+((1+T)^d-1)Q$ with integral $Q$.

CHECKED. Normalize $v(2)=1$. The Gauss valuation $W=\min_j(v(f_j)+j/4)$ is additive on products by rescaling. The relation has value at least $a-1$ since $v_2\binom dj=a-v_2(j)$ and $j/4-v_2(j)\ge-1$. Hence $W(f)+W(g)\ge v(N/2)=v(f_0)+v(g_0)$, forcing equality termwise. At $T=z^{d/4}-1$ of valuation $1/2$, every nonconstant term divided by $f_0$ has positive valuation.

## Limits

If an automorphism multiplies $Y_k$ by $\rho^{r_k}$ with $\rho$ of odd prime order, it permutes the dyadic places. The quotient of the transformed ratio by the old ratio reduces to one, forcing equal exponents modulo that prime. The descent supplying this action and the classification computations were not checked. The trivial character removes the initial division argument.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Wilson Fourier coefficients lack the flat cyclotomic norm.
- Circulant quaternary Hadamard conjecture (2026-12-26) · ARGUED, open beyond the covered families. Test whether additional shifts force more occupancy than Parseval permits.
