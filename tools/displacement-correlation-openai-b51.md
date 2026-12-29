---
name: Recursive displacement from pair correlations
does: Bounds a recursion’s displacement by its error, collision probability and three averaged correlations.
use_when: Only separated copies can be compared and the nested pairs have uncontrolled signs.
kind: rigidity
field: Geometric group theory
status: proved
checked: Codex derived the weighted error bound and checked the transported dyadic recursion by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Thompsons-group-F-is-nonamenable-September-23-2026/paper.pdf §2.1–2.3, uniform boundary proposition and Appendix A
found: 2026-12-28
---

## Statement

**PROVED** in §2 for equal weights, exact recursion and a common interval for the separated expectations. **CHECKED** extension below. On one probability space take measurable random vectors $X_i,Y_{ij}$ in the closed unit ball of a real Hilbert space, with finite index sets. Take fixed probability vectors $p=(p_i)$ and $q_i=(q_{ij})_j$. Write
\[
 m=\sum p_iX_i,\quad z_i=\sum q_{ij}Y_{ij},\quad
 a=\sum p_i^2,\quad b=\sum_i p_i\sum_j q_{ij}^2.
\]
Write $P,S,C$ in order for the expectations of these scalar sums.
\[
\sum_{i\ne k}p_ip_k\langle X_i,X_k\rangle,\quad
\sum_i p_i\sum_{j\ne l}q_{ij}q_{il}\langle Y_{ij},Y_{il}\rangle,\quad
\sum_{i\ne k,j}p_ip_kq_{ij}\langle Y_{ij},X_k\rangle .
\]
For an $L$-Lipschitz ball self-map $f$, let $e^2=\sum_i p_i\,\mathbb E\|X_i-f(z_i)\|^2$. Then
\[
 \left(\mathbb E\|m-f(m)\|^2\right)^{1/2}
 \le e+L\sqrt{3a+b+P+S-2C}.
\]
Thus even displacement just on the sampled means suffices. For $D$ equally weighted parents, each with $D$ equally weighted children, put $h=1-1/D$. If $P/h,S/h\le\alpha+\eta$, $C/h\ge\alpha-\eta$, and the left side is at least $\delta>e$, then for $D\ge2,L>0$
\[
 \eta\ge\frac{(\delta-e)^2/L^2-4/D}{4h}.
\]
Only averages are required. The paper takes $e=0$ and a displacement floor everywhere (CITED Benyamini–Sternfeld, also constructed in Appendix A with $\delta=1/2$).

## Why it works

**CHECKED.** Draw the parent with law $p$. In joint $L^2$, Jensen and the triangle inequality cost $e$ plus $L$ times the root mean square of $z_i-m$. Expansion costs $a$ for identical parents, $b$ for identical siblings and $2a$ for a child paired with its own parent. All remaining terms give exactly $P+S-2C$. With equal weights the unknown background cancels. As a sign check, take independent random orthogonal-direction signs for parents and set all children of each to the negative parent. The mixed exceptional sum is then $-a$.

**PROVED.** For Thompson's group choose separated internal dyadic intervals and scaled copies inside each. Color a dyadic partition by $f$ of the mean of the colors of its normalized restrictions to the intervals, or zero when not respected. Each restriction uses fewer cells. Map each separated pair to a fixed pair by matching gap subdivisions via bisection. Only now choose a fine grid resolving the images for a finite nonempty test set $A$ and all chosen left translates $hA$. Affine transport preserves normalized restrictions. Each separated scalar product is a translate of the same bounded function on $A$ (extend by zero off admissible inputs). Cancellation on the intersection allows $\eta=\max_h|hA\triangle A|/|A|$. Choosing $D>4L^2/\delta^2$ contradicts the CITED Følner criterion.

## Limits

Unequal collision probabilities leave $(a-b)\alpha$ in the separated sum under analogous normalized bounds. The transports must be chosen before $A$. Compact convex finite-dimensional models have fixed points for continuous self-maps. The sampled variant needs a separate reason to stay away from them. I did not verify the companion representation or percolation results.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), failed for translation alone.** Try block observables as colors. A translation cannot change a separation or the block scale. Test the three averaged correlations in a field constant on each large block with independent centered signs across blocks. Distinct parents and the mixed separated sum average to zero but siblings correlate perfectly. Invariance alone cannot equate them (randomize the block origin and take siblings close compared with the block size). A further dynamical comparison is needed.
- **ARGUED · Amenability of self-similar actions (2026-12-28), untested.** Check pair orbits and affine restriction covariance first. Several orbits may still work if the signed weights of each orbit cancel in $P+S-2C$.
