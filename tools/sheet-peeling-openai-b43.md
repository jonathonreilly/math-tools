---
name: Submodular tangents and gradient traces on a face
does: Separate submodular tangents on an affine face and recover strong gradient traces when the coordinate speeds are distinct.
use_when: The compared scales obey linear ties and the entropy profile can have a crease there.
kind: multiscale
field: Geometric measure theory and entropy
status: proved
checked: CHECKED by Codex, new flux signs, fixed-coordinate slice argument and tied-speed counterexample. Prior tangent checks as recorded in the library.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bochner-Riesz-Multipliers-in-Three-Dimensions-September-24-2026/Bochner-Riesz-Multipliers-in-Three-Dimensions-September-24-2026.pdf §6, characteristic-plane traces · [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026.pdf) §3, peeling at an affine sheet [TeX lines 631–750](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/build/sections/02-entropy.tex#L631-L750)
found: 2026-12-26
---

## Statement

**PROVED** Earlier result (077, retained from the library). Let $F$ be Lipschitz, coordinatewise nondecreasing and submodular on a full-dimensional convex locally polyhedral domain. Submodularity here includes nonpositive rectangular mixed differences for every admissible pair of distinct coordinate directions with positive increments. Take a relatively open patch $\Sigma$ of an affine subspace in a face. Work inside one stratum of fixed active constraints. Partition the coordinates into ordered groups. For each group except the last require a vector tangent to the sheet, zero on this group and strictly positive on every later coordinate, unrestricted on earlier ones.

At almost every $x$ for intrinsic sheet measure, **every** locally uniform limit of $(F(x+hu)-F(x))/h$ along a dyadic subsequence $h\downarrow0$ on the tangent cone is a sum of functions of the individual groups. If sheet displacement in each group is a fixed vector times a scalar linear form and the nonzero group forms are pairwise nonproportional, each summand is affine along its sheet displacement. A singleton moving nontrivially then has a constant partial derivative in the tangent interior.

**PROVED** Additional trace theorem (078, §6). Take \(n\ge2,\ c_1<\cdots<c_n\), an open interval \(I\), and a nonempty subset of pairs \(j<k\). On the domain
\[
 v\in I,\qquad L_k-L_j\le(c_k-c_j)v
\]
for the selected pairs, let \(f(L,v)\) be locally Lipschitz. In the interior all first partials are nonnegative and locally bounded up to the plane, and **all** distinct-coordinate mixed second derivatives, including those with \(v\), are nonpositive distributions. Write \(\Pi(i,u)=((i+c_ju)_j,u)\), \(V_j=\partial_u-c_j\partial_i\). Through almost every interior offset \(\eta\to0\), \(\nabla f(\Pi+\eta)\) converges strongly in local \(L^1(di\,du)\) to a unique trace \((a_1,\ldots,a_n,D)\), inheriting the derivative bounds. For \(F=f\circ\Pi\),
\[
 F_i=\sum a_j,\quad F_u=D+\sum c_ja_j,\quad
 V_j a_j=-\nu_{jv}-\sum_{k\ne j}(c_k-c_j)\nu_{jk},\qquad
 \partial_i D=-\sum_j\nu_{jv}
\]
with locally finite nonnegative measures and \(\nu_{jk}=\nu_{kj}\). Thus \(V_n a_n\ge\partial_iD\). Along one sequence \(h_l\downarrow0\), at almost every plane point the rescaled increments converge uniformly on bounded parts of the closed cone of offsets satisfying the same homogeneous inequalities to the linear form given by this trace.

## Why it works

**CHECKED** For the added result, smooth on parallel interior planes and put \(q_j=1+c_n-c_j\). Then
\[
 -\sum_jq_jV_j f_j=\sum_{j<k}(c_k-c_j)^2(-f_{jk})+\sum_jq_j(-f_{jv}).
\]
Pure derivatives disappear and each pair enters with positive squared speed difference. Integrate against a nonnegative cutoff and move the tangent derivatives onto it. This controls every mixed mass uniformly, with loss at worst proportional to \(1/\min(1,\min_{j<k}(c_k-c_j)^2)\) for fixed cutoff, first derivative bounds and bounded speeds. To compare two offsets for partial \(\alpha\), first hold their \(\alpha\)-coordinate zero. Integrating along the segment uses only these mixed derivatives and bounds the local \(L^1\) difference by \(C|\eta-\eta'|\). The slice map with that coordinate fixed has full rank, so Fubini and interior mollification give the estimate on a full measure set of such offsets. Translate \(i\) or \(u\) to remove an arbitrary own-coordinate offset, paying also the trace's \(L^1\) translation modulus. Pass to weak measure limits. Average the gradient error on bounded cones, select a summable subsequence, and use Lipschitz compactness and the fixed value at zero to identify the affine limit.

**PROVED** Earlier general tangent argument follows.

PROVED. Mollify inside the domain. Put $\mu_{ij}=-\partial_{ij}F\ge0$ for $i\ne j$. For $i$ in a group and the specified vector $v$, integrate $-\partial_{iv}F$ on a translated sheet patch against a nonnegative smooth cutoff. Integration by parts along $v$ bounds this integral by the Lipschitz constant times the integral of the absolute cutoff derivative. Control earlier terms by symmetry and induction on slightly larger patches. Every later coefficient in $\sum_{j\ne i} v_j\mu_{ij}$ is strictly positive, bounding each cross term.

CHECKED. Average also over a compact set of offsets strictly inside the cone. The rescaled mixed derivative is $h\mu_{ij}(x+hu)$ for a smooth profile. The averaged mass is $O(h)$, summable on dyadic scales. Mollify at radius smaller than the offset margin times $h$ and enlarge the test compact to pass to measures. Positivity and countable exhaustion give zero mixed derivatives in every limit at almost every sheet center. On a convex interior the gradient in each group is constant along the other fibers, so one integrates on its convex projection and extends by continuity.

CITED intrinsic Rademacher differentiation makes the sum linear on the tangent sheet. To isolate one nonzero form, difference in directions killing each other form in turn while varying the chosen form. Add differences to kill the affine right side. The one-variable summand has a vanishing higher distributional derivative, hence is a polynomial. Global Lipschitz growth leaves degree at most one.

## Limits

**ARGUED** Retain both versions. The trace theorem needs a particular domain and distinct speeds. A tie can retain the crease below. Group the tied coordinates first if hypotheses on the grouped function hold. The individual mixed measures need not be unique. The earlier theorem treats more sheets and all dyadic subsequential tangents. Its proof and source attribution were carried forward from the existing card, without a fresh audit of 077.

CHECKED. For $F(x,y)=\max(x,y)$ on the diagonal the tangent retains the crease. The two coordinate forms are identical and no separating direction exists. Group proportional forms first. When all distinct forms are positive on a common vector, exposing successive extreme rays of their cone supplies the directions, provided the coordinate multiples in each moving group are positive. I did not check the source's regularization of entropy profiles.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Untested. For the added estimate try block-label entropies at distinct linear depth speeds and check the flux before taking limits. If a needed pair has identical speeds or a mixed difference is positive, its control fails. No fixed pressure bound follows from the trace alone.

- Yang–Mills (2026-12-22) — ARGUED, untested. Consider entropies of nested measurements at two tied depths. First check submodularity on the same probability law and a separating direction. The log partition function itself has no such sign supplied here. A first tangent also loses a bounded pressure remainder.
- Higher-dimensional projection and Kakeya questions — ARGUED, untested. Group the speeds that remain proportional on the entire binding face before seeking scalar projections.

