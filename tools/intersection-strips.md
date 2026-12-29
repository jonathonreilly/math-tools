---
name: Lifting subgroup intersections through shared connectors
does: Reduces equality of a quotient intersection to finite connector tests and exact local intersections.
use_when: Two paths can be compared through finitely many discrepancies even though individual peripheral steps are unbounded.
kind: local-to-global
field: Geometric group theory
status: proved
checked: Codex checked the correction of a prescribed pair, the telescoping product and a failure without the intersection test.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virtual-compact-specialness-of-hyperbolic-one-relator-groups-September-25-2026/paper.pdf §14.2–14.4, compatibility tests, exact intersection and finite-path transfer
found: 2026-12-28
---

## Statement

**PROVED in the filling setting. CHECKED abstract criterion.** Let $\pi:J\to\bar J$ be a quotient, use bars for images, and fix $B,C\le J$, $g\in J$. For each $\bar x\in\bar B\cap\bar g\bar C\bar g^{-1}$ assume a sequence of comparisons with chosen $u_0=u_m=g$, $u_i\in J$, and
\[
 \bar\beta_i\bar u_{i+1}=\bar u_i\bar\gamma_i,\qquad
 \bar\beta_i\in\bar B,\quad \bar\gamma_i\in\bar C,\quad
 \prod_{i=0}^{m-1}\bar\beta_i=\bar x.
\]
Each step must either admit lifts with that exact equality at the chosen connectors, or reduce, by removing fixed entry and exit factors, to $\bar q\bar t=\bar s\bar r$ in the image of one subgroup $P$, $q\in Q,r\in R$ for $Q,R\le P$, $s,t\in P$. Require that restoring the factors takes any lifted solution with the prescribed reductions to a step in $B,C$ at the chosen connectors. For each such local test require
\[
 \bar s\in\bar Q\bar t\bar R\Rightarrow s\in QtR,\qquad
 \bar Q\cap\bar s\bar R\bar s^{-1}=\overline{Q\cap sRs^{-1}}.
\]
Then $\bar B\cap\bar g\bar C\bar g^{-1}=\overline{B\cap gCg^{-1}}$.

## Why it works

**CHECKED.** Membership supplies some $q_0t=sr_0$. The difference $\bar q\bar q_0^{-1}=\bar s\bar r\bar r_0^{-1}\bar s^{-1}$ lifts to $a\in Q\cap sRs^{-1}$. Set $q=aq_0,\ r=s^{-1}as\,r_0$. This matches **both** original reductions. Use the same $u_i$ on adjacent steps. Multiplication gives $(\prod\beta_i)g=g(\prod\gamma_i)$, as required.

**PROVED use.** In the geometric application, uniform relative path comparisons and isolated peripheral components supply finite original lists at bounded bypass length. Short steps only require injectivity on finitely many words. For fixed path length first choose possible extension representatives via infinite-order intersection elements, then impose the test at each representative and continue with the actual lifted stabilizer. The resulting finite tree of requests precedes all filling choices.

## Limits

A finite list of pairs still demands whole intersection equalities for those pairs. With $J=\mathbb Z^2$, $Q,R$ the axes, $s=t=0$ in additive notation and quotient $(x,y)\mapsto x+y$, membership holds but the intersection grew from zero to the full line. No finite-word injectivity argument alone controls arbitrary long steps. I did not independently establish the required relative geometry.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), failed as a direct lift.** Block multiplication identifies a change on one fine link with the same change on a different link when the rest are identity. On a commuting subgroup this already reproduces the two-axis failure. Exact compatibility under gauge reduction would require extra data.
- **PROVED · One-relator fillings (2026-12-28), worked.** Exact transfer along bounded paths controls the stabilizers of long segments after quotienting and supplies the acylindricity used in the hierarchy.
