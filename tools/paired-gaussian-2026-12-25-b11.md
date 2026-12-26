---
name: Cancellation of short walks in paired Gaussian determinants
does: Bound a torus doubling defect for finite-range precision matrices, including a covariant case with spectral floor proportional to inverse side squared.
use_when: The two tori have one common covering operator but the condition number may diverge quadratically.
kind: bound
field: Lattice field theory
status: conditional
checked: Reader derived the heat split and holonomy example by hand. Lean 4.37.1 checked the rational budget and selected algebra only.
source: https://arxiv.org/pdf/2612.40867 §II equations (29)–(37), PDF p. 4, for the scalar cyclic determinant. Extension of the 2026-12-22 paired-gaussian entry. Neither source claims the heat bound.
found: 2026-12-26
---

## Statement

CHECKED by hand, conditional on the stated precision and covering data. Write $Z_L$ for the real Gaussian integral with Lebesgue measure and exponent $-\langle u,A_Lu\rangle/2$ on a four-torus of integer side $L$. Put $\Phi=16\log Z_D-\log Z_{2D}$. Extensive constants cancel.

**New bound with a shrinking spectral floor.** Take $D\ge30$, at most three real components at each site, and
$$\langle u,A_L u\rangle=\sum_x\sum_{i=1}^4\|u_x-U_{x,i}u_{x+e_i}\|^2+\sum_x\langle u_x,V_xu_x\rangle.$$
The first sum means all sites and the four positive directions. The $U$ are orthogonal with inverse on reversal, $V_x$ are symmetric positive semidefinite, and all coefficients on the double are periodic repetitions of those on the small torus. If
$$A_{2D}\succeq (256/D)^2 I,\qquad\text{then}\qquad |\Phi|<1/250.$$
Restriction to periodic vectors gives the same floor on $D$. No uniform upper spectral bound or positive lower bound on $V$ is required.

**Earlier finite-range bound retained.** For $p$ coordinates per site take periodizations including all images of one symmetric $D$-periodic precision kernel of range $r\ge1$ in the maximum norm. If both spectra are in $[a,b]$, $0<a<b$, put $h=\lceil D/r\rceil$, $q=(\sqrt{b/a}-1)/(\sqrt{b/a}+1)$. Then
$$|\Phi|\le32pD^4 q^h/[h(1-q)].$$
Orthogonal block-local hard constraints tiled identically are allowed for this second bound, with induced Euclidean measure and identity on omitted directions if $1\in[a,b]$. A delta-function measure can require a separate coarea factor.

## Why it works

CHECKED. For the earlier estimate write $B=((a+b)I-2A)/(b-a)$, so $A=(\sqrt b+\sqrt a)^2(I-2qB+q^2I)/4$. On $B=\cos\theta$ the nonconstant log terms are $-2q^m\cos(m\theta)/m$. Traces of all polynomials of degree below $h$ agree after volume weighting since walks that short cannot wind. Bound each remaining Chebyshev operator by one and sum the two tails.

For the new estimate use
$$\Phi=\tfrac12\int_0^\infty [16\,\mathrm{Tr}\,e^{-tA_D}-\mathrm{Tr}\,e^{-tA_{2D}}]\,dt/t.$$
This follows by integrating differences of scalar exponentials with equal total dimensions. Let $H_L(t)$ be the free scalar heat trace for $U=1,V=0$. Write $p\le3$ for the fiber dimension. Expand the heat semigroup in jumps around its diagonal $8I+V$. A path with holding times summing to $t$ contributes $e^{-8t}$ times products of transports and contractions $e^{-sV_x}$ integrated over the jump simplex. Each fiber trace has modulus at most $p$. Walks with displacement in $(2D\mathbb Z)^4$ cancel exactly using the common lift and 16 starting copies. All other walks closing on $D$ occur with positive weight in the free difference. Thus
$$|16\,\mathrm{Tr}\,e^{-tA_D}-\mathrm{Tr}\,e^{-tA_{2D}}|\le p[16H_D(t)-H_{2D}(t)],\qquad
\mathrm{Tr}\,e^{-tA_L}\le pH_L(t).$$
Absolute summability follows already from $8^n t^n/n!$ before the common exponential.

**Short times.** Set $t_0=D^2/1024$, $\mu=60/D$. Up to $t_0$ insert $e^{-\mu^2 t}$ at cost $e^{3600/1024}<81$. Extend the now positive majorant to infinity. The short contribution is at most $81p$ times the free scalar defect with precision $-\Delta+\mu^2$.

CHECKED using [reciprocal roots](replica-roots.md). Double one direction at a time. For fixed transverse frequencies $k_i$ in centered representatives of periods $L_i\in\{D,2D\}$, set
$$w^2=\mu^2+4\sum_{i=1}^3\sin^2(\pi k_i/L_i),\quad E=2\operatorname{arsinh}(w/2),\quad z=e^{-DE}.$$
The remaining symbol is $2\cosh E-2\cos\theta$, so its length-$n$ determinant is $e^{nE}(1-e^{-nE})^2$ by multiplying over roots of unity. The mode's contribution to $2\log Z_{\rm before}-\log Z_{\rm after}$ is $\log[(1+z)/(1-z)]$. This second derivation checks the sign of the winding comparison.

Since $w\le4$, concavity of $\operatorname{arsinh}$ and $\operatorname{arsinh}(2)>\log4>4/3$ give $E\ge 2w/3$. The sine chord bound and Cauchy give $Dw\ge\sqrt{60^2+4|k|^2}\ge(60+2|k|_1)/2$. Thus $z\le e^{-20}e^{-2|k|_1/3}$. The mode log is at most $4z$ since $z<1/2$. Extend to $\mathbb Z^3$, summing three geometric series with ratio $e^{-2/3}<3/5$, each sum at most four. Using $e>8/3$ and telescoping weights $8,4,2,1$ gives short cost at most
$$81\cdot3\cdot15\cdot4\cdot64(3/8)^{20}.$$

**Long times.** With $\lambda=(256/D)^2$ split off $e^{-t\lambda/2}$ and bound the remaining trace by $pH_L(t/2)$. For $s\ge t_0/2$ the scalar sine bound gives
$$H_L(s)\le\left(\sum_{k\in\mathbb Z}e^{-16sk^2/L^2}\right)^4
\le(1+\sqrt\pi L/(4\sqrt s))^4\le49^4.$$
The last inequality uses $L\le2D$, $\pi<4$, $\sqrt2<3/2$. With $t_0\lambda/2=32$, the long cost is bounded by $51\cdot49^4/(64\cdot2^{32})$, using $\int_{32}^\infty e^{-u}du/u\le e^{-32}/32$. CHECKED in [Lean](../work/Gaussian.lean), [log](../work/gaussian-02.log), that the two rational bounds sum to less than $1/250$. The analytic and operator estimates are hand arguments.

## Limits

The heat comparison uses a sitewise contraction between orthogonal jumps. Arbitrary hard projections, first-order mixing terms, negative potentials and gauge-fixed Hessians do not automatically have it. The double must actually repeat the coefficients. Positive spectral floors alone do not couple independent backgrounds. The old condition-number estimate remains useful for other kernels and constrained domains. The original entry's two numerical block examples remain applicable under their original hypotheses.

**CITED provenance of the earlier bound.** LIBRARY/tools/paired-gaussian.md (2026-12-22), using the finite-range strategy in [BaseFRWhite, lines 342–400](https://github.com/scottnarmstrong/balaban-lean/blob/493e9eb97292ebf6070c1c217a09bcf1adc23857/Balaban/LargeField/Base/BaseFRWhite.lean#L342-L400) and the determinant question in [the Abelian Higgs paper, §8](https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf). Its two scale checks use side-five blocks, dimension at most 12 per fine site, $p\le7500$, $r=1$, $D_j=5^jD_0$. With $u$ the norm squared, $E$ the nearest-neighbor energy, and the path means defined in LIBRARY/tools/transported-means.md, the tests were as follows.

- The precision form $25E+\sum_z\|\mu_z\|^2+t$, $|t|\le u/8$, uses $5(u-\sum_z\|\mu_z\|^2)\le192E$ and $E\le16u$. The interval $[1/2,402]$ gives $q\le14/15$. At $D_0=625$, $(14/15)^{125}\le1/5000$, giving total below $10^{-3}$.
- For one prescribed mean constrained to zero per block with averaged squared least singular value at least $1/4$, use $25E+t$, $|t|\le u/128$. The earlier within-block test gives $5u\le3072E$. The interval $[1/32,401]$ gives $q\le57/58$. At $D_0=3125$, $(57/58)^{625}\le1/40000$, giving total below $10^{-5}$.

In both examples require identical tiling, range one for the errors, and sum using successive bound ratio $125 q^{4D_j}<1/2$. Earlier integer receipts are CITED from the library's work/qed3/b00, not rerun.

## Tried on

- **Yang–Mills (2026-12-26), CHECKED for an auxiliary SU(2) background.** With $V=0$ take two based loop shapes of length $4k$ at every site. Let their adjoint holonomies be $W_1(x),W_2(x)$. If $\sum_{a=1}^2\|(I-W_a(x))v\|^2\ge4\|v\|^2$ for every $x,v$, then $A_{2D}\ge1/(8k^2)$. Indeed telescope each displacement on the transported loop and apply Cauchy. On summing over origins, each fixed step traverses every edge of its orientation once, costing at most the full energy. Each shape therefore costs at most $(4k)^2$ times that energy.
- **Explicit sequence.** For integer $k\ge1$ set $D=768k$ and take constant links whose adjoints are rotations about the three coordinate axes through $\pi/k,\pi/(2k),\pi/(2k)$, respectively, with the fourth link identity. Use $k$-by-$k$ squares in planes 12 and 13. Conjugation by the first accumulated half-turn reverses each other accumulated quarter-turn, so the commutators are half-turns about axes two and three. Their squared displacement sum on $(x,y,z)$ is $4(2x^2+y^2+z^2)$. Thus the floor exceeds $(256/D)^2$. [Lean](../work/Gaussian.lean) checks the squared displacement and scale arithmetic. This family has links approaching identity. The adjoint U(1) representation gives identity transports and constant zero modes. One half-turn alone fails along its axis. Two commuting SU(2) holonomies likewise have a common fixed axis.
- **CHECKED extension.** [Nearby plaquette pairs](plaquette-pinning.md) control the auxiliary determinant on average when the Wilson sample on the small torus is repeated. **ARGUED, open for Wilson.** First look for a transport-dominated conditional quadratic factor and a comparison of the two background laws. A reducible flat background already kills a uniform all-background loop floor. A successful comparison must also charge the nonquadratic remainder. The Wilson action integrated over links is not the Gaussian integral above. No proof of a Wilson entrance follows.
- **Low-temperature O(N) expansion (2026-12-26), ARGUED.** Test periodic normalizers first. An unremoved constant mode defeats a strictly positive floor.
