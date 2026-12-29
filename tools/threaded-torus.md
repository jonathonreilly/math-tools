---
name: Two-term multiplication by Chebyshev threading
does: Replace arbitrary torus skein products by two lattice additions with signed area weights.
use_when: Parallel copies and many crossings obscure cancellations between torus slopes.
kind: algebraic
field: Skein algebras
status: proved
checked: Codex checked the symmetric quantum torus model and the double-crossing constants
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/frohman-gelca-torus.html §§4–6, EW 1.70, EW 2.17, 2.22–23 and 2.27–28
found: 2026-12-28
---

## Statement

PROVED. Work in the Kauffman bracket skein algebra of the oriented torus over any commutative unital ring $R$ with $A\in R^\times$. Use vertical framing and the crossing convention below, with a trivial circle worth $-A^2-A^{-2}$. For primitive $v$ let $X_v$ be the unoriented slope class. Define $X_{kv}=T_k(X_v)$, $k\ge1$, with $T_0=2,T_1=x,T_{k+1}=xT_k-T_{k-1}$, and $X_0=2\cdot1$. Then
$$X_uX_v=A^{\det(u,v)}X_{u+v}+A^{-\det(u,v)}X_{u-v}.$$
The unit and one $X_v$ per nonzero pair $\{\pm v\}$ form a basis. In particular the convention at $(1,0),(0,1)$ gives coefficient $A$ on $(1,1)$.

## Why it works

PROVED. The reduction uses the single crossing for a unimodular pair and the two crossings of its two resolutions. A triangular change from parallel copies works since all positive-degree $T_k$ are monic.

CHECKED. In the twisted lattice algebra $e_u e_v=A^{\det(u,v)}e_{u+v}$, bilinearity of determinant gives associativity. Multiplying $e_u+e_{-u}$ by $e_v+e_{-v}$ gives exactly the two symmetric pairs. For $\det(u,v)=1$, the determinant of $u+v,u-v$ is $-2$, so their product gives $A^{-2}(X_u^2-2)+A^2(X_v^2-2)$. No division by two occurs.

## Limits

The model check assumes the identification of skeins with the symmetric subalgebra. I did not rederive the full topological reduction. At a puncture a peripheral class survives. In characteristic two use the actual unit in the basis.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. Open as a test of reducing winding loops. The flat commuting case has a two-slope description. Try two noncommuting holonomies $U,V$. If a proposed rule identifies contractible commutators with the vacuum, $\operatorname{tr}(UVU^{-1}V^{-1})$ already refutes it for anticommuting unit quaternions, which give $-2$ instead of $2$.
