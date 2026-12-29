---
name: A pair of torus bundles invisible to all modular invariants
does: Construct infinitely many nonhomeomorphic pairs with the same Reshetikhin–Turaev invariants by solving a determinant equation locally and obstructing it globally.
use_when: An invariant factors through congruence characters up to an anomaly, or finite reductions are being used to certify integral conjugacy.
kind: counterexample
field: Three-manifold topology
status: proved
checked: Codex derived the arithmetic obstruction and the fundamental group test by hand, without replaying the surgery proof
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/funar-torus-bundles-tqft.html §§3, 5–7, EZ 2.2 and 3.4–3.6
found: 2026-12-28
---

## Statement

PROVED. Put
$$A=\begin{pmatrix}1&21\\21&442\end{pmatrix},\qquad B=\begin{pmatrix}106&189\\189&337\end{pmatrix}.$$
For $j\ge1$ the reductions of $A^j,B^j$ are conjugate in $\mathrm{SL}_2(\mathbb Z/n)$ for every $n\ge2$. No $\mathrm{GL}_2(\mathbb Z)$ matrix conjugates $A^j$ to $B^j$ or $B^{-j}$. Form $M_L$ by gluing $(x,1)$ to $(Lx,0)$ in $T^2\times[0,1]$, with product orientation in that order. The two bundles are nonhomeomorphic yet have equal Reshetikhin–Turaev invariants for every complex modular tensor category with either fixed choice of square root of its global dimension. Different $j$ give distinct pairs.

## Why it works

CHECKED (independent arithmetic argument for the step omitted in §7). Let $U=(B-I)/21$ with rows $(5,9),(9,16)$. Then $\det U=-1$ and $U^2=I+21U=B$. All integral solutions of $PA=BP$ have columns $w,Uw$, by the first column equation. These columns always work by the quadratic relation. For $w=(a,c)^t$,
$$F(a,c)=\det(w,Uw)=9a^2+11ac-9c^2.$$
Off 3 take $(1/3,0)$ modulo each prime power. At 3 take $(1,2)$ modulo 3. Here $F=1\bmod 3$ and $11-18c$ is a unit, so adding a suitable multiple of $3^m$ to $c$ solves the next digit. Combine by the Chinese remainder theorem.

Over the integers, suppose $|F|=1$. In an orthonormal eigenbasis of $U$ write $w=(x,y)$ with respective eigenvalues $\alpha>1,-1/\alpha$. Thus $(\alpha+1/\alpha)|xy|=1$. Replacing $w$ by $U^k w$ preserves integrality and $|F|$, and multiplies $|x/y|$ by $\alpha^{2k}$. Choose $k$ so this ratio lies in $[1/\alpha,\alpha]$. Then $\|w\|^2=|xy|(|x/y|+|y/x|)\le1$. Every integral unit vector gives $|F|=9$, a contradiction.

Both matrices have determinant one and trace 443. By Cayley–Hamilton their $j$th powers are the same linear polynomial in the respective matrices, with nonzero slope since the two eigenvalues are positive and distinct. Integral intertwining therefore descends to $j=1$. The quarter-turn matrix conjugates either symmetric matrix to its inverse. In the semidirect product fundamental group the commutator subgroup is $(L-I)\mathbb Z^2$, of finite index in the fibre. The elements with a positive power in that subgroup recover exactly the fibre. An isomorphism must therefore conjugate the actions up to inversion. Traces grow strictly with $j$.

CITED for this check. Surgery separates a congruence character from a correction governed by Rademacher's $\Psi$ (EZ 2.2). The correction agrees since $\Psi$ is a class function here and changes sign on inversion, hence vanishes on these symmetric powers.

## Limits

The arithmetic works for all moduli, with a different conjugator allowed for each. Equal traces alone do not imply local conjugacy. Outside the symmetric example the anomaly needs a separate check. No assertion is made about arbitrary, noncongruence finite quotients.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct gap use. This refutes a reconstruction of these monodromies from all the indicated characters. It does not refute reconstruction of a positive transfer spectrum from its full moment sequence.
