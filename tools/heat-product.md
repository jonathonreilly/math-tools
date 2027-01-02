---
name: Heat extraction from long products
does: Extracts a common positive heat time in strong norms from many independent group increments given only one-sided log curvature.
use_when: Products in frozen exteriors may have multiple peaks, and a uniform channel comparison would avoid adding an error per observation.
kind: comparison
field: Harmonic analysis on compact groups and Wilson lattices
status: proved
checked: CHECKED the time normalization, the two leading harmonics, tail bounds and a subcritical mask for the doubled table. No numerical threshold in the cutoff is claimed.
source: Nick Oak, btw, research. https://github.com/btw-research/yang-mills/blob/1146726b8dac81f48c8be7b226c6ad8696e7d2a7/notes/v-heat-factor.md §§1–5, https://github.com/btw-research/yang-mills/blob/1146726b8dac81f48c8be7b226c6ad8696e7d2a7/notes/v-skeleton-erasure.md §2. The doubled-mask spacing is derived here.
found: 2027-01-01
---

## Statement

**PROVED.** On a compact connected positive-dimensional Lie group with bi-invariant metric let $cx\le m\le Cx$ as $x\to\infty$, for fixed positive $c,C$. Take independent increments of smooth positive Haar densities $f_i$ with $-D_v^2\log f_i\le A_i x |v|^2$ along left translations by $\exp(sv)$, $0<A_*\le A_i\le A^*<\infty$. For arbitrary deterministic interposed factors, the ordered product density is
$$
 H_T*\nu+O_{C^k}(x^{-1/5}),\qquad T=\sum_i (A_i x)^{-1},
$$
for every fixed $k$, some measurable choice of probability $\nu$, and heat of generator $\Delta/2$. Constants depend only on the displayed bounds, group and $k$. Inversions are allowed.

For $T\ge t>0$ fixed, the largest fraction of input variance explainable by the channel, over priors and square-integrable input functions, is at most
$$
 P_G(t)+O_t(x^{-1/5}),\qquad
 P_G(t)=\sup_g\frac12\int\frac{(H_t(y)-H_t(g^{-1}y))^2}{H_t(y)+H_t(g^{-1}y)}\,dy.
$$
The pure heat translates attain this supremal cost. On the round three-sphere the two worst starting points are antipodal.

## Why it works

**PROVED.** Pin each increment at width $r=x^{-2/5}$ using a smooth well with unique nondegenerate minimum at the identity. Displacement moments are $O_j(r^j)$. The conditional score covariance is at most $(A_ix+Cr^{-2})I$. Outside a set of pins of mass $O(x^{-1/5})$, pairing this score with a smoothly truncated log coordinate forces conditional covariance at least $(1-Cx^{-1/5})(A_ix)^{-1}I$. Subtract this part from the covariance, keep the conditional mean and draw a Gaussian in the algebra, then exponentiate and translate. Keep the old draw on exceptional pins.

Taylor expansion through order two in a representation of Casimir $\lambda$ gives the heat multiplier with error $O((1+\lambda)^2x^{-6/5})$ per factor. The cubic cost is $r^3$ and the exceptional mass costs an extra factor $1/x$. Score integration by parts bounds each Fourier matrix of the actual and heat-replaced factors by $(1+\lambda/(A^*x))^{-1/2}$. In a telescoping difference the other $m-1$ factors therefore absorb any fixed polynomial weight. Fourier inversion gives the claimed strong norm.

The residual draw precedes common heat. The binary comparison of the reveal-swap entry applies. Pure heat rows exchange by an isometry, making the worst binary prior symmetric by convexity of the overlap integral. On the sphere, layer integration of $2ab/(a+b)$ has nonnegative weights and the intersection of two heat superlevel caps is smallest at opposite poles. For the perturbation the binary integrals are uniformly Lipschitz since common heat is bounded above and away from zero.

## Limits

**PROVED.** Even a fixed power of the circular density proportional to $\exp(x\cos\theta)$ under convolution can have Fourier coefficients too large for any exact heat factor. A small error per row controls a uniform variance ratio. It need not control the total variation of a full grid after replacing all its channels. Mixed rows need not have a worst prior of one half.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **CHECKED · Worked for a long product.** Use the ordinary four-dimensional periodic SU(2) Wilson law with normalized defining trace and round metric. Take straight edges of a rectangular coarse grid, at least four intervals per axis, gaps at least $2+\lceil33\beta/4\rceil$. Hide $\lceil33\beta/4\rceil$ interior links per edge. No two share a face. Given all other links their laws are independent with $A_i=6,x=\beta$. At $t=11/8$ the odd squared heat mass $\sum_{n\ {\rm odd}}(n+1)^2e^{-tn(n+2)}$ is below $4/60+10^{-5}$. The even density is above $1-3/200-10^{-4}$ from the $n=2$ harmonic and the geometric tail starting at $25e^{-12t}$. Thus the integral of odd part squared over even part is below $1/14$. At sufficiently large $\beta$ the doubled reveal mask has retention at most $27/196<1/7$. **ARGUED · Open.** The sparse-screening decoder needs much shorter edges. No conclusion on the actual infrared trace follows from the long-edge estimate.
