---
name: Clearing orbit denominators before averaging conjugates
does: Replace a product of small cyclotomic denominators by an average with cost nearly linear in the largest multiplicity.
use_when: A modular identity holds at every primitive conjugate and most root orders divide twice the corresponding weights.
kind: algebraic
field: Arithmetic dynamics
status: proved
checked: Finite difference identity, norm test and mean cost (Codex, by hand)
source: https://hexagonmath.org/2612.08278v1 §4.1–4.2 equations (4.2)–(4.5) pp. 13–14
found: 2026-12-26
---

## Statement

PROVED in the orbit argument. CHECKED version. Fix $p\nmid M$ prime and a reduction $\pi:\mathbb Z[\zeta_M]\to\overline{\mathbb F}_p$ sending the primitive root to order $M$. Let $L_i=2-\rho_i-\rho_i^{-1}$ for $M$th roots of orders $h_i>1$. Give them integer weights $1\le n_i\le H$ with sum $n$. Except on $D$ of size $r$, assume $h_i\mid 2n_i$. For cyclotomic integers $U,F$ with conjugate moduli at most $A,B$, suppose
$$\pi\sigma_j(U-F\sum_i n_i/L_i)=0\quad(j\in(\mathbb Z/M)^\times),\qquad \sigma_j(\zeta_M)=\zeta_M^j.$$
If the expression before reduction is nonzero then
$$p\le4^{r+1}\left[A+Bn\left(\tfrac14+\tfrac H3(1+\log(2H))\right)\right].$$

## Why it works

Multiplying $\sum_{a=1}^{h-1}a(h-a)\rho^a$ by $2-\rho-\rho^{-1}$ gives $-2h$ by second differences. Thus $4n_i/L_i$ is integral off $D$. Multiply the expression by $4\prod_D L_i$ to get $W$. Its representative of degree below $\varphi(M)$ vanishes at all $\varphi(M)$ distinct primitive reductions, so $W/p$ is integral. Its nonzero norm yields $p\le\mathbb E_j|\sigma_j W|$.

Summing the second-difference formula over all nonidentity $h$th roots gives $\sum1/L=(h^2-1)/12$. All terms are positive. Restrict to primitive roots and divide by $\varphi(h)$, using $h/\varphi(h)\le2(1+\log h)$ by expanding the squarefree divisor product and bounding $\sum n^{-2}\le2$. This costs at most $H(1+\log(2H))/3$ off $D$. On $D$ remove the corresponding factor from the product, saving $1/4$ relative to the bound $4^r$.

## Limits

The modular condition on all conjugates and nonvanishing over characteristic zero are independent obligations. The source gets conjugate identities from moving punctures and rules out equality by second moments. I did not verify the monodromy, nonvanishing estimates or final orbit classification.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. Even if one discretizes a torus subgroup, Wilson weights at real coupling do not supply these divisibilities.
