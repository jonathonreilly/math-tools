---
name: Smith exponents from two-parameter minor ideals
does: Read all elementary exponents along arcs from contact orders after resolving one product of ideals.
use_when: A determinant fixes a total order but individual layers can jump in directions away from its factors.
kind: algebraic
field: Representation theory and surface geometry
status: proved
checked: Codex verified the minor valuation argument and a separate two by two example by hand.
source: https://hexagonmath.org/2612.08369v1 Theorems 9.7, 10.1 and 11.1, pp. 38–39 and 45–46
found: 2026-12-26
---

## Statement

PROVED. Here is the matrix form of the argument. Put \(S=\mathbb C[[X,Y]]\), \(\mathfrak m=(X,Y)\). Let a square matrix \(G\) over \(S\) have nonzero determinant equal to a unit times powers of finitely many pairwise nonproportional linear forms \(L\). Take a nonconstant arc \(\gamma=(X(u),Y(u))\in (u\mathbb C[[u]])^2\) on which none of those forms vanishes identically. Write \(h=\min(\operatorname{ord}X(u),\operatorname{ord}Y(u))\), with order of zero infinite. Let \(I_k\) be the ideal of all \(k\)-minors, \(I_0=S\). Put
\[
s_{k,L}=\operatorname{ord}_L I_k,\quad
B_k=I_k/\prod_L L^{s_{k,L}},\quad
\delta_k=\operatorname{ord}_{\mathfrak m}B_k.
\]
Ideal orders are minimum orders of generators. For the increasing Smith exponents of \(G(\gamma)\),
\[
\sum_{i\le k}e_i\ \ge\ \sum_L s_{k,L}\operatorname{ord}_u L(\gamma)+h\delta_k.
\]
For fixed \(k\) equality holds outside at most \(\delta_k\) projective directions of the coefficient pair at degree \(h\). For all arcs at once, principalize \(\mathfrak m\prod_k B_k\) by point blowups. At the lifted point use the exceptional curves and strict transforms of the lines through it, at most two components \(D_a\). Write \(b_{k,a}\) for the order of the pulled-back \(I_k\) along \(D_a\) and \(h_a\) for the lifted arc's order against a local equation of \(D_a\). Then
\[
e_k=\sum_a(b_{k,a}-b_{k-1,a})h_a.
\]

## Why it works

CHECKED by hand. Smith reduction over the arc ring makes the minimum minor order the partial sum. A degree-\(\delta_k\) initial form of one generator of \(B_k\) suffices to attain the bound wherever that form is nonzero. Each \(I_k\) contains the determinant by Laplace expansion, so its residual ideal has no common prime factor and is a unit ideal or primary to the closed point. CITED surface principalization supplies the blowups. In a local domain \(IJ=(g)\ne0\) gives fractional inverse \(g^{-1}J\) for \(I\). Thus one product suffices. The first blowup separates the lines. Subsequent point blowups preserve normal crossings, so each ideal order is the stated weighted sum before differencing.

CHECKED example. For \(G=\left(\begin{smallmatrix}Y&X^2\\X^2&0\end{smallmatrix}\right)\), the determinant is \(-X^4\) and \(I_1=(Y,X^2)\). Arcs \((u,4u)\) and \((u,0)\) give \((1,3)\) and \((2,2)\). PROVED §11.1 exhibits this split in a different matrix with four determinant lines and the same first ideal.

## Limits

The inequality need not determine the exceptional cases. Contact with the original determinant alone misses the first ideal in the example. I did not verify the surface theorem, the rank-six lattice calculation or the representation-theoretic identification of layers.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. A fixed matrix with two formal parameters gives no bound on blowup complexity as the lattice grows.
