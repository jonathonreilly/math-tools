---
name: Packing subgroup averages by character twists
does: Turns local zero pairings and a global identity into a scalar one-sided inverse with a certified reverse defect.
use_when: A rectangular identity factors through too many coordinates but each coordinate is supported on a small subgroup average.
kind: algebraic
field: Group algebras
status: proved
checked: Codex · Checked the slot orthogonality, reverse sandwich, specialization and matrix units.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-Kaplanskys-Direct-Finiteness-Conjecture-in-Characteristic-Two-September-23-2026/paper.pdf §§3–4, incidence criterion, character twists and reverse defect
found: 2026-12-27
---

## Statement

PROVED · Let $\ell$ be an odd prime and $K$ a finite characteristic-two field containing a primitive $\ell$th root $\zeta$. Let $t$ points have a family of nonempty blocks, each point on $\ell+1$ blocks and incidence girth at least 12. Suppose $0<m<t\le m\ell^2$ and $x_v\in K^m$ have outer products summing to $-I_m$ globally and zero on each block. There is a finitely presented group containing an element of order $\ell$ and $a,b$ in its $K$-algebra with $ab=1\ne ba$.

## Why it works

Glue additive planes $K_v=\mathbb F_\ell^2$ along cyclic groups indexed by blocks, assigning the distinct lines at each point bijectively. In the minimal plane diagram for a collapsed local element, merge consecutive like-labeled neighbors. Point degrees are then at least three, block degrees at least two with one exception, and face lengths at least 12 with one exception. For $E$ edges the sum of vertex and face counts is at most $E/3+(E+1)/2+E/6+1<E+2$. Thus the planes embed in the presented group $N$.

Let $P_v$ average $K_v$, $P=\mathrm{diag}(P_v)$, $U_v=-\ell^2x_vP_v$ columns, $T_v=P_vx_v^\top$ rows. Partitioning the nonidentity elements among the lines gives $UT=I_m$, $UP=U$, $PT=T$. Adjoin a central order-$\ell$ element $z$ to $N$, and set $e=\ell^{-1}\sum\zeta^{-a}z^a$. Assign distinct pairs (slot among $m$, linear form $\alpha_v$ on a reference plane). Adjoin stable letters $\tau_v$ identifying each plane with the reference plane by coordinates, multiplying each image $w$ by $z^{\alpha_v(w)}$ and fixing $z$. These subgroup isomorphisms preserve the base by the HNN construction.

CHECKED · In slot $s(v)$ put $C_{s(v),v}=\tau_v eP_v$, $J_{v,s(v)}=eP_v\tau_v^{-1}$, zeros elsewhere. Conjugated averages in one slot are orthogonal by character summation. Thus $JC=eP$. Put $A=UJ+(1-e)I$, $B=CT+(1-e)I$. Then $AB=I$ and $J(BA-I)C=e(TU-P)$. Only this last expression is specialized on the embedded base by $N\mapsto1,z\mapsto\zeta$. It gives $X^\top X-I_t$, $X=(x_v)_v$, acting as $-1$ on $\ker X\ne0$.

Encode matrices in a direct product with $(C_\ell)^m\rtimes S_m$. If $p$ is the first coordinate character idempotent and $\sigma_i=(1\,i)$ with $\sigma_1=1$, the $\sigma_i p\sigma_j^{-1}$ are matrix units by orthogonality. Add one minus the corner identity to both encoded factors.

## Limits

Never extend the specialization to the stable letters. The torsion is retained. I checked the algebra given embedded planes, not the complete diagram construction. See punctured-lines for the demanding geometric input.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. A finite-dimensional complex transfer matrix cannot have a right inverse with a nonzero reverse defect.
