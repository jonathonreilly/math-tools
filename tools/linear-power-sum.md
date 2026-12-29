---
name: Binary addition of powers with quadratic relations
does: Combine two powers into one using a finite graded extension and realize the added symbols by commuting linear matrix pencils.
use_when: A later step needs low-degree equations even though the current identity has high degree.
kind: construction
field: Algebraic geometry
status: proved
checked: Codex · Checked the exchange argument, pencil trivialization and linear substitution rule. The index proof is separate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Commuting-Division-Coefficient-Forms-and-the-Artinian-Eisenbud-Green-Harris-Conjecture-September-23-2026/paper.pdf §5.1–5.2 and §8, Veronese lemma and induction step
found: 2026-12-27
---

## Statement

PROVED · For $b\ge2$, take a field with primitive $b$th root $\zeta$ and a commutative graded algebra $A$ with $u,v\in A_1$. Adjoin degree-one $T_\alpha$ for all $b$-tuples of nonnegative integers of sum $b$. Put $D_j=T_{b e_j}$ for $0\le j<b$, $z=b^{-1}\sum D_j$. Impose
$$
T_\alpha T_\beta=T_\gamma T_\delta\quad(\alpha+\beta=\gamma+\delta),\qquad
D_j=z-\zeta^j u,\qquad T_{(1,\ldots,1)}=v.
$$
The quotient is finite as an $A$-module and satisfies $z^b=u^b+v^b$.

Over $\mathbb C$, for indeterminates $u,v$ there is a simultaneous solution by commuting homogeneous **linear matrix polynomials** of size $e=b^b$ with scalar inputs $uI,vI$. It is available in a family over the degree-zero Picard variety described below. A chain of such additions realizes a sum of any finite number of powers using a fresh tensor factor at each link.

## Why it works

CHECKED · In any product of symbols, exchange a unit of excess in one factor with a missing unit in another until the first factor is correct, then freeze it and continue. This gives $T_\alpha^b=\prod D_j^{\alpha_j}$. Hence $v^b=\prod D_j=z^b-u^b$. First $z$, then all other symbols, are integral. This argument makes no assumption that the new algebra is a domain.

PROVED · In $\mathbb P^{b-1}$ normalize the inverse image of the line $p_j^b=z-\zeta^j u$ under coordinate powers, interpreting $u,z$ as the two parameters of the image. Put $s=u/z$, $t=s^b$. Independent valuations of $(1-\zeta^j s)/(1-s)$ give degree $b^{b-1}$ over $s$. The map to $t$ has index $b$ at $0,1,\infty$. Base change by $d^b=t(t-1)/(t-2)$ and normalize. Ramification at $2$ ensures disjointness, and the other three indices cancel. The new curve $C$ is an étale cover of the auxiliary curve with group $G=(\mu_b^b/\mu_b)\rtimes(\mathbb Z/b)$, using diagonal scalars and cyclic permutation. The pulled-back degree-$b$ monomials are sections of a genuinely linearized $L$ of degree $e$. Now $v=\prod p_j$ and $u,v$ give a base-point-free pencil $\pi$.

CHECKED · With $g(C)-1=e(b-2)$, generic $A_0\in\mathrm{Pic}^0 C$ makes $A_0 L^{b-2}$ acyclic by degree and Riemann–Roch. Thus $\pi_*(A_0 L^{b-1})(-1)$ is acyclic. Evaluation identifies the untwisted pushforward with a trivial rank-$e$ bundle. Multiplication by the sections gives linear pencils over the two base coordinates preserving all identities. Substitution is valid if both inputs commute and centralize the new matrix factor.

## Limits

The number of symbols per link is $\binom{2b-1}{b}$ and tensor sizes multiply. Individual matrix coefficients need not commute. Matrices alone do not give division. For descent §8 assigns an output character $\lambda$ to each link, requiring input characters $\lambda\chi,\lambda\psi$ for the transport characters of $u,v$. Work backwards from trivial final character.

## Tried on

- Eisenbud–Green–Harris (2026-12-27) — PROVED use in descending degrees. Earlier rows stay consequences of quadrics even when the next degree is smaller.
- Yang–Mills (2026-12-27) — ARGUED, no use seen. Already one link multiplies auxiliary dimension by $b^b$ with no positivity or trace normalization.
