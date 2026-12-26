---
name: Sign obstruction and rank-one bounds for four-spin singlets
does: Tests common entrywise positivity and bounds the rank-one error of a sum of long two-channel products with common end lines.
use_when: Different pairings of four fundamental SU(2) representations occur in one contraction.
kind: decay-and-gaps
field: SU(2) transfer operators
status: conditional
checked: Codex derived this application by hand. Lean 4.37.1 replayed the finite tensor and scalar checks in work/Singlet.lean
source: https://hexagonmath.org/2612.08089v1 §§2–3 for the sign test idea only. The results here are new derivations in this scan, including a conditional use of the library slab-purity argument
found: 2026-12-26
---

## Statement

**CHECKED · Hand derivation.** The source proves a sign comparison for walks. The following calculation tests whether one can copy it on a nonabelian cut. No lattice gap is asserted.

Let $V=\mathbb C^2$ with its defining SU(2) action. Write $\epsilon_{01}=1,\epsilon_{10}=-1,\epsilon_{00}=\epsilon_{11}=0$. In $V^{\otimes4}$ set
$$x_{ijkl}=\epsilon_{ij}\epsilon_{kl},\qquad
 y_{ijkl}=\epsilon_{ik}\epsilon_{lj},\qquad
 z_{ijkl}=\epsilon_{il}\epsilon_{jk}.$$
Let $S$ be their span and $P_i$ the orthogonal projection onto line $i=x,y,z$. Put $A_i(u)=P_i+u(I_S-P_i)$. On the first factor pair indicated by $i$ (12, 13 or 14), average $g\otimes g$ with the other legs unchanged, using Haar probability tilted by $e^{\beta\,\operatorname{tr}(g)/2}$ and normalized. Restriction to $S$ gives $A_i(t_\beta)$. For $\beta\ge1$ and integer $n\ge10\beta$ its $n$th power is $A_i(u)$ with $0\le u\le1/64$. Then
$$8\operatorname{Tr}_S(A_x(u)A_y(u)A_z(u))=(1+u)(10u-1-u^2),\qquad
\operatorname{Tr}_S(A_xA_yA_z)\le-3/64.$$
There is no simultaneous basis making these three matrices entrywise nonnegative.

**CHECKED · Positive bound retaining signs.** Form a finite sum $K=\sum_w c_w K_w$ with real or complex coefficients. Each $K_w$ is a product of at least two $A_i(u)$, with $0\le u\le1/64$ allowed to vary. All words have the same rightmost line $p$ and same leftmost line $q$. Fix unit vectors on these lines and let $a_w=\langle q,K_wp\rangle$. Assume
$$0<W=\sum_w|c_wa_w|,\qquad |\textstyle\sum_w c_wa_w|\ge3W/4.$$
Then $K$ admits a rank-at-most-one approximation with Hilbert–Schmidt error at most $(25/1728)\|K\|_{HS}$.

**ARGUED · Conditional slab test.** Suppose a nonzero whole half-slab operator $H$ admits $H=UKV^*+E$ for isometries $U,V$ from $S$ to the endpoint spaces, with $\|E\|_{HS}\le\|H\|_{HS}/400$. The same conclusion holds for $H$ with constant $1/55$. The [one-link test](link-band.md) below rules out taking even one raw output link in the fundamental band on the weak family. An embedding involving many link representations remains open.

## Why it works

**CHECKED · Pair average.** We have $x+y+z=0$, squared norms 4 and off-diagonal products $-2$. Thus $S$ is a plane and unit lines have mutual inner products $-1/2$ in these orientations. For pair 12, antisymmetrizing the first two indices in $S$ gives $P_x$ (the transposition sends $x$ to $-x$, $y$ to $-z$ and $z$ to $-y$). The other pairs follow by relabeling. The class average acts identically on the alternating line. It is scalar on the symmetric square since commuting with the diagonal torus makes it diagonal in the three distinct weights, and a rotation mixing the two basis vectors sends the first square to a vector with all three components nonzero. Taking its trace gives $t_\beta=(4\mathbb E_\beta r^2-1)/3$ for $r=\operatorname{tr}(g)/2$.

Identify SU(2) with the unit quaternions. Uniform sphere measure is Haar since multiplication is orthogonal. The first coordinate has density proportional to $\sqrt{1-r^2}$ on $[-1,1]$ before tilting, with second moment $1/4$. For even tests the tilt is $\cosh(\beta r)$, increasing in $|r|$, so $t_\beta\ge0$ by nonnegative covariance. Integrate the derivative of $(1-r^2)^{3/2}e^{\beta r}$ to obtain $1-t_\beta=4\mathbb E_\beta r/\beta$. The mean increases with derivative equal to the variance. At one it is at least $1/(4\cosh 1)>1/8$ by $r\sinh r\ge r^2$. Hence $t_\beta^n\le e^{-n/(2\beta)}\le e^{-5}<1/64$.

**CHECKED · Closed sign test.** In the basis $x,y$, the three doubled operators are
$$\begin{pmatrix}2&u-1\\0&2u\end{pmatrix},\quad
\begin{pmatrix}2u&0\\u-1&2\end{pmatrix},\quad
\begin{pmatrix}1+u&1-u\\1-u&1+u\end{pmatrix}.$$
Multiplication gives the formula. Independently, expand $A_i=uI+(1-u)P_i$. The traces of one, two distinct and three cyclic projectors are $1,1/4,-1/8$. This gives $2u^3+3u^2(1-u)+3u(1-u)^2/4-(1-u)^3/8$, the same polynomial. A product of entrywise nonnegative matrices has nonnegative trace.

**CHECKED · Product estimate.** Track the image of $p$ from right to left. Immediately after the first factor its magnitudes parallel and perpendicular to the current line are $(A,B)=(1,0)$. At the next factor they satisfy $C\ge A/2-B$, $D\le(A+B)/64$. Thus $16B\le A$ propagates as $16D\le C$, and $C\ge3A/8$. After one factor the absolute determinant is at most $A^2/64$. At every further step it is divided by at least 64 (or becomes zero), so after that step it is at most $C^2/576$. This is again at most $C^2/64$.

In the output and input orthonormal bases starting with $q,p$, write a word as $\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)$. The forward and adjoint estimates give $|b|,|c|\le|a|/16$. Since $|ad|\le|\det K_w|+|bc|$, we have $|d|\le(1/576+1/256)|a|=13|a|/2304$. For the sum use the same letters with a prime. The hypothesis implies $|b'|,|c'|\le|a'|/12$ and $|d'|\le13|a'|/1728$. Change only $d'$ to $b'c'/a'$. The determinant becomes zero, at cost at most $(13/1728+1/144)|a'|$. For the whole operator use $\|K\|_{HS}\le\|H\|_{HS}+\|E\|_{HS}$ and $(401/400)(25/1728)+1/400\le1/55$.

## Limits

**CHECKED · Two ways the test can fail.** Common end lines matter. Summing $A_i(u)^2$ over the three choices gives $3(1+u^2)I_S/2$, which has two equal singular values even at $u=0$. With fixed endpoints the leading entries can still cancel. For instance at zero, $P_xP_yP_x$ and twice $P_xP_yP_zP_x$ sum to zero. The negative trace concerns the three pair averages on $S$ only. The plaquette integral for a whole slab has additional couplings, representations and multiplicities. Treating the pair averages as independent lattice steps would be unjustified.

**CHECKED · Formal scope.** [Lean source](../work/2026-12-26/b11/Singlet.lean), axioms and build, kernel replay. The tensor sums, orthogonal-pair sign rectangle, trace polynomial, sign estimate, scalar cone, determinant, corner and mixture inequalities, tail constant and integer budget are replayed. The identification with Haar integration, induction along words, norm arguments and Wilson application are hand mathematics. No claim that the assumptions hold on a Wilson family.

## Tried on

- **Raw boundary channel (2026-12-26), failed.** For an even Wilson box with longest length at least $\log\beta$ and $\beta\ge1296$, support on a single fundamental link at either end contradicts the error allowance. See [link-band](link-band.md). The test concerns Fourier support in the original link variables. It allows a collective coordinate built from growing bands.

- **Yang–Mills (2026-12-26), worked locally, open for full slabs.** On the four successive rectangular doublings at fixed coupling and even side $D$, take $H=T^{D/2}$ for the axis being doubled. First test if the two-dimensional compression leaves at most $1/400$ of the Hilbert–Schmidt norm and if the surviving words keep $3/4$ of their absolute leading mass. Either failure rejects this particular fit. For any successful fit a rank-one error $1/55$ implies $\operatorname{Tr}[(H^*H)^2]/(\operatorname{Tr} H^*H)^2\ge(1-1/55^2)^2$ by retaining the largest singular value. The four log costs with weights $8,4,2,1$ sum to at most $30/3024<1/100$. A single abelian charge on each leg has no such plane or negative triple. The scalar approximation argument is group-independent, so an actual Wilson fit would have to use more structure.
