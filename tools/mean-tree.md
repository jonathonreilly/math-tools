---
name: Quadratic commutator cost through operator geometric means
does: Transport a local square through noncommuting matrix means with a second factor of the affected leaf weight.
use_when: Only a small weighted fraction of choices fails to commute with one constraint.
kind: bound
field: Operator theory and quantum information
status: proved
checked: Codex checked the singular block construction, Fourier normalization and the two factors of the split weight. Full replica energy bound not checked.
source: OpenAI math, [§7, derivative maps and multipliers](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-two-dimensional-area-law-from-a-global-spectral-gap-September-24-2026/build/sections/06-transport.tex#L136-L244), [§7, auxiliary metric and transported square](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-two-dimensional-area-law-from-a-global-spectral-gap-September-24-2026/build/sections/06-transport.tex#L579-L714)
found: 2026-12-22
---

## Statement

**PROVED · Finite matrix part.** Use a fixed binary tree of positive definite matrices $A_j$ on a common finite Hilbert space. Each vertex takes $A\#_p B=A^{1/2}(A^{-1/2}BA^{-1/2})^p A^{1/2}$ with edge weights $1-p,p>0$. Write $M$ for the root, $\pi_j$ for path products, and
$$
 \Phi_j(X)=\pi_j^{-1} M^{-1/2}\partial_j M[A_j^{1/2}XA_j^{1/2}]M^{-1/2}.
$$
For a nonzero map $T$ onto its range $\mathcal D$, set $H=T^*T$, $J=\{j:[A_j,H]\ne0\}$, $W=\sum_{j\in J}\pi_j$. Put $O_j=A_j^{-1/2}HA_j^{1/2}$,
$D_j=|O_j^*|+|O_j|-O_j-O_j^*$, with $|X|=\sqrt{X^*X}$.
There is a positive definite root $B$ on $\mathcal D$ such that for either sign and every unit $v$,
$$
 \|(B^{\pm1/4}TM^{\mp1/4}-T)v\|^2
 \le \frac W4\sum_{j\in J}\pi_j\int_{\mathbb R}
 \frac{\langle M^{-iu}v,\Phi_j(D_j)M^{-iu}v\rangle}{\cosh(2\pi u)}\,du
 \le\frac{W^2}{8}\max_{j\in J}\|D_j\|.
$$
Read the bound as zero for empty $J$.

## Why it works

**CHECKED.** Put $S=TA_j^{-1/2}$, $B_j=(SS^*)^{-1}S|O_j^*|S^*(SS^*)^{-1}$. Since $\operatorname{ran}S^*=\operatorname{ran}O_j$, this is positive definite. For $Y=B_j^{1/2}S,\ Z=B_j^{-1/2}TA_j^{1/2}$, one gets $Y^*Y=|O_j^*|,\ Y^*Z=O_j$. Surjectivity gives $Z^*Z=O_j^*|O_j^*|^+O_j=|O_j|$ by singular values. Thus $D_j=(Y-Z)^*(Y-Z)$.

Evaluate the same tree on $\operatorname{diag}(A_j,B_j)$, obtaining $\operatorname{diag}(M,B)=R$. Relative derivatives are unital by homogeneity and completely positive by differentiating the resolvent integral for a fractional power. Rotate all leaves with generator $L=\left(\begin{smallmatrix}0&T^*\\T&0\end{smallmatrix}\right)$. Differentiating covariance gives $2\sinh(\operatorname{ad}_{\log R}/2)L$ as the average of the corresponding leaf expressions under the block derivative maps. Their lower-left blocks are $Y-Z$.

Apply the multiplier $(e^{\pm z/4}-1)/(2\sinh(z/2))$. In the convention $\int e^{iuz}q(u)\,du$ its density is $\pm1/(\cosh(2\pi u)+1\pm i\sinh(2\pi u))$, bounded in modulus by $\operatorname{sech}(2\pi u)/\sqrt2$. The latter integrates to $1/(2\sqrt2)$. Cauchy–Schwarz on the affected leaves and the completely positive Schwarz inequality give the first bound. The upper-left derivative block is unchanged by the auxiliary metric.

## Limits

**CHECKED.** This estimates an intertwining defect with a constructed output metric. A bound on the unweighted commutator alone need not control $D_j$ near small eigenvalues. Tree order matters. The paper uses the same transported states to price information and energy. That last comparison requires further hypotheses.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Try a tree of positive boundary metrics for displaced cuts, with $T$ a local gauge-invariant projection. First bound $W^2\max\|D_j\|$ summed over cut terms at fixed physical thickness. The method fails if near-zero metric eigenvalues offset the two powers of $W$. Repeat in the Abelian theory to locate any genuine separation.
- **ARGUED · Three-dimensional area law (2026-12-22), untested.** Count split probabilities for a moving surface and compare their squared sum to the entropy gain.
