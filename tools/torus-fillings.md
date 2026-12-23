---
name: Testing free logarithmic transforms by characters
does: Decide freeness of cyclic affine torus fillings and tune the fundamental group of a glued space.
use_when: A monodromy representation leaves an integral quotient on which a translation can be prescribed.
kind: construction
field: Complex geometry and topology
status: proved
checked: Codex checked the dual lattice test and eliminated a meridian in the presentation. Analytic gluing and the homology calculation were not reconstructed.
source: https://alpo.ge/s6.pdf Lemma 5.5, Proposition 5.6, Lemma 7.16 and Theorem 7.17, pp. 56–57 for signs
found: 2026-12-22
---

## Statement

**PROVED** Take a lattice $\Lambda$, $A\in GL(\Lambda)$ with $A^m=1$, $v\in\Lambda^A$. On a disc times $(\Lambda\otimes\mathbb R)/\Lambda$ act by primitive order-$m$ disc rotation and $x\mapsto Ax+v/m$. The cyclic action is free iff for every $1\le k<m$ there exists $\phi\in(\Lambda^\vee)^{A^k}$ with $k\phi(v)\not\equiv0\bmod m$. In particular a common invariant character $\gamma$ with $\gcd(\gamma(v),m)=1$ suffices.

In the paper's application the surviving fibre group is infinite cyclic central before imposing meridian relations. If the entire resulting presentation is
$$\langle c,x,y\mid c\ \text{central},\ xy=c^{l_0},\ x^3=c^{l_1},\ y^4=c^{l_2}\rangle,$$
the group is cyclic of order $|12l_0-4l_1-3l_2|$ (zero denotes infinite). Use $l_j=\gamma(v_j)$ for the two rotations with the same meridian orientation, and the cusp translation $l_0$.

## Why it works

**CHECKED** A fixed point of the $k$th power must be over the centre. Its translation must vanish modulo $\Lambda+\operatorname{im}(1-A^k)_\mathbb R$. This image is rational, so invariant integral characters separate the quotient torus. For the group, substitute $y=x^{-1}c^{l_0}$. The two rows $(3,-l_1),(4,l_2-4l_0)$ have gcd of entries 1. Their determinant gives the answer. At $(0,1,-1)$ the order is 1. Reversing only the final translation gives 7 despite freeness at both ends.

## Limits

Test all powers. For example translation by half a period alone passes the generator test for an order-four disc rotation but fails at its square. A presentation alone gives no homology sphere. The paper also constructs a unipotent cusp filling, controls the common sign via logarithmic drift, computes integral homology (§7.6–7.7), then uses the classification of homotopy six-spheres (CITED in §8).

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No gap application identified. Removing fixed points from an action gives no uniform suppression of the sectors that remain.
- Complex structures on spheres (2026-12-22) — PROVED in the source as a component of its six-sphere construction. For other proposed fillings compute the coinvariants before seeking holomorphic periods.
