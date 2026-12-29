---
name: Prescribe both ends of a Jacobi field
does: Moves a distance barrier so its terminal diffusion frame is exactly orthonormal and cancels an unknown second derivative.
use_when: A comparison principle fails because parallel transport from the near sheet leaves the wrong frame at contact.
kind: comparison
field: Mean curvature flow and Riemannian geometry
status: proved
checked: Codex checked the endpoint data, index comparison and logarithmic compensation. The weak barrier construction and regularity lemmas were not independently proved.
source: https://doi.org/10.5281/zenodo.25643140 Definition 3.1, Lemmas 3.2–3.3 and Theorem 3.4, pp. 12–16.
found: 2026-12-28
---

## Statement

**PROVED.** Let a closed spacetime set be a weak set flow in a complete connected smooth three-manifold, so it obeys avoidance against initially disjoint compact smooth mean curvature flows. The source assumes uniformly bounded curvature derivatives of all orders, $|\mathrm{Sec}|\le K$, injectivity radius at least $8r_0$, $Kr_0^2\le0.01$. Use any lower bound $\mathrm{Sec}\ge-K_-$ with $K_-\ge0$.

At a regular surface point with a past time interval define $s$ as the infimum of radii for which the intersection of the time slice with the open centered ball is disconnected. Assume $0<s<r_0$, the closure of the intersection at $s$ is regular, and every concentric sphere of radius in $(0,s]$ meets that local sheet transversely wherever they intersect. In the lower-test viscosity sense along the flowing sheet,
$$
(D_t-\Delta_M)\log s\ \ge\ -2K_- .
$$
Here $D_t$ follows the mean curvature vector. A lower test is a smooth function touching from below in a backward neighborhood.

## Why it works

**PROVED.** Rescale length by the contact separation $s_*$ so the minimizing segment $\gamma$ to the other component has length one. For a lower test $\log u$ choose orthonormal tangents $e_1,e_2$ and a normal $\nu$ with $\dot\gamma(0)=\sin\theta\,e_2+\cos\theta\,\nu$, $\cos\theta\ge0$, and $\nabla_M u=-\sin\theta\,e_2$. Parallel transport $E_1=e_1$ and $E_2=\cos\theta\,e_2-\sin\theta\,\nu$ along $\gamma$.

**CHECKED.** Choose the two perpendicular Jacobi fields with boundary values $(E_1,E_1)$ and $(\cos\theta E_2,E_2)$ at the respective ends. They exist by absence of conjugate points. Add $(1-\sigma)\sin\theta\,\dot\gamma$ to the second full field at parameter $\sigma$. Initial values are now $e_1,e_2$ and final values form an exact orthonormal pair perpendicular to $\dot\gamma$. Realize the perpendicular initial derivatives by varying the initial unit direction. The longitudinal part comes from varying the segment length.

**PROVED.** The source rounds and tests the swept barrier by avoidance. Terminal second derivatives enter as a trace, the longitudinal energy cancels the length term, and the initial mean curvature cancels the velocity. The remaining inequality at contact is $(D_t-\Delta_M)u\ge-\sum_i I(J_i^\perp,J_i^\perp)$, with index form $I(W,W)=\int_0^1(|W'|^2-\langle R(W,\dot\gamma)\dot\gamma,W\rangle)\,d\sigma$.

**CHECKED.** Minimize the index forms against the parallel first field and the linear interpolation $(\cos\theta+\sigma(1-\cos\theta))E_2$. Their combined cost is at most $(1-\cos\theta)^2+2K_-s_*^2$. Passing to $\log u$ at $u=1$ adds $\sin^2\theta$. The surplus $2\cos\theta(1-\cos\theta)$ is nonnegative. Undo the parabolic scaling.

## Limits

**ARGUED.** Parallel initial transverse data alone generally acquire curvature errors at the endpoint. Even a small frame error multiplying an uncontrolled Hessian cannot be absorbed by a uniform constant. At a cut point or without transversality a different barrier argument is needed.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use seen.** A diffusion coupling on link manifolds would first need two compatible marginal covariance matrices. Check the action Hessian on a single plaquette after projection off gauge directions. An uncontrolled negative term growing with the coupling would defeat a dimension-free comparison.
