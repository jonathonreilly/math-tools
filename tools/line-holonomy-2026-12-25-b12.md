---
name: Spin decay on a line with a fixed endpoint or an interior test
does: Sum conditional SU(2) line densities and damp an interior observable uniformly over both endpoints.
use_when: A product has independent tilted links, but the trace fixes the endpoint and the observable removes low spins.
kind: decay-and-gaps
field: Harmonic analysis and lattice gauge theory
status: conditional
checked: CHECKED by Codex by hand for the new estimates. Lean 4.33.1 checks the discrete threshold sum, segment exponent, strict binomial comparison, finite integer ratio induction and error arithmetic only.
source: https://arxiv.org/pdf/2612.40907v1 Lemma 16, pp. 24, 59 (diagonal estimate only). Extends the 2026-12-22 library line-holonomy and staple-commutator entries. Earlier product method at https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000201-delsarte-lp-limit/delsarte-lp-limit.pdf §13.1 pp. 30–31. Bessel conventions at https://dlmf.nist.gov/10.32
found: 2026-12-26
---

## Statement

**CHECKED by hand, conditional on the stated link laws.** These are applications, not claims about gauge theory by the needlet authors. Work given arbitrary exterior data. Let $g_i$ be independent SU(2) variables with fixed left and right translates of the central Haar probability tilt proportional to $\exp(\kappa_i\operatorname{Re}g)$, where $\operatorname{Re}g=\operatorname{tr}(g)/2$ and $0\le\kappa_i\le K-4$, $K\ge4$. Put
\[
 B=(3\pi e/4)K^{3/2},\quad p=1-3/(2K),\quad r=1-1/(75K^2),
 \quad d_n={1+p^n\over(1-p^n)^3}-1 .
\]
Use $\delta_n=d_n$ for $n<4$ and $\delta_n=\min(d_n,B^2p^{n-4})$ for $n\ge4$.

1. The Haar density $f_n$ of $g_1\cdots g_n$, $n\ge1$, satisfies $\|f_n-1\|_\infty\le\delta_n$. In particular at $n$ proportional to $K$ the new bound is independent of $K$ for fixed positive proportionality.
2. **Interior insertion.** Put $P_i v(x)=E v(xg_i)$ on Haar $L^2$. Let $\psi$ be bounded and orthogonal to all matrix coefficients of twice-spin $0,\ldots,h-1$, $h\ge1$. Write $M_\psi v=\psi v$. For two consecutive segments of lengths $a,b\ge1$ set $T=P_1\cdots P_a M_\psi P_{a+1}\cdots P_{a+b}$. Then
\[
 \|T\|_{\rm op}\le p^{h\min(a,b)}\|\psi\|_\infty.
\]
For $1\le c\le a,1\le e\le b$ its continuous kernel satisfies
\[
 \sup_{x,y}|T(x,y)|\le
 \sqrt{(1+\delta_c)(1+\delta_e)}\, p^{h\min(a-c,b-e)}\|\psi\|_\infty .
\]
If $\delta_{a+b}<1$, dividing the last bound by $1-\delta_{a+b}$ bounds the conditional mean of $\psi$ at step $a$ given the start and end. The bound means absolute value of the mean, not mean absolute value.
3. **Alternating tests retained from the earlier entry.** With $n=2m$, $m\ge4$, weight the product law by arbitrary scalar square-integrable factors $A(g_2,g_4,\ldots)C(g_1,g_3,\ldots)$. Its complex Haar density satisfies
\[
 \|F-EA\,EC\|_\infty\le B^4 r^{m-4}\|A\|_2\|C\|_2 .
\]
4. **Gauge projection.** In a periodic four-dimensional SU(2) Wilson box with all periods at least three, Haar link probability and plaquette factor $\exp(\beta\operatorname{Re}U_p)$, $\beta\ge0$, use $K=4+6\beta$. Let $M$ be the number of spatial sites for a time period $n$. Fixing all temporal links to identity defines $Z_n^0$. For the full periodic integral $Z_n$,
\[
 0\le \log Z_n^0-\log Z_n\le M\log(1+\delta_n)\le M\delta_n .
\]

## Why it works

**CHECKED.** Label the irreducibles by twice-spin $j$ of dimension $j+1$. CITED Schur orthogonality, Peter–Weyl and the SU(2) character formula $\chi_j(\theta)=\sin((j+1)\theta)/\sin\theta$. The central multiplier is
\[
 \lambda_j=I_{j+1}(\kappa)/I_1(\kappa),\qquad
 I_l(\kappa)=\sum_{s\ge0}{(\kappa/2)^{2s+l}\over s!(s+l)!}.
\]
Indeed expanding the two exponentials in $e^{\kappa\cos\theta}$ gives Fourier coefficients $I_l$. Integrate $\sin((j+1)\theta)\sin\theta$ against the tilt, using $I_j-I_{j+2}=2(j+1)I_{j+1}/\kappa$ by the series. At zero the nonconstant multipliers vanish.

**Spin dependence.** For $l\ge1$, multiply the coefficient of $(\kappa/2)^{2s+2l}$ in $I_l^2-I_{l-1}I_{l+1}$ by $s!(s+2l)!$. The two normalized coefficients are $\sum_{i=0}^s {s\choose i}{s+2l\choose i+b}$ with $b=l$ and $b=l-1$, respectively. The finite identity and strict comparison are checked in `SpinCoefficients.turan`. Binomial convolution gives
\[
 {2s+2l\choose s+l}-{2s+2l\choose s+l-1}>0.
\]
All coefficients in this difference are positive, so successive positive ratios decrease for $\kappa>0$. For $x=\operatorname{Re}g$, integrate the derivative of $x(1-x^2)^{3/2}e^{\kappa x}$ on $[-1,1]$. With $s_0=E(1-x^2)$ under the tilt this gives $3=4s_0+\kappa E[x(1-x^2)]\le K s_0$. Therefore $\lambda_1=E x\le1-s_0/2\le p$, and $\lambda_j\le p^j$. Translations give unitary factors in each block. The absolute Fourier cost with all multiplicities is $\sum_{j\ge1}(j+1)^2p^{jn}=d_n$. For the older bound use $t=1-x$ and integrate on $[0,(1+\kappa)^{-1}]$ against $(2/\pi)\sqrt{t(2-t)}\,dt$ after removing $e^\kappa$. Each density is at most $B$. Cauchy–Schwarz with $\chi_j$ gives $\lambda_j\le\sqrt B/(j+1)$. Spend four links on this estimate and sum $\sum_{d\ge2}d^{-2}\le1$.

**Support step from [support-weights](support-weights.md).** By the SU(2) tensor product rule, the $(j,k)$ block of $M_\psi$ vanishes when $j+k<h$. Indeed a product of two matrix coefficients of these types involves only spins through $j+k$ in this indexing. Factor each segment into a block contraction and the diagonal weights $p^{aj},p^{bk}$. Their product on the support is at most $p^{h\min(a,b)}$. Apply the support estimate on finite truncations and take strong limits. For the kernel spend the outermost $c,e$ steps on smoothing. Each endpoint density has mass one and squared $L^2$ norm at most its supremum. Pair these row and column functions across the remaining operator. Translation continuity in $L^2$ gives continuity of the kernel. Without insertion the endpoint density is at least $1-\delta_{a+b}$.

**Alternating tests.** CITED the library's staple-commutator estimate for the crossed kernel $(u,v)\mapsto\rho_j(vu)$ on one pair of tilted laws. Its norm is at most $r$ on vector-valued $L^2$ for $j\ge1$. At Haar the norm is $1/(j+1)$ since the kernel of the operator times its adjoint is $\chi_j(uu'^{-1})I/(j+1)$, a projection divided by $(j+1)^2$. Changing the two densities costs at most $B$ by the square-root identification. Exterior translations can be moved past the next variable by conjugation. Apply the pair bounds from the right with unused variables as spectators, spending four pairs on $B/(j+1)$ and the rest on $r$. Test against unit vectors times $A,C$ to control the Fourier operator norm. Summation with multiplicity $(j+1)^2$ yields part 3. The constant coefficient factors by independence.

**CHECKED detail of the crossed estimate.** For completeness, remove fixed translations and denote the pair operator by $S$. Its product $SS^*$ has kernel $X(uu'^{-1})$ with $X(h)=E_v\rho_j(vhv^{-1})$. Cauchy–Schwarz in the integral over $u'$ gives $\|S\|^4\le E_{u'}\|E_u X^*X\|$, where the inner operator is at $h=uu'^{-1}$. If $u$ has parameter $\kappa$, this conditional law of $h$ dominates the tilt at $2\kappa$ times $b(u')=(Z_{2\kappa}/Z_\kappa)e^{-2\kappa(1-\operatorname{Re}u')}$, using partition functions for $e^{-\kappa(1-\operatorname{Re}u)}$ here. Indeed $|1-hu'|^2\le2|1-h|^2+2|1-u'|^2$. Substituting $t/c$ for $t=1-x$ in the radial integral gives $Z_{c\kappa}/Z_\kappa\ge c^{-3/2}$ for $c\ge1$, hence $E b\ge6^{-3/2}\ge1/15$.

On this common part expand $X^*X$ with independent $v,w$ of the same law. The average is central and its trace is the mean character of the commutator of $h^{-1}$ and $v^{-1}w$. For independent central variables with radial second moments $s_1,s_2$ of $1-x^2$, the expected squared sine of the commutator angle is at least $8s_1s_2/15$. Indeed its cosine is $1-2A(1-z^2)$ with $A$ the product of the two squared sines and $z$ the dot product of the axes, uniform on $[-1,1]$. The squared sine averages to $4(10A-8A^2)/15$. Grouping consecutive character phases into pairs and possibly one triple bounds the normalized modulus by $1-\sin^2(\theta)/2$ at angle $\theta$. Here $s_1\ge3/(2K)$ and $s_2=2s_v-4s_v^2/3\ge2/K$ by the same axis average. Thus the common part costs at most $1-4/(5K^2)$ in operator norm, the remainder at most one. Averaging gives $\|S\|^4\le1-4/(75K^2)$ and hence the stated $r$.

**Wilson realization.** No plaquette contains two links on the same straight temporal line. Conditional on all others, the six staples give a linear quaternionic tilt of magnitude at most $6\beta$ at each link. Bound each line's holonomy density by $1+\delta_n$ successively against nonnegative tests, obtaining joint density at most $(1+\delta_n)^M$ even without independence between lines. Continuity follows by changing the last link on each line to its product. A spatial gauge change using the partial products sets the first $n-1$ time links to identity, leaving the products on the seam. The joint density at identity is $Z_n^0/Z_n$.

For the reverse inequality write the unprojected transfer kernel as $\sqrt{w(X)w(Y)}\prod_l e^{\beta\operatorname{Re}(X_lY_l^{-1})}$ with spatial plaquette weight $w$. It is positive by the tensor-power series for the exponential of a dot product, Hilbert–Schmidt by compactness, and commutes with the spatial gauge projection $P$. Integrating the seam gives $\operatorname{Tr}(PT_0^n)$ versus $\operatorname{Tr}(T_0^n)$ for unprojected transfer $T_0$. This proves the sign.

## Limits

**CHECKED.** Interior damping also works for circle Fourier shifts. The alternating estimate uses noncommutativity. For U(1) separate odd and even conjugate characters can cancel the entire product. Neither bound allows both endpoint tests to depend jointly on the entire line.

The earlier obstruction persists. For $d=j+1\ge2$, the kernel $\chi_j(g_1\cdots g_{2m})$ across the alternating lists has squared Hilbert–Schmidt norm at least $1-\delta_{2m}$ and operator norm at most $d r^m$ by the crossed estimate. Its nuclear norm is at least $(1-\delta_{2m})/(d r^m)$ by summing squared singular values. At Haar the $d^{2m}$ cyclic index strings give orthogonal products on each side by matrix coefficient orthogonality, with singular values $d^{-m}$, so the nuclear norm is exactly $d^m$.

Gauge-neutral excitations survive the projection comparison. Tensoring by an independent gauge-trivial factor of eigenvalues $1,s$, $0<s<1$, leaves the projection ratio unchanged but adds $\log((1+s^n)^2/(1+s^{2n}))$ to the rectangular doubling defect. It approaches $\log 2$ if $n(1-s)\to0$. This is an obstruction to the inference, not a modified Wilson model proposed for the gap.

## Tried on

- Yang–Mills (2026-12-26). CHECKED for straight lines and fixed-endpoint tests. In the four successive rectangular doublings use the direction being doubled as time. At fixed spatial volume the correction $2e_D-e_{2D}$ with $e_n=\log Z_n^0-\log Z_n$ has absolute value at most $2M\delta_D$. More precisely let $\Phi^0$ be the sum of the four separately unprojected rectangular defects with weights $8,4,2,1$, and $\Phi=16\log Z(D)-\log Z(2D)$. At step $i=0,1,2,3$ the spatial site count $M_i=2^i D^3$ exactly cancels the variation of its coefficient $2^{3-i}$. Hence
\[
 -32D^3\delta_{2D}\le\Phi^0-\Phi\le64D^3\delta_D .
\]
The lower side is the one needed to upper-bound $\Phi$. Both errors vanish for $\beta=O(\log D)$. The projection changes with the direction at each step. This concerns the gauge-dependent part only.

- Yang–Mills (2026-12-26). ARGUED, test a boundary term with a genuine interior high-spin insertion after conditioning. Put $a,b$ proportional to $D$ and spend a quarter of each segment on smoothing. Check first whether contraction at the internal vertex restores the constant representation. If so $h=0$ and this argument loses its gain. No uniform bound on the invariant remainder is established.
