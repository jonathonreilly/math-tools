---
name: Recognizing a sum of Koszul complexes by one truncation
does: Detect a chain homotopy splitting from equality in a fourfold rank bound.
use_when: A two-variable free differential module has finite-length homology and reduction modulo both variables is inexpensive.
kind: rigidity
field: Commutative algebra and Floer homology
status: proved
checked: Codex checked the two exact sequences, the equality lifting argument and dimension shifting.
source: [Heegaard Floer homology under torus pinches and knot exterior replacements](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.62/torus-pinches.pdf) · §5.1 Lemma 5.2 pp. 11–12
found: 2026-12-29
---

## Statement

PROVED algebraic step. Let $R=\mathbf F_2[[u,v]]$, $D$ a finite-rank free $R$-module with square-zero differential, $F=H(D)$ of finite length. Forget gradings. For every integer $c\ge1$,
$$\dim_{\mathbf F_2}H(D/(u,v))\le4\dim_{\mathbf F_2}F[(uv)^c].$$
Equality for even one order holds exactly when $D$ is homotopy equivalent to a finite sum of the differential modules $Q$ with basis $x,y,z,t$ and differentials $0,ux,vx,vy+uz$ respectively.

## Why it works

CHECKED. Write $A=H(D/uD)$. Multiplication by $u$ is injective on chains, and kernel and cokernel on finite-length homology have equal dimension. Thus $\dim A=2\dim F[u]$. Similarly reduction by $v$ gives $2\dim A[v]\le 2\dim A$. Use $F[u]\subseteq F[uv]\subseteq F[(uv)^c]$.

Equality forces $vA=0$ and $F[u]=F[uv]$, so $v$ acts injectively on $uF$, yet nilpotently. Hence $uF=0$, and symmetrically $vF=0$. For each basis cycle $x$ solve $dy=ux$. Since $y$ is a cycle modulo $u$, write $vy=dt+uz$. Differentiation and cancellation give $dz=vx$. These lifts map copies of $Q$ to $D$ inducing a homology isomorphism. In the acyclic free cone the cycles $Z$ occur in $0\to Z\to P\to Z\to0$. Dimension shifting and finite global dimension (CITED standard regular ring result) split it. The converse follows by reduction of $Q$.

## Limits

Annihilation of $F$ by both variables alone does not give the lift of $vy$. Equality also constrains homology after the first reduction. I did not check the bordered splitting used to produce $D$.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. Equality in an algebraic rank inequality supplies no small-error stability estimate.
