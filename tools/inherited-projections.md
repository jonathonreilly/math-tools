---
name: Depth-independent compression of inherited projection products
does: Preserve a Bessel estimate through locally refitted noncommuting projections at different depths with only a logarithmic dependence on the path budget for fixed product length.
use_when: Local fits are nested by inheritance and the total number of labels explodes across disjoint branches.
kind: multiscale
field: Time-frequency analysis
status: proved
checked: CHECKED by Codex, coefficient bounds, binary prefix argument, representative energy and restart factors
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-L3-bound-for-the-trilinear-Hilbert-transform-October-5-2026/paper.pdf §3, columns through compression. See also §5 and §8 on predictors and lifts
found: 2026-12-26
---

## Statement

**PROVED** On a finite dyadic tree rooted at interval \(J\), give each of finitely many labels \(v\) a birth interval \(J_v\) and a measurable column \(\Phi_v=(\varphi_v,\sqrt{\epsilon_v}e_v)\) on it in \(\mathcal H=\mathbb C\oplus\ell^2(V)\). Let \(D\ge2\), \(\|\Phi_v\|_\infty\le D,\ \sqrt{\epsilon_v}\ge D^{-1},\ \sum_v1_{J_v}\le D\) a.e. In each of \(m\ge1\) families a cell \(I\) selects columns with \(I\subset J_v\), and both children inherit all selected labels. Let \(P_I^i\) be orthogonal projection in \(L^2(I;\mathcal H)\) onto their constant-coefficient span, extended by zero.

For finitely many linear maps \(B_\nu\) into Hilbert spaces with \(\sum_\nu\|B_\nu z\|^2\le\|z\|_2^2\) on \(L^2(J;\mathcal H)\), each supported on its own cell \(u_\nu\) in the sense \(B_\nu=B_\nu1_{u_\nu}\),
\[
 \left(\sum_\nu\|B_\nu P^m_{u_\nu}\cdots P^1_{u_\nu}z\|^2\right)^{1/2}
 \le [C(m+1)^C\log(2D)]^{C(m+1)}\|z\|_2 .
\]
Complements on the local cell are allowed by expansion. Freeze all selected families before testing the operator.

## Why it works

**CHECKED** Private coordinates put the evaluation map's singular values in \([D^{-1},D^{3/2}]\). The local projection kernel relative to normalized measure costs at most \(D^5\). Stop when average input norm more than doubles. For a segment rooted at \(K\) of average \(a\), project on each terminal cut onto all first-layer columns used above it in that segment. This preserves every first fit by adding the moments. The representative \(g_K\) satisfies \(\|g_K\|_\infty\le4D^5 a,\ \|g_K\|^2=\langle z,g_K\rangle\). At a point only \(O(\log D)\) ancestors have \(a\) within a factor \(4D^7\) of the dyadic maximal function. Smaller averages sum geometrically. Cauchy–Schwarz in the identity gives \(\sum_K\|g_K\|^2\lesssim\log(2D)\|z\|^2\).

Mark a descendant when the last coefficient vector moves by more than \(D^{-10}a\) from its last marked ancestor. Complete marked generations to refining partitions. Their direct-sum projections are nested in each layer. For \(T\) transitions let \(L=1+\lceil\log_2(T+1)\rceil\). For arbitrary row-dependent prefixes the norm loss is at most \(L^m\). Expand each projection into dyadic blocks of its orthogonal increments. At fixed lengths group equal block tuples and apply the row bound, then Bessel in successive layers. Telescoping the product gives squared increment budget \(m^2L^{2m}\|g_K\|^2\).

**PROVED** Reaching \(T=\lceil[2D(m+1)]^{128(m+1)^2}\rceil\) transitions costs at least \(TD^{-22}a^2\) per unit length by private coordinates. Restart there. Both length and representative energy shrink by a factor at most \(16D^{32}m^2L^{2m}/T<1/2\) on each attempt. Between marks use the last marked product. Coefficient errors on an attempt \(R\) cost at most \(D^{-20}a^2D^3|R|\) in squared row norm by applying Bessel separately to each fixed column restricted to \(R\).

## Limits

**ARGUED** A change in the columns on descendants can break nesting. Count all available labels on a path. A bound for each currently active list is insufficient. The library's varying-input-bessel controls changing inputs under a condition on the adjoints. This estimate places a projection product before rows and keeps the input fixed. I did not audit the full chart construction producing the masks.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Untested. Fit loop-character predictors for the split costs on a nested partition of boundary configurations. Check that all row functionals form a single Bessel family before refitting. Kill this use if the needed label budget or inverse augmentation grows without bound with the cutoff and there is no compensating decay. It cannot by itself bound the fitting residual.
- **ARGUED** Trilinear Hilbert transform beyond the symmetric exponents (2026-12-26) · Test the availability of a square-summable family after dualization in the new exponents. Open here.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Reused the same spacing for every order in the mixed derivative identity. Outcome: PROVED (205)–(209). The ordered cost at stage j grows linearly in j. The spare derivative must remain separated from the others when the component moves. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
