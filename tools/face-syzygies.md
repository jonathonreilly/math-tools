---
name: Straightening a polynomially decorated face relation
does: Reduce a weighted syzygy on a directed cycle to a single face generator modulo adjacent exchanges.
use_when: Changing shuffle variables multiplies different orderings by different units.
kind: algebraic
field: Quiver Yangians
status: proved
checked: CHECKED the labelled exchange, annihilator and syzygy reduction by hand.
source: https://hexagonmath.org/2612.08247v2 §2 Exchanging two cuts of a face and §3 coefficients after substitution
found: 2026-12-26
---

## Statement

PROVED. Use distinct vertices of a simple oriented cycle of length $k\ge3$ in a finite loopless quiver with no opposite arrows. Other arrows on these vertices, including chords and parallel arrows, are allowed. Over a field attach $L_\alpha=x_j-x_i+w_\alpha$ to $\alpha:i\to j$. Let $\ell_a$ be the chosen cycle factors, with $\sum\ell_a=0$. Use the free polynomial module on words listing the vertices once modulo adjacent swaps
$$L_{ji}[\cdots ij\cdots]=L_{ij}[\cdots ji\cdots],\quad L_{ij}=\prod_{\alpha:i\to j}L_\alpha.$$
For each $a$ let $v_a$ be the order with only cycle arrow $a$ forward. Multiply $[v_a]$ by the factors of every backward non-cycle arrow to obtain $X_a$. Put $R=\sum_a X_a$. Then $\ell_b R=0$ for each $b$, and
$$\sum_a d_a\ell_a=0\ \Longrightarrow\ \sum_a d_aX_a=d_kR.$$
This works also in a formal completion at a labelled point with extra variables.

## Why it works

CHECKED. Hold all cycle arrows except $a,b$ backward. Their two chains admit interleavings connected by adjacent swaps. Start with the product of all non-cycle factors times $\ell_a\ell_b$ and omit exactly the forward arrow labels in each word. Each exchange preserves the resulting decorated class by the quadratic relation. Thus $\ell_bX_a=\ell_aX_b$, and summing kills $R$. Subtract $d_k$ throughout. Deleting one edge leaves a path so the first $k-1$ factors are independent affine coordinates. Their first syzygies are Koszul pairs (or a unit makes the complex contractible locally). Each pair cancels by the exchange identity.

## Limits

No division by vanishing arrow factors is justified. Repeated colours require symmetrization and the same polynomial module argument can fail. Identifying the entire shuffle kernel needs a CITED multiplicative presentation and completion arguments. I did not verify all model or crystal claims.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Noncommuting Wilson factors do not obey these scalar adjacent exchanges.
