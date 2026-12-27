---
name: Compatible homotopy for a product of two finite-stage errors
does: Makes a composite nullhomotopic on a tower when its two factors have unrelated nullhomotopies on each quotient.
use_when: Finite truncations split but chosen primitives do not respect restriction and errors can be made to occur in pairs.
kind: algebraic
field: Homological algebra
status: proved
checked: CHECKED by hand here for graded-split countable towers, including the sign, projection defect and ordered correction. No check of the full analytic lifting estimates.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L7487-L7532 (§13, finite-depth composition and the three-pair correction L7645–7733)
found: 2026-12-27
---

## Statement

**PROVED in the paper's filtered setting. CHECKED algebraic version.** For each integer depth \(D\ge1\) let \(X_D,Y_D,Z_D\) be cochain complexes of modules with chain projections \(\pi\) from depth \(D+1\) to \(D\) admitting graded linear sections. Let degree-zero chain maps \(H_D:X_D\to Y_D\), \(K_D:Y_D\to Z_D\) commute with projections. Suppose
\(H_D=\partial a_D,\ K_D=\partial b_D\)
for arbitrary degree \(-1\) maps, with \(\partial f=df-(-1)^{|f|}fd\). Then \(K_D H_D=\partial c_D\) for a **projection-compatible** choice \(c_D\), hence the inverse-limit composite is nullhomotopic.

## Why it works

**CHECKED.** The primitive \(y_D=K_D a_D\) has mismatch
\[
 \pi y_{D+1}-y_D\pi=K_D z_D=\partial(b_D z_D),\qquad
 z_D=\pi a_{D+1}-a_D\pi,\quad \partial z_D=0.
\]
Put \(q_D=b_D z_D:X_{D+1}\to Z_D\) in degree \(-2\). Take \(v_1=0\) and lift \(v_D\pi+q_D\) along \(Z_{D+1}\to Z_D\) by the graded section to define \(v_{D+1}\). Then \(\pi v_{D+1}-v_D\pi=q_D\). Hence \(c_D=y_D-\partial v_D\) is compatible and \(\partial c_D=K_DH_D\). In split coordinates \(v_D\) is a sum of earlier rectangular corrections padded with zeros. The sections need not commute with \(d\).

**PROVED, use with three pairs.** In the homotopy corner of a projector \(P\), where \(PD_i=D_iP=D_i\), let \(H_i=P-D_i\) be finite-stage errors. Modulo compatible homotopy, \(H_jH_l=0\) gives \(P=D_j+D_l-D_jD_l\). From pair \(i\) route to each of the other two and subtract the ordered two-step route. This avoids routing back through the same auxiliary pair. Commutativity of the \(D_i\) is unnecessary.

**CITED / PROVED.** The projectors use §12 and *Cohomology II* [III] §§57 and 66. §13 establishes the finite product and lifting rules in its quotient. In the truncated version homotopies and chain laws through input degree \(m\) give the limit law only through \(m-1\), since the input differential advances the degree.

## Limits

**CHECKED.** No bound on \(c_D\) follows just from algebra. Padded sums can grow with \(D\). For analytic towers one must verify summability or the paper's estimates for forward maps and their delayed versions. For one factor the mismatch is merely closed and the second primitive is missing.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), no direct pressure application.** A possible use is lifting two successive cochain-level gauge corrections across cutoffs. First test for actual compatible chain maps and a norm bound for the padded sum. Scalar one-sided errors do not supply primitives.
- **ARGUED · Approximation of cohomology on inverse systems (2026-12-27), untested.** Check whether the two defects of a comparison are separately null at every finite stage. Projecting away a nonzero cohomology map already kills the premise.
