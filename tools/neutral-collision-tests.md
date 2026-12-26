---
name: Neutral test pairs for logarithmic collisions
does: Extracts a local singular coefficient by matching increments to an independent plane law while keeping absolute exterior observations.
use_when: The field is locally defined only up to a constant and a rescaling logarithm would multiply an unknown modulus of continuity.
kind: local-to-global
field: Planar random distributions
status: proved
checked: CHECKED by Codex by the mixed derivative test, the order of the limits and the cancellation with variable coefficient. The construction of all stopping couplings was not independently verified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Gaussian-free-field-limit-of-integer-Lipschitz-heights-with-two-arc-boundary-data-October-6-2026/paper.pdf §§9–10, boundary references, collision coefficient and moment recursion | https://github.com/openai/math/blob/25d68c071b/preprints/Gaussian-free-field-limits-of-weighted-integer-Lipschitz-heights-October-6-2026/paper.pdf §7, collision coefficient
found: 2026-12-22
---

## Statement

**PROVED.** Use integer-height units. Let limiting moment functions \(T_j\) be separately harmonic off coincident points and near a pair have form
\[
 T_j(x,y,\mathbf z)=R(x;y,\mathbf z)-\log|x-y|\,L(y,\mathbf z)
\]
with \(L\) continuous and \(R\) uniformly Lipschitz in the first variable locally through the collision with spectators separated. Suppose smooth disjoint smearings converge in mixed moments. For two smooth compactly supported zero-integral tests \(\alpha,\beta\) on disjoint disks, rescale about \(y_0\) as \(\alpha_r(x)=r^{-2}\alpha((x-y_0)/r)\) and likewise for \(\beta\). Require a nonzero pairing
\(J=\iint\alpha(u)\beta(w)\log(1/|u-w|)\,du\,dw\).
Suppose, for each fixed separated product \(F\) of radial unit spectator averages, the two discrete smearings can be coupled to plane versions independent of \(F\), agreeing except with probability \(O(r^\gamma)+o_{\delta\to0}(1)\), \(\gamma>0\). Assume \(L^4\) norms \(O(\sqrt{1+|\log r|})\) for both versions and \(O(1)\) for \(F\) in the mesh limsup. Let the plane pairing tend to \(vJ/(2\pi)\) at each fixed \(r\). Then
\[
 L(y_0,\mathbf z)=\frac{v}{2\pi}T_{j-2}(\mathbf z),\qquad T_0=1 .
\]

## Why it works

**CHECKED.** Horizontal derivatives of radial unit bumps at distinct horizontally aligned centers work. The mixed derivative of the log kernel there is nonzero. Hölder with the failure indicator costs \(O(r^{\gamma/4}(1+|\log r|))\). Take mesh to zero before shrinking \(r\). Harmonic averaging evaluates the spectators. In the expansion the \(\log(1/r)\) term integrates to zero in \(u\) **at every fixed \(w\)**, even with \(L(y_0+rw,\mathbf z)\). Subtracting \(R(y_0;y_0+rw,\mathbf z)\) costs \(O(r)\). Divide the remaining limit by \(J\).

**PROVED application.** A stopped outer circuit leaves the spectator heights readable by paths from a known boundary anchor. Couple the untouched inside to the plane with the same plane marginal for every exterior record. To recover absolute spectators from increments, pick \(N\) distinct points on a constant boundary arc with value \(k\). If depth-scale averages \(Y_i(t)\) have bounded moments of all orders and \(E[(Y_i-k)(Y_j-k)]\to0\) for \(i\ne j\), their mean has limiting squared error at most \(C/N\) as depth \(t\to0\) first. Chain unit bumps from each spectator to those references outside the insertion disk. Consecutive differences are neutral. With bounded boundary traces of the required harmonic mean \(m\), uniqueness of bounded harmonic extension, and exclusion of diagonal distributions, subtraction of the singular Green terms gives
\[
 T_j(x,\mathbf y)=m(x)T_{j-1}(\mathbf y)+v\sum_i G_D(x,y_i)T_{j-2}(\mathbf y\setminus y_i)
\]
where \(G_D=(-\Delta_D)^{-1}\). This is the Gaussian recursion.

## Limits

Off-diagonal tests cannot exclude contact distributions. A plane marginal averaged over exteriors is insufficient for the factorization. Convergence of one boundary bump to a deterministic constant is unnecessary. A single nonzero log pairing does not test additional singular tensor structures.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, open for short distances.** Use several separated, moment-canceling test pairs to isolate coefficients in the operator product expansion in the same phase as the spectral estimate. First compute the pairing matrix of all competing singular structures. A null column or an unresolved logarithmic mixing term kills scalar extraction. This gives no long-time decay by itself.
