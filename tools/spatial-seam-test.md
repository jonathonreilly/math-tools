---
name: Detecting a change of wiring from spatial Wilson loops
does: Distinguish a doubled torus from two separate ones with exponentially small error even after erasing every temporal link.
use_when: A proposed exchange preserves local spatial records on both sides of the seam and relies on those records being hard to distinguish.
kind: counterexample
field: Lattice gauge theory and probability
status: claimed
checked: Codex derived the spatial test by hand. Lean checks the curl algebra, constants and aggregation inequalities only. New argument, pending independent review.
source: https://arxiv.org/pdf/2612.37460v1 Cases 1–2, Eqs. (12)–(18), pp. 3–7, distinguishing what survives folding, inspiration only. Local synthesis using LIBRARY plaquette-moments and forest-affinity
found: 2026-12-29
---

## Statement

ARGUED · **Proposed obstruction.** This is a deduction here. The source paper proves a coding result. Fix a four-dimensional periodic rectangular lattice with time length \(D\ge4\), spatial side lengths \(N_j\ge 12\), and \(V=N_1N_2N_3\). Use one independent Haar probability reference per positive link in \(\mathrm{SU}(2)\), weight
\[
 \exp(-\beta\sum_p d_p),\qquad d_p=1-\tfrac12\operatorname{Re}\operatorname{tr} U_p ,
\]
once per geometric face. Label two copies 0 and 1. Call the last and first spatial rows \(L_i,U_i\). In law \(P\) close \(L_i\) onto \(U_i\), in \(Q\) onto \(U_{1-i}\). Normalize each law separately. Thus \(Q\) is a single time circle of length \(2D\). Keep the same spatial link labels in both laws.

There exist absolute \(c,C>0,\ \beta_0<\infty\) and a test at each \(\beta\ge\beta_0\), using only bounded-length **spatial loop traces** on
\[
                 L_0^-,L_0,U_0,U_0^+,L_1,U_1 ,
\]
whose two error probabilities are each at most \(C e^{-cV}\). Superscripts mean one row earlier or later within copy zero. No temporal links are observed. The patch size and loop list are fixed in lattice units. No useful numerical onset is asserted.

Consequently for any record containing the test, the common positive submass of its two distributions is at most \(2Ce^{-cV}\), and their Hellinger affinity is at most \(2\sqrt C e^{-cV/2}\). Split the integral on the two decisions and use Cauchy–Schwarz. The conclusion concerns the two **normalized record laws**.

## Why it works

**1. Specify the observations.** CHECKED · Pack translated spatial patches with origins \(6(i_1,i_2,i_3)\), \(0\le i_j<\lfloor N_j/6\rfloor\). Each contains the vertices
\[
 [-1,2]^2\times[-1,1]
\]
relative to its origin and all internal spatial edges. The number \(n\) of patches is at least \(V/12^3\). No face touches internal links of two patches. In every patch take the unit square in directions 1 and 2 at the origin and orient its perimeter cyclically. Choose a fixed spanning tree missing those four edges. It exists since deleting each perimeter edge leaves its detour through the layer at height 1. Use that same tree on each of the six rows.

Put the tree links equal to identity by transporting from a root, separately on each row. Every remaining edge angle is determined by a spatial loop trace around its fundamental cycle. Here \(\tau(g)=\operatorname{Re}\operatorname{tr}(g)/2=\cos(\operatorname{angle} g)\). The residual root conjugation is harmless. Call the eight perimeter links on \(L_0,U_0\) the free links. The observable mask \(F_i\) requires **every other** internal spatial edge in those six tree frames to have angle at most \(\eta/\sqrt\beta\), where \(\eta=1/2500\). This uses no free link. With \(p_i\) the square on \(L_0\), set \(Y_i=e^{-\beta d_{p_i}}\). Decide \(P\) if
\[
 \sum_i 1_{F_i}(Y_i-574/1000)<0,
\]
and \(Q\) otherwise. The small mask frequency will affect the exponential rate.

**2. A tail estimate for many bad patches.** CITED · Use the comparison in the library's `plaquette-moments.md`. Here is the rectangular argument so its use can be checked. For any set \(S\) of distinct faces in either system,
\[
 \mathbb E\exp((\beta/4)\sum_{S}d_p)\le 2^{3|S|/4}.                 \tag{1}
\]
CHECKED · In one chosen time direction, halving a temporal coupling multiplies the positive one-link convolution operator by at most \(2^{3/2}\) in quadratic form order. Indeed for \(b>0\) the central kernel \(e^{-b(1-\tau)}\) has scalar integral \(z_b\) and multiplier \(z_b I_k(b)/I_1(b)\) in dimension \(k\) by the character sine integral. The normalized part increases with \(b\). Each ratio \(I_{j+1}/I_j\), \(j\ge1\), is the mean of \(t\) for density proportional to \(e^{bt}(1-t^2)^{j-1/2}\) on \([-1,1]\) by the integral for \(b^{-j}I_j\). Its derivative is a variance. Also \(b^{3/2}z_b\) increases, as substitution of \(v=b(1-t)\) leaves a constant times the integral of \(e^{-v}\sqrt{v(2-v/b)}\) on \([0,2b]\).

Tensor within a step, compress by gauge projection and sandwich by the spatial half weights. Central convolution commutes with the independent endpoint actions. Each modified step \(T_j\) therefore satisfies \(0\le T_j\le 2^{3m_j/2} T\) when \(m_j\) faces were changed. For period \(l\), Schatten Hölder bounds the absolute product trace by \(\prod_j(\operatorname{Tr}T_j^l)^{1/l}\). Eigenvalue monotonicity bounds this by \(2^{3\sum m_j/2}\operatorname{Tr}T^l\). All transfers have continuous kernels on a compact slice and are Hilbert–Schmidt. The four choices of time, each halving the marked faces containing that direction, count each face twice. Ordinary Hölder with four equal exponents gives (1). For two boxes multiply the bounds.

CHECKED · For disjoint lists of at most \(M\) faces per patch and any fixed \(\xi>0\), choose \(K\) so large that the probability of more than \(\xi n\) lists containing an angle \(>K/\sqrt\beta\) is exponentially small in \(n\). Indeed \(1-\cos t\ge2t^2/\pi^2\) on \([0,\pi]\), so the probability is at most
\[
 \exp\{n[(3M/4)\log2-\xi K^2/(2\pi^2)]\}.
\]
There is no independence assumption on plaquette values.

**3. The mask occurs with positive density.** ARGUED · Let \(G_i\) require every face incident to any internal spatial edge of the six patches at location \(i\) to have angle at most \(K/\sqrt\beta\). Use step 2 with \(\xi=1/4\) and fixed \(K\). Conditional on all links except the internal non-tree spatial edges of those six rows in all patches, patches are independent. Let \(q_i,p_i'\) denote the conditional probabilities of \(G_i,F_i\). There is a constant \(a>0\) independent of the exterior, volume and sufficiently large \(\beta\) with \(p_i'\ge a q_i\).

To see this, if \(G_i\) is possible, every internal edge in tree gauge has angle at most \(A K/\sqrt\beta\) on \(G_i\). Each fundamental loop in this finite cubical patch contracts by a fixed finite list of face moves, each contributing a conjugated face or its inverse. The bi-invariant triangle inequality gives \(A\). All variable links thus lie in balls of radius \(AK/\sqrt\beta\) with fixed centers, since tree links are conditioned on. Require them all, including the eight free links, to lie instead in the concentric balls of radius \(\eta/\sqrt\beta\). These balls imply \(F_i\). Relative to any one configuration in \(G_i\), each incident face angle is then bounded by \((K+4(AK+\eta))/\sqrt\beta\), by replacing the links one at a time. The new local action is bounded by a fixed constant, while the original weight is at most one after removing exterior factors. The Haar ball volumes scale between positive multiples of the radius cubed for small radii. Comparing the two finite products proves the claim.

By conditional Hoeffding, \(\Pr(\sum q_i<n/2)\) is at most \(\Pr(\sum1_{G_i}<3n/4)+e^{-n/8}\). Using conditional Hoeffding again for \(F_i\) gives at least \(\alpha n\) masks, \(\alpha=a/4\), outside an exponentially small event. No lower bound uniform in a mask radius tending to zero faster than \(\beta^{-1/2}\) is used.

**4. Integrate the eight free links last.** ARGUED · Change the conditioning. Fix all other raw links, including temporal ones, for analysis only. The masks are known and the remaining patch experiments are independent. Say a patch has controlled frames if the temporal faces over every tree edge in the steps incident to the two free squares have angle at most \(B/\sqrt\beta\). This condition too uses no free links. By step 2, now with \(\xi=\alpha/4000\), choose \(B\) so at most \(\alpha n/4000\) patches violate it outside an exponentially small event. The order of choices is \(\eta,K,a,\alpha,B\), then a sufficiently large \(\beta\).

On a masked, controlled patch each inter-row transport \(g_v\) in tree gauges differs from its root transport by angle \(O(B/\sqrt\beta)\). On tree edges the face angle is exactly the distance of the corresponding temporal links. Write \(g_v=\exp(h_v/\sqrt\beta)g_*\) with bounded \(h_v\). Identify unit quaternions with \(\mathrm{SU}(2)\), and its imaginary algebra with \(\mathbb R^3\) so \(\tau(\exp x)=\cos |x|\). Write the four oriented free links of the lower row as \(\exp(x_j/\sqrt\beta)\) and of the upper as \(\exp(y_j/\sqrt\beta)\). A temporal comparison with a neighboring oriented edge of coordinate \(w_j\) transports it to first order to
\[
                 Rw_j+h_{\mathrm{tail}(j)}-h_{\mathrm{head}(j)}
\]
where \(R=\operatorname{Ad}(g_*)\) is the same rotation on all four edges. For backward transport use the inverse temporal links. **The gradient terms sum to zero around the square.** This removes the potentially large hidden offsets in the statistic of interest.

CHECKED · Each free edge is in the central face, three other spatial faces and two temporal faces. Each other spatial face contains just that one free edge, compared to a three-edge path of scaled length at most \(3\eta\). The two outer temporal comparisons use masked neighbors, of scaled length at most \(\eta\) before transport. In law \(P\) the remaining comparison couples the two free perimeters. In \(Q\) each compares to a masked edge of the other copy. With \(S_x=\sum x_j\) and similarly \(S_y\), twice the limiting negative log density up to constants is
\[
 |S_x|^2+|S_y|^2+5\sum_j(|x_j|^2+|y_j|^2)
 -2\,1_P\sum_j x_j\cdot R y_j
 -2\sum_j(b_j\cdot x_j+c_j\cdot y_j).
\]
Here \(1_P\) names the wiring. The coupled comparison contributes one diagonal per edge as well as the cross term. The sums of \(b_j\) and of \(c_j\) each have norm at most \(4(3\cdot3+2)\eta=44\eta\). In the paired case the bound improves to \(40\eta\). These are bounds on the sums. The individual coefficients can depend on \(B\).

ARGUED · Uniformity of this limit follows by subsequences. Along any sequence of masked, controlled exteriors and \(\beta\to\infty\), extract convergent scaled nonfree edges, transports at roots and bounded \(h_v\) on the fixed patch. On bounded sets group multiplication linearizes uniformly and \(\beta(1-\cos(t/\sqrt\beta))\to t^2/2\). In exponential coordinates of radius \(\pi\sqrt\beta\) the scaled Haar Jacobian after dropping its common factor is bounded by one and tends to one. One noncentral spatial face per edge alone bounds the density by \(\prod_j e^{-2(|x_j|-3\eta)_+^2/\pi^2}\) times the identical bound in \(y\). All other factors are at most one. The limit integral is positive, so dominated convergence applies to normalized means too. This is a fixed-dimensional calculation with an exterior bound, independent of the total volume.

**5. The signal and the error exponent.** CHECKED · The unit constant vector on four edges is \((1,1,1,1)/2\). Its coordinates \(u=S_x/2,v=S_y/2\) decouple from the other modes because the rotation is common. Rotating the second variable, their precision per component is
\[
 P:\begin{pmatrix}9&-1\\-1&9\end{pmatrix},\qquad Q:9I_2.
\]
Thus \(S_x\) has component variance \(9/20\) in \(P\) and \(4/9\) in \(Q\). Its mean has norm at most \(1/400\). Each linear coefficient on a unit mode has norm at most \(22\eta\le10/1000\). For \(P\), twice the row sum of the inverse precision times \(10/1000\) gives \(2(9+1)(10/1000)/80=1/400\). For \(Q\) the same estimate gives \(2(10/1000)/9<1/400\).

For a Gaussian of mean \(m\) and component variance \(v_0\), the limiting mean of \(Y_i\) is
\[
 (1+v_0)^{-3/2}\exp(-|m|^2/(2(1+v_0))).
\]
In \(P\) it is at most \((20/29)^{3/2}<0.573\). In \(Q\) it is at least \((9/13)^{3/2}(1-1/320000)>0.575\). The margins are strict, so these same two thresholds hold at all sufficiently large \(\beta\). With \(f\ge\alpha n\) masks and at most \(\alpha n/4000\) uncontrolled patches, the conditional mean of the decision sum has the correct sign and absolute value at least \(3\alpha n/4000\). Conditional Hoeffding for variables of range at most one gives error at most \(e^{-2(3\alpha/4000)^2 n}\) on these exteriors. Add the exceptional probabilities in steps 3–4.

## Limits

ARGUED · Only exchanges retaining these labelled spatial observations are tested. Averaging out the test, changing the observation under the map, or using a physical separation between all retained rows may evade it. The library's `forest-affinity.md` tests old time-like plaquettes. Erasing all temporal links erases that test. Here the hidden relative transports cancel only in the local curl, after controlling their variation. The proof sacrifices the rate to get a fixed positive density of informative environments.

CHECKED · [Lean algebra](../work/2026-12-23/b20/Transfer.lean) and log concern the perimeter decomposition, precision, rational thresholds and count arithmetic. [Separate elimination](../work/2026-12-23/b20/curl-check.py) builds the eight-link Hessian from its 38 or 42 incident faces and solves against the lower curl. The output also gives cross covariances \(1/20\) and zero. These checks do not formalize Wilson integration, localization, concentration or the limiting argument.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — The [signed bridge test](signed-bridge.md) fails at bounded second moment if its projected record keeps these patch observations. Try a bridge whose visible rows stay a positive physical distance apart. This obstruction also has a circle version with a one-component Gaussian and different thresholds. It cannot explain a nonabelian gap and gives no lower bound on the pressure difference.
