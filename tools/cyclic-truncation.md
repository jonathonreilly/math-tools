---
name: Detecting a split triangle by truncated ranks
does: Convert cyclic exactness into triangle inequalities and recognize a split short exact sequence from equality at every order.
use_when: Reduction modulo a power destroys exactness but both the quotient and the annihilator can be measured.
kind: algebraic
field: Homological algebra and Floer theory
status: proved
checked: Codex checked the snake defect formula and the large-order and single-order equality cases.
source: [A finite set of Dehn fillings determines ungraded Heegaard Floer homology](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.62/finite-dehn-fillings.pdf) · §2 Lemma 2.1 p. 3, §5 Corollary 5.3
found: 2026-12-29
---

## Statement

PROVED. Let $R=\mathbf F[[U]]$ over a field. For a finitely generated $R$-module put
$$\Phi_c(M)=\dim_{\mathbf F} M/U^cM+\dim_{\mathbf F} M[U^c],\qquad c\ge1.$$
In a cyclic exact sequence $A\to B\to C\to A$ the three values satisfy all triangle inequalities. Equality $\Phi_c(B)=\Phi_c(A)+\Phi_c(C)$ for every positive integer $c$ is equivalent to the last arrow being zero and the resulting short sequence splitting over $R$.

## Why it works

CHECKED. For $0\to X\to B\to Y\to0$ the loss from additivity is twice the rank $r_B$ of $Y[U^c]\to X/U^c X$ by the snake lemma. Label the three cyclic images in order $X,Y,Z$. Then half the triangle slack is
$$\Phi_c(Z)+r_B-r_A-r_C\ge0,$$
since $r_A\le\dim Z/U^cZ$ and $r_C\le\dim Z[U^c]$. Equality at all levels implies free rank additivity by division by $c$ and passage to the limit. Hence $Z$ is torsion. Torsion in $X$ lifts to torsion in $A$ and a common power eventually kills these lifts, giving $r_A=0$. Equality forces $Z/U^c Z=0$, hence $Z=0$. Now each cyclic generator of order $U^j$ in $C$ lifts with its relation by $r_B=0$ at $c=j$. Free generators lift without conditions.

## Limits

CHECKED. In the nonsplit sequence $R/U\to R/U^2\to R/U$ with injection by $U$, equality holds for all $c\ge2$ but fails at one. Eventual equality cannot replace every level. I did not check the cited surgery triangle.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. Exactness and integer rank do not survive replacement by weighted transfer traces.
