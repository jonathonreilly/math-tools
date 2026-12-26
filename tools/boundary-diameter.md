---
name: Boundary contraction after the even projection
does: A four-point cancellation plus a screen for arbitrary parity sets makes boundary log perturbations summable.
use_when: An entire boundary state must be controlled and a one-power bound is exactly nonsummable.
kind: decay-and-gaps
field: Critical planar Ising theory
status: proved
checked: Codex, checked the Pfaffian cancellation, the uniform relative estimate and the dyadic count by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quenched-SLE-Universality-for-Weakly-Disordered-FK-Ising-Interfaces-October-5-2026/quenched-fk-ising.pdf §§3–4 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quenched-SLE-Universality-for-Weakly-Disordered-FK-Ising-Interfaces-October-5-2026/build/sections/boundary.tex#L20
found: 2026-12-22
---

## Statement

**PROVED.** In the pure critical ferromagnetic nearest-neighbor square Ising model take the half-square annulus \(r<\|z\|_\infty<R,\ \Im z>0\) with lattice-aligned sides. Let \(T(u,v)\) be its partition function with complete cap spin vectors \(u,v\) fixed at the two radii. For both straight rays pinned plus use \(K=T\). For both rays free use \(K([u],[v])=\sum_{\epsilon,\eta=\pm1}T(\epsilon u,\eta v)\), with separate flip orbits. For fixed sufficiently large \(d=R/r\), sufficiently fine mesh relative to \(r\) (depending on \(d\)),
\[
 \Delta(K)=\max_{u,u',v,v'}\left|\log
 \frac{K(u,v)K(u',v')}{K(u,v')K(u',v)}\right|\le C d^{-2}.
\]
On an inner patch separated by this shell, for bounded real \(H\) also allowing independent inner randomness, the oscillations under remote spin assignments of both \(\mathbb E H\) and \(\log\mathbb E e^H\) are \(\le C' d^{-2}\|H\|_\infty\). On free rays the inside must be unpinned and \(H\) even. At an orthogonal convex or reentrant corner with like rays, or a straight fixed/free change, one gets a positive exponent in place of two by iterating a bounded-diameter fixed-ratio shell.

## Why it works

**PROVED** using **CITED** boundary fermion ratios, Pfaffian and crossing inputs. For pinned rays supermodularity reduces any cross ratio to at most four extreme mixed differences by splitting each incomparable pair at its meet. Dualize the extreme ratio to four boundary insertions. Common-source ratios cancel local factors. **CHECKED.** In the continuum the two nontrivial pairings contribute \(-\ell+\ell/(1-\ell)=\ell^2/(1-\ell)\), where the ordered half-plane cross ratio \(\ell=O(1/d)\). Keep both signs before bounding. For free rays the quotient dualizes to arbitrary insertion sets. An open buffer crossing joining the pinned dual rays exempts every touching cluster from even parity. A uniform probability screen bounds each cut conditional insertion in absolute value by a fixed multiple of its positive mean. If the two cut states have joint-to-product density in \([e^{-a},e^a]\), integrating the conditional factors gives relative error \(\le C^2(e^a-1)\), regardless of insertion count.

Normalized rows differ in density by at most \(e^{\Delta}\) in either direction, also after mixing. For small \(H\) use \(e^H-1\), for large \(H\) use direct relative comparison. In a strip along a side, \(O(t)\) children per dyadic distance \(t\) from the next feature cost \(O(1/t)\) together. The tail beyond \(t_0\) costs \(O(1/t_0)\). Finitely many near children then decay by the weaker corner bound.

## Limits

The cancellation needs a fixed ratio before the mesh limit. Odd observables on free sides can see the discarded sign. I did not check the fermionic convergence theorem or every screen construction. The disorder application additionally imports a bulk scale map.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Compare cap kernels on gauge orbits, then check whether paired insertions cancel the first nonconstant term of a balanced four-cap ratio. In a three-dimensional boundary strip the direct absolute count needs decay faster than \(t^{-3}\) for comparable groups of \(O(t^3)\) cells. A quadratic gain alone fails. Avoid a supremum over thin, fully pinned slabs.
- **ARGUED · Random-bond Potts universality (2026-12-22), untested.** Check the first correction to the balanced four-boundary ratio for the relevant symmetry quotient before looking for a disorder recursion.
