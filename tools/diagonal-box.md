---
name: Rational reconstruction from a formal diagonal map
does: Split a rational curve into two tangent directions without assuming either distribution is integrable.
use_when: A formal first-order system is available along the diagonal in a product of projective lines.
kind: construction
field: Complex algebraic geometry
status: proved
checked: Codex checked the recursion, both parity counts and cancellation along each exceptional component.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Integrability-of-split-tangent-bundles-on-rationally-connected-manifolds-September-23-2026/main.pdf §2, formal Cauchy problem, rational reconstruction and removal, Appendix A
found: 2026-12-26
---

## Statement

**PROVED.** Let $C=\mathbb P^1$, $S=C^2$, $\Delta$ its diagonal and $X$ smooth complex projective with a holomorphic direct sum $T_X=E_1\oplus E_2$. Every holomorphic $g:C\to X$ is the diagonal of a holomorphic map $F:S\to X$ with $F_s\in E_1,F_t\in E_2$. The reconstruction step applies to any formal holomorphic map along $\Delta$ into a closed complex submanifold of projective space. Here formal means given locally by Taylor substitution in the completed analytic sheaf with holomorphic diagonal coefficients. One gets a rational map agreeing formally near a nonempty open diagonal patch.

## Why it works

**CHECKED.** In $u=s,v=t-s$ the two tangencies are equivalent to $F_v=P_2(F)F_u$ for the second projector. Starting at $g$, the coefficient of order $k$ on the right determines $(k+1)F_{k+1}$. Uniqueness glues the Taylor systems because the two tangencies are intrinsic.

**PROVED.** Pull back the hyperplane bundle formally with coordinate sections $S_i$, choosing $S_0$ generically nonzero on $\Delta$. Let its diagonal degree be $d$. Twist by $\mathcal O(m,m)$. The order-$k$ quotient of global sections injects into $H^0(\mathbb P^1,\mathcal O(d+2m-2k))$ since the conormal is $\mathcal O(-2)$. The filtration is separated. **CHECKED.** Summing the nonnegative dimensions gives $(m+q+1)^2$ if $d=2q$ and $(m+q+1)(m+q+2)$ if $d=2q+1$. Pick $m$ making this smaller than $2(m+1)^2$. For each $i$ a nonzero ordinary pair of bidegree $(m,m)$ satisfies $AS_0+BS_i=0$. Necessarily $B\ne0$. At a common generic point cancel the full generic normal power of $v$ in both $A,B$. The remaining denominator is a unit there. Hence $-A/B$ realizes the series. Taylor uniqueness for ordinary holomorphic equations restores target membership and the differential identities.

**CHECKED.** Resolve the rational map by point blowups $\mu$. For the resolved map $H$, $(P_1dH)\wedge d(s\circ\mu)=0$. Along any exceptional component write $s\circ\mu-s_0=r^a h$ with $a>0$ and $h$ generically a unit. Cancel $r^{a-1}$ **before** evaluating on tangent and normal vectors at $r=0$. The tangential component of $P_1dH$ vanishes. Repeat for $t,P_2$. Connected exceptional fibres are contracted, giving continuous descent and holomorphic removal.

## Limits

The dimension advantage uses the diagonal conormal and both global coordinate sections. Arbitrary formal series at a point have neither property. Without the tangencies only generic reconstruction is asserted. I did not independently audit the surface resolution algorithm.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. A formal expansion in coupling lacks the global line bundle and decreasing normal degrees. A rational continuation inferred from finitely many coefficients would be unjustified.
