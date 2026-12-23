---
name: Smoothable dual extension for border rank
does: A list of coefficient functionals on a smoothable quotient becomes one symmetric tensor with exact border rank twice its length.
use_when: A sparse description is available but the multiplication table is exponentially large.
kind: algebraic
field: Apolar geometry and tensor rank
status: proved
checked: Perfect pairing, deformation and flattening argument by Codex (hand check)
source: https://hexagonmath.org/2612.05809v1 §8, Proposition 8.1, Lemma 8.2 and Theorem 8.3, pp. 32–35
found: 2026-12-22
---

## Statement

PROVED. Over $\mathbb C$ take nonzero finitely supported coefficient functionals $g_1,\dots,g_l$ on $S=\mathbb C[x_1,\dots,x_n]$. Set $I=\{p:g_i(pu)=0\ \forall i,u\in S\}$, $C=S/I$, $b=\dim C$, $D=1+\max\deg g_i$ using the highest supported monomial. Define $F$ on the polynomial ring with additional $w_i$ by $F(w_i x^\alpha)=g_i(x^\alpha)$ and zero on all other monomials. For $d\ge2D$ define symmetric tensor entries by $F(y_{i_1}\cdots y_{i_d})$, $y=(1,x_1,\ldots,x_n,w_1,\ldots,w_l)$. Every flattening into $a,d-a$ slots with $D\le a\le d-D$ has rank $2b$. If $C$ is the special fibre of a finite free algebra over a discrete valuation ring with split generic fibre of length $b$, both ordinary and symmetric **border** ranks equal $2b$.

## Why it works

CHECKED. Map coordinates into $C\oplus C^*$ with $(c,u)(c',u')=(cc',cu'+c'u)$, sending $w_i$ to $(0,g_i)$. Contractions span the dual by definition of $I$. The functional $(c,u)\mapsto u(1)$ gives perfect pairing $u(c')+u'(c)$. Both word maps surject by padding with units. In a split generic basis the dual ideal consists of independent square-zero directions. Replace $\epsilon_i^2=0$ by $\epsilon_i^2=t^M\epsilon_i$ with $t$ a uniformizer. Large $M$ clears all poles and makes the change vanish on reduction. The generic algebra now splits into $2b$ points, giving a sum of $2b$ weighted powers. Entries specialize even when the summands have poles.

## Limits

The upper bound needs a smoothing. Equal border rank does not assert equal exact rank. For ordinary polynomial coefficients account for multinomial factors. I did not check every machine, grid or uniqueness claim in the paper.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Degenerations allow arbitrarily ill-conditioned cancellations with no trace control.
- Symmetric versus ordinary tensor rank (2026-12-22) — PROVED test class for border ranks. It says nothing about a general equality for actual ranks.
