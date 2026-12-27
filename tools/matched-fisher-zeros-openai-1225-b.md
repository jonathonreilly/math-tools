---
name: A finite correction for unmatched Fisher zeros
does: Choose which poles to cancel and which to retain in a signed correction to a long Taylor agreement.
use_when: Two extensive log partition functions agree to high order and either avoiding all zeros or treating each inverse moment separately is too costly.
kind: comparison
field: Complex analysis and statistical mechanics
status: claimed
checked: Codex rederived the previous Poisson formula and checked the new weighted derivative estimate and its failure threshold by hand. This Wilson application is outside the paper. No Wilson zeros were measured.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L23508-L23649 (Synthetic IV, §48 weighted residue lemma and §50 lines 24630–24700. Adaptation here. Earlier disc method motivated by https://hexagonmath.org/2612.08259v1 §2)
found: 2026-12-27
---

## Statement

**CHECKED · weighted correction, derived here.** Let \(F_j\) be holomorphic near \(|z|\le2\), \(F_j(0)=1\), \(F_j>0\) on \([0,t]\), \(0<t<1\), and \(\log|F_j|\le A_j\) on that disk. For real weights \(c_j\) on a finite list put
\[
 f=\sum_j c_j\log F_j,\quad A=\sum_j|c_j|A_j.
\]
Assume the analytic germ at zero satisfies \(f=O(z^m)\), integer \(m\ge1\). Continue along the segment. At each distinct zero \(a\) in \(|z|<1\) set \(d_a=\sum_j c_j\operatorname{ord}_a F_j\), ignoring zeros with \(d_a=0\).

Choose **any** holomorphic \(W\) in the unit disk with \(|W|\le1\) and \(b=\min_{[0,t]}|W|>0\). Then
\[
 \left| f(t)-\sum_a d_a W(a)
  \int_0^t\frac{(x/a)^{m-1}}{(x-a)W(x)}\,dx\right|
 \le \frac{43A}{b}\frac{t^m}{1-t}.
 \tag{1}
\]
One Blaschke factor \((z-a)/(1-\bar a z)\) removes a pole whatever its multiplicity. Zeros of \(W\) near a cluster damp the entire cluster. The price is paid only through \(b\) in the error. The integrals use the actual \(W\) along the path.

**CHECKED · previous unweighted alternative retained.** For two terms \(f=f_1-f_2,\ f_j=\alpha_j\log |F_j|\), \(\alpha_j>0\), it suffices for this alternative to assume holomorphy near the closed unit disk, no zeros on its boundary or at \(0,t\), and agreement of real Taylor coefficients through degree \(m-1\) along the real axis. Let \(B\) be harmonic and continuous up to that boundary and majorize both there. With the same signed multiplicities and
\[
 c=\frac{2t^m}{1+t^{2m}},\qquad w_k=\frac{t^k-t^{2m-k}}{1+t^{2m}},\qquad
 R(a)=\log\left|\frac{t-a}{1-\bar a t}\right|-w_0\log|a|
 +\sum_{k=1}^{m-1}\frac{w_k}{k}\Re(a^{-k}-\bar a^k)
\]
one has
\[
 |f(t)-\sum_a d_a R(a)|\le c(2B(t)-f_1(t)-f_2(t)).
 \tag{2}
\]

## Why it works

**PROVED** in IV §48 the paper inserts a bounded holomorphic multiplier into a contour formula for a logarithmic derivative and averages over radii. In §50 the comparison denominator is normalized at the query. **CITED** its Euler decay and global pole data come from IV's earlier sections using Synthetic II and III. Formula (1) uses those two ideas in a disk with no arithmetic inputs.

**CHECKED.** Write \(H=\sum c_j F'_j/F_j\). Its poles are simple, regardless of multiplicities. Use area normalized by \(\pi\) on the unit disk. For one \(F_j\), choose \(3/2\le s\le8/5\) avoiding zeros on its circle. Jensen at radius two gives at most \(5A_j\) zeros inside \(s\). Divide them out by radius-\(s\) Blaschke factors. The holomorphic log of the quotient has real part \(\le A_j\) and nonnegative real part at zero. Carathéodory bounds its derivative on the unit disk by \(2A_js/(s-1)^2\le12A_j\). Each removed log derivative has area norm \(\le5\). Indeed \(1/(z-a)\) costs at most three by integrating separately within distance one and outside, and the reflected term costs at most two. Thus \(\|H\|_1\le37A\).

Put \(G=WH-\sum_a d_aW(a)/(z-a)\). This is holomorphic with \(\|G\|_1\le43A\), since at most \(A_j/\log 2\le2A_j\) zeros per function lie inside one. The germ \(WH\) starts at degree \(m-1\). The coefficients of \(G\) through degree \(m-2\) therefore equal those of the negative pole sum. Adding the poles back gives precisely \(\sum_a d_aW(a)(z/a)^{m-1}/(z-a)\) plus the high Taylor tail of \(G\). Angular extraction followed by radial integration gives \(|[z^k]G|\le(k+2)\|G\|_1/2\). Divide by \(W(x)\), integrate, and use \((k+2)/(2k+2)\le1\) to obtain (1).

For (2) remove the Green terms \(\log|(z-a)/(1-\bar a z)|\) to get harmonic \(H_j\) between \(f_j\) and \(B\). In the Poisson integral for \(H_1-H_2\), replace \(P_t\) by \(P_t(1-c\cos m\theta)\). Its coefficients are \(w_{|k|}\) below degree \(m\) and zero thereafter, by \(P_t\)'s coefficients \(t^{|k|}\). Bound the removed part by positivity against \(2B-H_1-H_2\). The low coefficients come entirely from the negative Green sum by agreement. Adding its value at \(t\) gives (2).

## Limits

The two corrections use different weights and errors. Very small \(b\) or large signed inverse powers can destroy a bound. A constant multiplier in (1) gives the ordinary partial-fraction remainder. A zero on the path obstructs the integral. For (2), \(F_1=1-(z/a)^m,\ F_2=1,\ 0<a<t\) gives cancellation of all nonconstant inverse moments by symmetry. Formula (2) still applies to log moduli. For unit weights the exact residual is \(\log(1-(at)^m)+(w_0-1)m\log a\), by multiplying over the roots.

## Tried on

- **CHECKED · Yang–Mills (2026-12-27), failure of full pole removal on a linear disk.** Center the Wilson action by retaining just the sum of six plaquette half-traces per site. The removed constant cancels. Set \(F_j(z)=Z_j(Lz)\) in that convention for sides \(D,2D\), \(L>\beta>0,\ t=\beta/L\), weights \(16,-1\). Thus \(A\le384LD^4\) in (1). The library's winding-minors calculation gives \(m=4D\) for \(D\ge5\) and \(C_m=[z^m]f=192D^3(L/4)^m\). A quick derivation is below. If \(W\) kills every unmatched pole then \(G=WH\), so \(m b|C_m|\le(m+1)43A/2\) by the coefficient estimate at \(m-1\). Consequently the **error allowance** in (1) is at least
\[
 \frac{2m}{m+1}\frac{192D^3(\beta/4)^m}{1-t}.
\]
For \(\beta\ge4\) this alone cannot certify \(1/100\), no matter how few poles survive exact matching. This is a lower bound on a proposed bound, never on the physical defect. **ARGUED · open.** Keep a nonempty signed correction, use a nonlinear chart, or use sharper information on the tail. Test the analogous leading coefficient first. The corresponding abelian calculation has scale 2 in place of 4, so the order of vanishing alone cannot distinguish the theories.

  **CHECKED** on doubling one axis with transverse volume \(V\), expand the cross-slice kernel after subtracting each edge factor's Haar mean. A surviving edge set has no leaf by Haar integration. For side lengths at least five the first nonempty sets are elementary squares. Four half-traces and four fundamental orthogonality integrals give the order-four kernel \(256^{-1}\sum_p\operatorname{tr}U_p\,\operatorname{tr}V_p\) for the two boundary configurations. These \(3V\) characters are orthonormal and centered. The scalar term times the within-layer weight is rank one. On the exterior square the first coefficient is therefore the projection onto the wedges of the constant with those characters divided by 256. Taking its \(D\)-th power and using \(2\operatorname{tr}\wedge^2 T^D=(\operatorname{tr}T^D)^2-\operatorname{tr}T^{2D}\) gives \(6V/256^D\). The four transverse volumes \(2^iD^3\) have weights \(2^{3-i}\). This yields the coefficient above.

  **CHECKED · finite conditioning test.** Centering improves the earlier \(2688\) in (2) to \(768\). With \(D\ge4,\ 2\beta<L<3\beta\) avoiding boundary zeros, take any \(1\le k\le4D\), use \(m=k\) in (2), and let \(S_k\) be its signed correction at \(t=\beta/L\). Girth still gives the order bound at four, although additional cycles enter. Use \(B=96LD^4\), \(c\le2t^k\), and nonnegative centered log partition functions on the real ray by Jensen. Thus
  \[
  |f(t)-S_k|\le384LD^4t^k\le768\beta D^4\,2^{-k}.
  \]
  At most \(36\beta j^4/\log 2\) zeros of the side-\(j\) partition function lie inside the physical circle of radius \(L\), by Jensen at \(6\beta\). For \(1\le l< k\),
  \[
  \left|\sum_a d_a(a^{-l}-\bar a^l)/l\right|\le4B.
  \]
  Indeed the left side is the modulus of a Taylor coefficient of an analytic function with real part \(H_1-H_2\). Apply Carathéodory separately to \(B-H_j\), each nonnegative and at most \(B\) at zero. This moment argument uses the **complex** Taylor agreement of the centered logs. Separate inverse powers have no such guarantee. For fixed desired error \(\epsilon>0\), take \(k=\max(1,\lceil\log_2(768\beta D^4/\epsilon)\rceil)\) if \(k\le4D\). The two logarithmic terms still need the full interior divisor. No Wilson zero locations, uniform signed estimates or phase identification are established. The [pinned calculation](pinned-pole-budget.md) tests full removal under the physical law.
- **ARGUED · Three-dimensional Ising Fisher zeros, untested.** Compare the cost of killing a sparse cluster with the remaining signed contribution across a critical window.
