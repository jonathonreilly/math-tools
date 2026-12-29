---
name: Exact penalization on a log canonical face
does: Realize a constrained volume minimum by ordinary klt pairs at finite penalty.
use_when: Stable degeneration is available only off the boundary and a small tilt must preserve an exact vanishing condition.
kind: comparison
field: Birational geometry
status: proved
checked: CHECKED by Codex for the tied-exponent bound and strict objective comparison
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-klt-complements-for-Fano-contractions-September-25-2026/build/sections/constrained-minimum.tex#L104-L383 (§ on exact penalization) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Cartier-sections-for-Fano-type-contractions-September-25-2026/build/sections/E-lc-slices.tex#L537-L604 (§ on common slices, pencil boundary)
found: 2026-12-26
---

## Statement

**PROVED.** On a complex affine Kawamata log terminal (klt) germ $(U,x)$ of dimension $p$, take nonzero ideals $I,J$, rationals $c>0,b\ge1,c'\ge0$. Suppose $(U,I^c)$ is log canonical (lc) with a quasi-monomial lc place centered at $x$, and $A\le a=bA-c'v(J)\le bA$ as functions of valuations, where $A=A_U$ is log discrepancy. On centered quasi-monomial rays with $A(v)=cv(I)$, $a(v)^p\operatorname{vol}(v)$ has a unique minimizing ray. It is the ordinary normalized-volume minimizer of effective rational klt pairs for all sufficiently small positive rational tilts constructed below. Its graded algebra is finitely generated. Here volume is the asymptotic colength of $\{f:v(f)\ge m\}$ divided by $m^p/p!$.

## Why it works

**PROVED.** On a common log resolution average many general members of each ideal with total coefficients $c,c'$, giving boundaries $B_0,B_J$. Write $C=A-v(B_0)$ and $a_D=bA-v(B_J)$. This preserves the zero face of $C$ and $a$ there, with $a_D\ge A/2$. Use boundary $(B_0+tB_J)/(1+tb)$. Normalize the minimizer $u$ by $u(\mathfrak m_x)=1$. Properness and comparison give bounded discrepancy and $C(u)=O(t)$. Retract to the coefficient-one stratum, obtaining $w$ with $C(w)=0$, $a_D(w)\le a_D(u)$ and $u(F)\le(1+K C(u))w(F)$ for all local functions.

The last estimate is the work. Truncate modulo degree $\lceil3w(F)\rceil+1$. In étale coordinates a degree-$M$ polynomial in fixed generators satisfies a fixed-degree equation with coefficient degrees $O(M+1)$. Two powers tie at minimum. Thus its least normal weight as a function of weights is locally drawn from linear forms of slopes $O(M+1)$. **CHECKED.** Its backward coordinate derivative is the largest corresponding exponent among *all* tied minima. This avoids division by the smallest weight. Tangential derivatives make a surviving coefficient a unit, and products of $x_i\partial_{x_i}-j$ remove the other exponents. Each derivative loses at most the discrepancy for the reduced stratum boundary, bounded by a constant times $C(u)$.

**CHECKED.** With $R=1+K C(u)$, ideal inclusion gives $\operatorname{vol}(u)\ge R^{-p}\operatorname{vol}(w)$. The difference $(C+ta_D)(u)-Rt a_D(w)$ is at least $C(u)(1-Kt a_D(w))$. For $Kt\sup a_D(w)<1$ any positive defect contradicts minimality.

## Limits

Constants depend on the resolved germ. Ordinary uniqueness, properness and finite generation by stable degeneration are **CITED** inputs. I did not check those theorems or the complete uniformization over charts.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No direct use. A soft constraint on a gauge field would need a volume comparison with coefficient bounded across all meshes. An extensive Jacobian already breaks this analogy.
