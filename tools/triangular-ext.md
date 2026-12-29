---
name: Triangular conversion of two stable actions
does: Realize a comparison of two stable actions as the full self-extension calculation for a finite module.
use_when: Two operations on a graded endomorphism space agree at the identity and separate higher degrees.
kind: construction
field: Representation theory
status: proved
checked: Codex · Checked the off-diagonal shift and the two boundary degrees by the cone sequence.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-explicit-counterexample-to-the-Auslander-Reiten-conjecture-September-23-2026/paper.pdf §3 and §8.2. Two-sided calculation in https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Tachikawas-second-conjecture-September-23-2026/paper.pdf §7.2–7.3
found: 2026-12-27
---

## Statement

PROVED · Let $A$ be finite dimensional symmetric over a field of characteristic two, $F$ a finite bimodule projective separately on both sides and $X$ a finite left module. Write $FX=F\otimes_A X$. Underline Hom to quotient by maps through projectives, with $[1]$ inverse syzygy. Take $v:X\to FX$ stable, represented by $v_0$, and embed $X$ in a finite projective $Q$ by $i$. Put
$$
\Lambda=\begin{pmatrix}A&0\\ F&A\end{pmatrix},\qquad
Z=\left(X,(FX\oplus Q)/\operatorname{im}(v_0,i),\iota\right).
$$
The structure map $\iota$ sends $FX$ into the quotient from the first summand. Write $H^a=\underline{\mathrm{Hom}}(X,X[a])$, $V^a=\underline{\mathrm{Hom}}(X,FX[a])$ and $\delta^a:(H^a)^2\to V^a$, $(g,j)\mapsto F(g)v+v[a]j$.

There is a totally acyclic complex $P_Z$ of finite projectives with cokernel at degree zero $Z$ and for every integer $a$
$$
0\to\operatorname{coker}\delta^{a-1}\to
 H^a\mathrm{Hom}_\Lambda(P_Z,Z)\to\ker\delta^a\to0.
$$
If $\delta^0$ is onto with nonzero kernel and all positive $\delta^a$ are isomorphisms, $Z$ is nonprojective and positive Ext into $Z$ and into $\Lambda$ vanishes. Isomorphisms below $-2$ and injectivity at $-2$ also give vanishing in degrees $\le-2$.

## Why it works

PROVED · Lift $v_0$ along a complete resolution $P$ of $X$ with $P_{-1}=Q$. Use the two columns $J(M)=(0,M,0)$ and $E(M)=(M,FM,1)$. The cone of $J(P)\to E(P)$ resolves the displayed quotient. Both columns preserve total acyclicity by adjunction and side projectivity. In the cone endomorphism complex $\mathrm{Hom}(E,J)$ is identically zero. Projection to the two diagonals leaves just $\mathrm{Hom}(J[1],E)$, with cohomology $V^{a-1}$. The differential across the diagonals is the displayed commutator. Complete-resolution comparison identifies self-maps with cohomology against $Z$.

CHECKED · At $a=1$ the obstruction is the cokernel at zero, at $a=-2$ it is the cokernel at $-3$. A failed surjection at $-2$ alone affects $-1$. A surviving degree-zero kernel gives a nonzero stable endomorphism, impossible for projectives.

## Limits

The opposite cross term must actually vanish or be removed by a justified replacement. Abstract maps in individual degrees need one compatible bimodule action. I did not rederive the long bar cochain table in the first source.

## Tried on

- Auslander–Reiten conjecture (2026-12-27) — PROVED in the source with the two twists. The complete calculation also feeds the symmetric transfer in the companion.
- Yang–Mills (2026-12-27) — ARGUED, no use seen. There is no split triangular transfer with a zero reverse direction in the self-adjoint setting unless the forward direction also vanishes.
