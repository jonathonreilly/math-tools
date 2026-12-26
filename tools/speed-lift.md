---
name: Compact direction and log-speed lift
does: Encode orbit separation relative to vanishing speed with a compact extension at no additional topological pressure.
use_when: A fixed absolute error fails near a zero of the velocity, but log growth in one step is bounded.
kind: multiscale
field: Smooth dynamics
status: proved
checked: CHECKED by Codex for the modular unwrapping, fiber count and common block cover.
source: https://arxiv.org/pdf/2612.40923v1 §4 Lemmas 4.4–4.6, pp. 22–24
found: 2026-12-26
---

## Statement

PROVED. Let $f$ be the time-$T$ map of a $C^1$ flow on a closed Riemannian manifold, $C$ a nonempty compact invariant set. Bound $\|Df\|,\|Df^{-1}\|$ by $M\ge1$. On the full unit tangent sphere bundle over $C$ times a circle of length $L>4(1+\log M)$ use
\[
 (x,v,s)\mapsto(fx,Df_xv/\|Df_xv\|,\ s+\log\|Df_xv\|\bmod L).
\]
Every continuous base potential pulled back by projection has the same topological pressure as on $C$. Regular trajectories lift using the normalized velocity and log speed. For two such trajectories with initial speed ratio in $[1/2,2]$, if their circle coordinates stay within $\epsilon<1$ at steps $0,\ldots,N$ then their speed ratios stay in $[e^{-\epsilon},e^\epsilon]$. This comparison also works across different fields sharing the derivative bounds.

## Why it works

CHECKED. For each fixed base orbit, cut the initial unit sphere by the pullbacks of a fixed-resolution hyperplane partition at each step. Normalization preserves signs. In fixed dimension $O(N)$ hyperplanes have only polynomially many cells including faces, giving zero fiber entropy for the direction extension. Over a fixed direction trajectory the circle is translated isometrically. CITED relative variational principle applied in these two stages gives pressure equality.

Each log ratio lies within $\epsilon$ of an integer multiple of $L$. It starts near zero and jumps by at most $2\log M<L-2\epsilon$, so that integer cannot change. For nearby maps choose a spanning collection at a fixed long block length before perturbing. Compactness lets the same blocks cover nearby starts for that duration. Concatenate on successive returns to the neighborhood, multiplying the weighted block sums.

## Limits

Uniform direction and ratio control do not automatically give position control. The paper uses a common zero and a locally bi-Lipschitz field near each hyperbolic singularity. The full bundle includes the singular fibers. I did not audit the delayed perturbation or genericity argument.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no direct use. A normalized transfer action could track relative amplitudes but the fiber count is polynomial only at fixed dimension. Test on growing spin truncations before relying on it. Topological pressure here is defined by orbit counts, not the periodic Wilson partition function.
