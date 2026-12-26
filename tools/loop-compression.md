---
name: Relative compression on prescribed winding holonomies
does: Transfer even Schatten moments of positive residuals to arbitrarily rare slice events with a relative density error.
use_when: A conditional law is uniformly close to a known law between two fixed boundaries and one wants to impose a label without losing small probabilities.
kind: comparison
field: Positive kernels and lattice gauge theory
status: conditional
checked: CHECKED by Codex by a sandwich factorization, a cyclic integral, Plancherel and a separate two-quaternion calculation. Lean checks only the scalar recovery threshold. No bound on the remaining Wilson modes.
source: [Inspiration only, form maximum](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-scalar-curvature-and-uniform-codimension-two-width-September-23-2026/build/appendices/shield-global.tex#L235-L329)
found: 2026-12-22
---

## Statement

CHECKED · Derived here to test [block separation](block-moments.md). Let $H$ be a self-adjoint Hilbert–Schmidt operator with nonnegative real kernel and $A=H^2$. Write $P$ for multiplication by the indicator of an event and let $p>0$. For the integral formulas use a standard probability space. Suppose pointwise almost everywhere
$$
|\big(H(P-pI)H\big)(x,y)|\le p\epsilon\, A(x,y).
$$
For **every** $0\le S\le A$ and every even integer $r\ge2$, writing $\|\cdot\|_r$ for Schatten norm,
$$
\left|\frac{\|PSP\|_r}{p}-\|S\|_r\right|\le\epsilon\|A\|_r .
$$
The same holds in operator norm. There is no inverse event probability in the error.

If $S=A-R$ with $0\le R\le A$ of rank at most one, normalize $\|A\|=1$ and put $u=\|PSP\|_r/p,\ v=\|S\|_r$. Then $|u-v|\le\epsilon(1+v)$. For $r=8$, $\epsilon\le1/1000$, $u\le7/20$ give $v\le9/25$ and $v^8\le1/3000$.

CHECKED · For the combined test use $\epsilon\le1/2000$ instead and apply the four degree-eight block bounds in [block moments](block-moments.md) to $PSP/p$. They imply
$$
u^8\le\frac1{5000}+\frac2{128}\left(\frac{28}{4^6}+\frac{70}{4^4 16^2}+\frac{28}{4^2 16^4}+\frac1{16^6}\right)<(11/30)^8.
$$
Hence $v\le (11/30+1/2000)/(1-1/2000)\le147/400$ and $v^8\le1/3000$.

## Why it works

For $B=H(P-pI)H$, integrate a cycle of $r$ kernels using $\|B\|_r^r=\operatorname{Tr}B^r$. Bound each by $p\epsilon A$ inside the integral. For the operator norm use $|Bf|\le p\epsilon A|f|$. The inequality $\|S^{1/2}f\|\le\|Hf\|$ defines a contraction from $Hf$ to $S^{1/2}f$, extended by zero off the closure of the range. Thus $S^{1/2}=HW$ for a contraction $W$ by taking adjoints. Then $S^{1/2}(P-pI)S^{1/2}=W^*BW$. The nonzero spectra of $PSP$ and $S^{1/2}PS^{1/2}$ agree. Apply the reverse triangle inequality and $\|R\|_r\le1$. In particular the residual can change sign as a kernel.

**Wilson realization.** CHECKED by hand using the group's character argument in the library entries line-holonomy and staple-commutator. On a four-dimensional SU(2) slab take positive time transfer $T$ with half spatial weights at its ends, $H=T^k$ for any $k\ge1$, up to a positive scalar. Give all links Haar probability and each plaquette weight $\exp[-\beta(1-\operatorname{Re}\operatorname{tr}U_p/2)]$, $\beta\ge0$. Spatial periods are at least three. At the middle slice take any $M$ distinct straight spatial winding rows, each traversed once, with disjoint link sets, of lengths at least $n$. They may share vertices. Let $P$ impose **any** event on their ordered holonomies of probability $p>0$ under independent Haar. One may take
$$
K=4+6\beta,\qquad B_0=(3\pi e/4)K^{3/2},\quad
\delta=(B_0-1)(1-3/(2K))^{n-2},\qquad
\epsilon=(1+\delta)^M-1 .
$$

To see this, fix both outer slices and all links except one row. No plaquette contains two of its links. Each link is an independent translate of a central density proportional to $e^{-\kappa(1-x)}$ where $x$ is quaternion scalar part and $0\le\kappa\le6\beta$. Its density is at most $B_0$ by integrating Haar density $2\sqrt{t(2-t)}/\pi$ on $0\le t=1-x\le(1+\kappa)^{-1}$. Differentiating $x(1-x^2)^{3/2}e^{\kappa x}$ and integrating gives $(4+\kappa)\mathbb E(1-x^2)\ge3$.

CITED · Schur orthogonality, the SU(2) character formula and Plancherel. For dimension $d\ge2$ group the character phases spaced by $2\arccos x$ into pairs and at most one triple. Absolute group means $|x|$ and $|1-4(1-x^2)/3|$ are at most $1-(1-x^2)/2$. The Fourier scalar $b_d$ therefore has modulus at most $1-3/(2K)$. Translations add unitary factors. CHECKED · Spend just **two** increments on summability. Each satisfies $\sum_{d\ge2}d^2|b_d|^2\le B_0-1$ by Plancherel. Cauchy bounds the sum of $d^2|b_{1,d}b_{2,d}|$ by $B_0-1$. Spending the other links on the common contraction gives uniform density error $\delta$ by Fourier inversion.

Remove rows one at a time by conditioning. The bound holds even given all other rows. For $\delta<1$ the joint density lies between $(1-\delta)^M$ and $(1+\delta)^M$ times product Haar, and for larger $\delta$ the lower estimate is unnecessary. This proves the pointwise kernel premise, since the integral at the middle slice is exactly a bridge between fixed outer boundaries. For continuous kernels and residuals, one can even fix particular holonomies by shrinking event neighborhoods. Replace the last link on each row by its product, a Haar-preserving coordinate change. The normalized cyclic integrals then converge by continuity on compact spaces.

## Limits

CHECKED · Any bounded function $F$ of these rows with zero product-Haar mean satisfies $\|H F H\|_{\rm op}\le\epsilon\|F\|_{L^1({\rm Haar})}\|H\|^2$ by the same density proof. For a unit top vector $\psi$ with $H\psi=\|H\|\psi$ this bounds $\|H(F\psi)\|/\|H\|$. Thus even all straight winding labels together can miss slow excitations. Multiplying by a function of the remaining links can invalidate the centering, particularly if it depends on the selected row links. No estimate on arbitrary loop shapes follows. For $n\asymp D$, $M=O(D^2)$, $\beta=O(\log D)$ the error vanishes faster than any inverse power of $D$.

## Tried on

- Yang–Mills mass gap (2026-12-22) · CHECKED · Use two perpendicular straight windings $X,Y$ based at one point and impose $1-\operatorname{Re}\operatorname{tr}[X,Y]/2\ge1$. Under product Haar, write $X=\cos a+\mathbf u\sin a$. The left side is $2\sin^2 a$ times the squared transverse imaginary length of $Y$. This squared length is uniform on $[0,1]$ by splitting the four Gaussian coordinates into two pairs. Hence $p=(2/\pi)\int_{\pi/4}^{3\pi/4}(\sin^2 a-1/2)\,da=1/\pi$. For U(1) the event is empty. ARGUED · One may work on this genuinely noncommuting slice. The estimate is reversible to small error, so rarity or the label alone cannot give the residual bound. The quickest failure is a large centered moment **within** the constrained slice. The [scalar Lean checks](../work/openai/b22/Transfer.lean) and kernel log concern the thresholds only.
- ARGUED · For conditioned spin systems test the relative bridge law on rare labels before using the comparison. An additive total variation bound would lose a factor $1/p$.
