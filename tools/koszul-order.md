---
name: A second-order cutoff for double Koszul boundaries
does: Eliminate all higher terms of a simultaneous cycle by locating its only possible obstruction in one internal degree.
use_when: A deck-group calculation has two commuting contractions by the same variables and vanishing constant and linear terms.
kind: algebraic
field: Algebraic topology
status: proved
checked: Codex checked the degree shift by resolving the boundary module and tested the sharp first-order obstruction.
source: [Triple cup products and isotopy of product tori in symmetric products of surfaces](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.48/symmetric-product-tori.pdf) · §3.1–3.4, especially Lemma 3.3 pp. 6–7
found: 2026-12-29
---

## Statement

PROVED. Set $R=\mathbb Z[t_1^{\pm1},\ldots,t_g^{\pm1}]$, $x_i=t_i-1$, $I=(x_i)$. Let $A,B$ be free of rank $g$ on $a_i,b_i$. In the full exterior algebra over $R$ use the derivation $\partial b_i=x_i,\ \partial a_i=0$ and $\delta=\sum x_i a_i$. For $C_g=R\otimes\Lambda^g(A\oplus B)$,
$$Z\in I^2 C_g,\quad \partial Z=0,\quad \delta\wedge Z=0
\quad\Longrightarrow\quad Z=\delta\wedge\partial y\quad (y\in C_g).$$
Test the wedge in the untruncated algebra.

## Why it works

CHECKED. Clear Laurent denominators by a monomial. The polynomial coefficients over $P=\mathbb Z[x_1,\ldots,x_g]$ still have order at least two since localization does nothing modulo $(x)^2$. Split by $k$ factors from $B$. Duality via a volume form on $A$ turns the two operations into the two Koszul contractions on $K_k\otimes_P K_k$, up to signs. Give each variable and exterior generator degree one.

With $U_k=dK_{k+1}$, the first kernel is $U_k\otimes K_k$ by Koszul exactness (at $k=0$ use the order condition). The second obstruction is $\mathrm{Tor}_k^P(U_k,\mathbb Z)$. In homological degree $i$ the truncated resolution uses $K_{k+1+i}$. Tensoring with $\mathbb Z$ kills the differential. Only degree $2k+1$ can obstruct. The given terms start at $2k+2$. Take a second preimage, lift along the first differential, then undo the monomial. CITED standard Koszul resolution for the variable sequence.

## Limits

CHECKED sharpness. For $g=1$, $x_1a_1$ satisfies both cycle conditions but all double boundaries are multiples of $x_1^2a_1$. The paper identifies the first-order obstruction via triple cup products. I did not check the full homotopy and smooth isotopy classifications.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no direct use seen. Two linearized lattice identities would have to be exact contractions by one regular sequence. Covariant differences generally fail to commute.
