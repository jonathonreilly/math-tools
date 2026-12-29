---
name: Amplifying a slow signal with almost orthogonal covariance errors
does: Builds bounded-noise fields with small global permutation cost and simultaneous high-probability margins.
use_when: A mean difference has order-one Euclidean norm, is smooth on many scales and must survive local threshold tests.
kind: multiscale
field: Probability and geometric group theory
status: proved
checked: Codex recomputed the dyadic covariance sum, inverse estimate, exceptional row cost and concentration bound by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Infinite-Finitely-Presented-Simple-Amenable-Group-September-23-2026/paper.pdf §4.1–4.3, positive averaging matrices and whole-field covariance
found: 2026-12-28
---

## Statement

**PROVED** in the polygon model. **CHECKED** sufficient abstract form. On $d$ sites let $U$ permute coordinates, $h=U\mu-\mu$. For $j=1,\ldots,k$ take symmetric positive semidefinite $M_j$ and put $D_j=UM_jU^{-1}-M_j$. Assume
\[
 \|M_jh-h\|_2\le e,\qquad
 |\langle D_i,D_j\rangle_{\rm HS}|\le C\,2^{-|i-j|},
 \qquad \max_z\|M_j(z,\cdot)\|_2\le b_j.
\]
Set $B=k^{-3/4}\sum M_j$, $W=k^{1/4}$, $b=k^{-3/4}\sum b_j$. For the independent bounded noise of [the affine speed estimate](affine-noise-speed.md), define $Y=\mu+(I+B)\xi$. Then, with $d_*=\sqrt{3C}\,k^{-1/4}$,
\[
 \|\sqrt{p_Y}-\sqrt{p_{UY}}\|_2
 \le C_f\left[d_*+(1+d_*)\frac{\|h\|+We}{1+W}\right],
 \qquad
 \Pr(\|B\xi\|_\infty>1/2)\le2d\,e^{-1/(8b^2)} .
\]
Interpret the tail as zero for $b=0$. Thus signs at every site with $|\mu_z|\ge2$ are forced except on that event. The same bounds work simultaneously as estimates for any fixed list of permutations satisfying the hypotheses with the same matrices.

## Why it works

**CHECKED.** The double sum of $2^{-|i-j|}$ is at most $3k$, so the Hilbert–Schmidt error adds at most as $\sqrt k$ while the signal adds as $k$. Write $(I+B)h=(1+W)h+r$ with $\|r\|\le We$. Apply the contraction $(I+B)^{-1}$ and the affine estimate. The row norm and the independent bounded-summand tail bound give the second inequality.

**PROVED** recipe. In the paper’s quadratic lattice, use sites with ordinary coordinates $z$ in a square, conjugates $\bar z=O(N)$, and translate within fixed polygonal charts. Put $r=2^j\in[N^{1/4},N^{1/2}]$, $s=r/N$. Use the product of tent kernels at ordinary width $s$ and conjugate width $N\eta$, divided by lattice density times $(r\eta)^2$, with smooth conjugate cutoffs on both sides. Multiply entrywise by the probability of sharing a chamber after cutting in each allowed direction at all levels of absolute conjugate value below an independent uniform threshold in $[\kappa/s,2\kappa/s]$. All factors are Gram kernels. Fixed chart boundaries separate different charts exactly. In one chart conjugate levels shift by $O(1)$, so the threshold probability changes by $O(s/\kappa)$.

This gives $O(N^2r^2)$ changed entries of size $O(1/(Nr))$ with smoothing parameters fixed. Using the smaller support for a pair of scales costs $O(r/r')$ for $r\le r'$. Rows have norm $O(1/r)$. For a translated smooth signal $\theta(\bar z/N)$ the difference has size $O(1/N)$. At most $O((\kappa+s)N^2)$ exceptional rows near the lines cost $O(\sqrt{\kappa+s})$ in norm. On good rows unit rescaling of the lattice gives averaging error $O(\eta+(r\eta)^{-1/2})$ in norm. Choose small $\eta,\kappa$ before large $N$.

## Limits

The output law includes the added noise. Removing it by fiat would lose the conclusion. Nearly parallel covariance errors give order $k$ growth. Concentration needs the tail to beat the site count. The inverse estimate leaves any unaveraged component of $h$ exposed. I did not audit the entire finite-presentation argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), open.** Try multiscale noise on slow gauge-invariant modes of a conditional endpoint simulator. Reject if the decoder varies with the start, a discarded channel stays visible, or a common covariance costs a positive amount in every new mode. The [worked test](../work/transfer.md) distinguishes coherent shifts from a growing family of independent shifts.
- **ARGUED · Amenability of interval exchange transformations (2026-12-28), untested outside the paper.** In higher translation rank count sites times squared shift size first. A polynomial increase is too large for this logarithmic gain.
