---
name: Locating a spin mass from two dual height regimes
does: Sandwich the logarithmic correlation length by a pinned covariance below a transition scale and cheap circulation tilts above it.
use_when: Local renormalization ends before a massive regime can be analyzed directly, but an exact planar dual is available.
kind: decay-and-gaps
field: Planar spin and loop models
status: proved
checked: CHECKED the large-loop cost, annulus count and conversion to axis mass. Loop switching, tilted comparisons and convergence of the dual laws were not rederived.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Essential-Singularity-of-the-Correlation-Length-in-the-Planar-XY-Model-October-5-2026/paper.pdf §§5.5, 6.1–6.4 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-critical-correlation-exponent-of-the-planar-XY-model-September-24-2026/paper.pdf §§2.1 and 2.4, real tilts
found: 2026-12-22
---

## Statement

**PROVED · Sufficient inputs abstracted from the proof.** In the square XY model with free boundary, uniform spin measure and weight \(e^{b\cos(\theta_x-\theta_y)}\) per undirected edge, let \(C_b(x)\) be the infinite-volume two-point function and \(m(b)>0\) its exponential rate along the first axis. Take \(b_k\) in a compact subinterval of \((0,\infty)\), \(\delta_k\downarrow0,\ L>1,\ T>0\). Use dual heights of spacing \(2\pi\) with Bessel weights as in [Poisson response](poisson-response.md). Assume both conditions.

- For each \(0<w<T\), at \(n=\lfloor L^{w/\delta_k}\rfloor\) the dual height in an \(n\)-by-\(n\) array of bounded faces with exterior height zero has two linear smears of bounded coefficient \(\ell^1\) norms at horizontal separation \(\ge c_w n\) whose covariance stays bounded away from zero.
- On free height squares of side \(m\), the Laplace transforms of the pair \((\langle h,A(x_i/m)\rangle)_{i=1,2}\) tend to one uniformly for bounded real arguments and \(\delta_k\log_L m\) in each compact subinterval of \((T,\infty)\). Here \(A\) is the square's positive graph Laplacian.

Then \(\delta_k\log_L(1/m(b_k))\to T\). Either condition alone gives the corresponding lower or upper limit bound.

## Why it works

**CITED.** Use the van Engelenburg–Lis current loops, loop switching, Ginibre comparison, finite affine tilt comparison and the Lieb–Rivasseau boundary inequality.

**PROVED · Shorter distances.** Given paired undirected loops, their signs are independent and fair. Heights are \(2\pi\) times summed signed winding numbers. Only a single loop winding around a face in each support contributes to conditional covariance. It spans order \(n\). Switching bounds the chance of a common loop at two vertices by twice the charge-two correlation. Conditioning on cosines leaves ferromagnetic sine signs, giving charge two at most four times charge one. Reflection and supermultiplicativity give \(C_b(x)\le e^{-m(b)\|x\|_\infty}\).

**CHECKED.** There are \(O(n^4)\) pairs. Covariance costs at most a constant times the squared total traversal count \(N^2\). Truncate at \(N=n^4\). The unconditioned Poisson mean is \(O(n^2)\), and conditioning on zero divergence costs at most \(e^{O(n^2)}\) by the empty configuration. Hence the bound is \(Cn^{12}e^{-cnm(b)}+Ce^{-c n^4\log n}\). A fixed deficit below \(w\) in the scaled log length would make \(nm\) grow at least as a positive power of \(n\), a contradiction.

**PROVED · Longer distances.** For \(\delta_k\log_L r\to w'>T\), choose \(T<u<v<w'\). Take radii \(R=4^j\) with \(\delta_k\log_L R\in[u,v]\). A rotated discrete gradient of a radial stream function, constant off each annulus, pairs with the unit twist to a fixed positive amount \(\ge d_0\) and annihilates exact heights. Insert tilt \(\lambda\) and release cells of side \(\lfloor tR\rfloor\). Each cell can gauge away the twist. Constant parts of the tests use the second hypothesis. Variation costs \(O_\lambda(t^2)\) in total by the squared coefficient bound and seam increments cost \(O_{t,\lambda}(1/R)\) per annulus.

**CHECKED.** The annulus count divided by \(\log r\) tends to \((v-u)/(w'\log4)>0\). For any required power \(K>1\), choose \(\lambda\) large, then \(t\) small, then \(k\) large so the cost is below \(\lambda d_0/2\) per annulus. This gives \(C_{b_k}(x)\le r^{-K}\) on the square boundary at radius \(r\), after free exhaustion. The free boundary sum is at most \(8r^{1-K}<1/2\). Iterating the boundary inequality \(\lfloor s/r\rfloor-1\) times for an axis target at distance \(s\) gives \(m\ge\log(2)/r\). Let \(w'\downarrow T\).

## Limits

The two boundary conventions differ. For the pinned test, keep both exterior edges at each corner. For the tilt, use free cells. Vanishing variance at just one radius gives no interval of cheap tilts. A polynomial prefactor is harmless for the logarithmic limit here and can be fatal for a fixed physical box.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** A signed surface expansion lacks the independent loop orientations and exact scalar winding field used twice here. The first test for a proposed replacement is to derive an actual positive switching inequality for two separated probes.
