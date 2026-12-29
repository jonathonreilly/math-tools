---
name: Boundary-unitary variations of extremal discs
does: Bound a Ricci integral and a volume ratio from a uniform central derivative bound for holomorphic discs.
use_when: A signed Green integral competes with area and pointwise curvature bounds are too weak.
kind: bound
field: Kähler geometry
status: proved
checked: Codex rederived the dilation inequality, radial trace replacement, signs and volume constant.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Canonical-ampleness-of-compact-hyperbolic-Kahler-manifolds-September-23-2026/canonical-ampleness.pdf §§2–6 and §7, uniform volume estimate
found: 2026-12-26
---

## Statement

**PROVED.** Let $(X,k)$ be compact connected Kähler of complex dimension $n\ge1$ with no nonconstant entire curves. Take $D$ bounding $d(f)=|f'(0)|_k^2$ for all holomorphic unit discs (Brody rescaling). For a smooth closed real $(1,1)$-form $q$ and finite-area disc put
\[
 A_q=\pi^{-1}\int_{\mathbb D}q(f',f')\,dS,\qquad
 P_q=2\pi^{-1}\int_{\mathbb D}\log(1/|z|)\,q(f',f')\,dS
\]
with Euclidean area and Hermitian tensor evaluation. Write $R_h=-i\partial\bar\partial\log\det h$. For any smooth Kähler metric $h$ and $\delta>0$, $d+P_q-\delta A_h$ attains a maximum among such discs with any prescribed centre $x$. At a maximizer a holomorphic tangent frame $B$ along $f$, orthonormal for $h$ on the boundary, satisfies
\[
 A_q\ge-d,\quad \log\det(B(0)^*h(x)B(0))=P_{R_h},
\quad
 \operatorname{tr}(B(0)^*k(x)B(0))+
 \langle\operatorname{tr}_h q(f)\rangle_{\partial\mathbb D}
 \le\delta(n-A_{R_h}).
\]
In particular, for $M=\sup_X|\operatorname{tr}_k R_k|$, all finite-area discs satisfy $P_{R_k}\le D+n\log((n+D+M)/n)$. Uniformly for $R_h\ge-h$,
\[
 h^n/k^n\ge e^{-D}\big(n/(2n+D)\big)^n.
\]

## Why it works

**PROVED.** The negative area term dominates the logarithmic weight near the boundary. Compact convergence inside and Fatou on the outer annulus give attainment. **CHECKED.** Dilation $f(rz)$ gives
\[
 0\le\delta(A_h-A_{h,r})\le(1-r^2)d+2\int_r^1 A_{q,s}\,ds/s
\]
where the second subscript restricts the disc radius. Divide by $1-r$ for $A_q\ge-d$. The linear area tail and local submean give $|f'|=O((1-|z|)^{-1/2})$. Combining the supremum and tail on dyadic annuli gives $W^{1,p}$ for $2<p<4$.

**PROVED.** In an initial frame use the boundary metric in the Hardy norm. An orthonormal basis of $H^2\ominus zH^2$ gives the columns of a factor by orthogonality of all shifts. Correct the variations $zb_j$ by a nonlinear $\bar\partial$ solve with right inverse $Tg-(Tg)(0)$. The correction starts at second order. The summed complex parameter Hessian of $q(F_z,F_z)$ is $\partial_z\partial_{\bar z}(|z|^2\operatorname{tr} B^*qB)$. Green's identity gives the boundary mean for $P_q$.

**CHECKED.** Put $N=B^*hB$. For the area Hessian the radial formula is $r^2\langle\operatorname{tr}N\rangle_r+(r^3/2)\langle\partial_r\operatorname{tr}N\rangle_r$. Replace trace by log determinant in the derivative. The error is bounded by $C\|N-I\|_2\|N_r\|_2$ on the circle. Radial energy gives the first factor $o(\sqrt{1-r})$ and the second $O(1/\sqrt{1-r})$ along a sequence. The area integral already has a unique limit. Now $\partial\bar\partial\log\det N$ reads negative Ricci in tensor notation, giving $n-A_{R_h}$.

For $h=k,q=R_k,0<\delta\le1$ bound the central trace by $n+D+M$ and apply arithmetic–geometric mean. Compare with a fixed disc before sending $\delta$ to zero. For $q=-h,\delta=1$ comparison with a constant gives $P_h+A_h\le D$. The $k$ trace is at most $2n+D$ and the $h$ determinant at least $e^{-D}$. The shared frame determinant cancels.

## Limits

No uniform Sobolev constant is asserted. I did not redo boundary factor regularity or the nonlinear existence proof. **CITED.** The passage to ampleness also uses a disc envelope theorem, Monge–Ampère existence and algebraic positivity results.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** Test the radial trace replacement alone on a normalized matrix of seam responses. Require a uniform inverse and total squared Hilbert–Schmidt radial energy on a fixed collar. A diagonal family with a fixed nonzero response repeated once per spatial site already loses that bound. The full disc theorem cannot be applied to the complexified group, which contains entire unipotent curves.
