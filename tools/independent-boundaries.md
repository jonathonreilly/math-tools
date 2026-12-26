---
name: Purity from independent boundary slices
does: Control a doubled trace defect by the centered log kernel or a clipped cross ratio on independent slices.
use_when: Coupled boundary samples are intractable but single-slice laws at one or two periods are available.
kind: decay-and-gaps
field: Transfer operators and probability
status: conditional
checked: Reader derived three tests, a converse and sharpness examples. Lean 4.37.1 checked scalar and abstract expectation steps in work/Independent.lean and work/Variance.lean. DirectEnumeration in work/Example.lean checks one nonuniform matrix. Measure and spectral steps are by hand.
source: Local derivation below. Relative change of law inspired by https://arxiv.org/pdf/2612.40129v1 Appendix C.2, pp. 19–21. Uses the swap in LIBRARY pairing-projection.md and diagonal moment in return-direction.md.
found: 2026-12-26
---

## Statement

**CHECKED local synthesis.** The paper proves a bandit lower bound. The trace comparison here is a separate argument. Use counting measure on a finite set, or a full-support finite Borel measure on a compact metric space. Let M be continuous real symmetric, strictly positive pointwise and positive semidefinite as a kernel, with the diagonal trace formula. Normalize \(\operatorname{Tr}M^2=1\). Write
\[
 B=\operatorname{Tr}M^4,\quad m=1-B,\quad L=\operatorname{Tr} M,\quad
 r(x)=\int M(x,y)^2\,dy,\quad s(x)=M(x,x)/L .
\]
Thus r and s are probability densities. For x,y,z,t set
\[
 a=M(x,y)M(z,t),\quad b=M(x,t)M(z,y),\quad
 w=\frac{a^2-b^2}{a^2+b^2},\quad X=w^2 .
\]
Equivalently \(w=\tanh(\log(a/b))\). The cross ratio cancels arbitrary positive factors of the individual rows and columns. Draw the four arguments **independently** and put
\[
 U=E_{r,r,r,r}X,\qquad V=E_{s,s,r,r}X .
\]
The order matters in V. Its first two arguments form an edge in a. Then
\[
 \boxed{\quad U/12\ \le\ m\ \le\
 4\min\{(L^2U)^{1/3},\ L^2 V\}.\quad}
\]
There is also a sharp quadratic bound using only independent half-period draws. Put
\[
 Y(x,y)=\frac{M(x,y)}{\sqrt{M(x,x)M(y,y)}},\quad
 q=E_{s,s}Y^2=1/L^2,\qquad f=\log Y .
\]
Under \(s\otimes s\), subtract the two one-variable means and restore the grand mean, giving \(g=f-E_x f-E_y f+E_{x,y} f\). Write \(J=E_{s,s}g^2\). Then
\[
 \boxed{\qquad q m\le 2J .\qquad}
\]
The constant 2 is optimal even for smooth invariant kernels on SU(2). An unnormalized half kernel suffices to determine s, Y, q and J.

In the first upper bound the exponent 1/3 cannot be increased uniformly even if L≤2. The second version pays linearly for V. No uniform upper bound on a pointwise likelihood ratio is required.

## Why it works

**CHECKED.** Put \(p(x,y)=M(x,y)^2\) pointwise. Its two marginals are r. Under the two possible couplings of four points the densities are \(a^2,b^2\) with affinity \(\int ab=B\) by the four-cycle trace. Write P for the first law and H for the equal mixture. Since X is unchanged when y,t are exchanged,
\[
 m=E_H(1-\sqrt{1-X})\le E_P X=E_H X\le 2m.
\]

**Remove one coupled pair.** Draw an extra row j independently from r. Factor a/b as the product of the rectangle ratios on (x,y,j,t) and (j,y,z,t). If the corresponding signed contrasts are u,v, then \(w(1+uv)=u+v\). Hence \(w^2\le 2(u^2+v^2)\). For uv≥0 just drop the denominator. For uv<0 expand the difference as
\[
 2(u^2+v^2)-w^2=u^2+v^2+2(1-w^2)(-uv)+(wuv)^2.
\]
The two new squared contrasts have equal expectations after simultaneous interchange of both row and column labels. In the first, t has marginal r independent of x,y,j. Thus with Q the fourfold product of r,
\[
 m\le4 A,\qquad A=E_Q[k(x,y)^2 X],\qquad
 k(x,y)=M(x,y)/\sqrt{r(x)r(y)} .
\]
Only one likelihood remains. Applying Hölder before the split would charge both pairs.

**Pay for the remaining pair.** Let \(d(x)=M(x,x)/r(x)\). Positivity gives \(k^2\le d(x)d(y)\), hence \(A\le L^2 V\). Also
\[
 E_Q k^3=E_p k\le E_p[(d(x)+d(y))/2]=L.
\]
Hölder and \(0\le X\le1\) give \(A^3\le (E_Q k^3)^2 E_Q X\). The same-period Lean test uses the pointwise identity
\[
 2k^3+c^3X-3ck^2X=(c-k)^2(c+2k)X+2k^3(1-X)
\]
at \(c=6004L\).

**Converse.** Let \(F=\int M(x,y)\sqrt{r(x)r(y)}\,dx\,dy\). The kernel of the operator square satisfies \(M^2(x,y)\le\sqrt{r(x)r(y)}\), so \(F\ge\operatorname{Tr}M^3\ge B\) by nonnegativity and eigenvalues in [0,1]. The square root h of dP/dQ has mean F² under Q. Now
\[
 U\le 2E_Q[h^2 X]+2E_Q[(1-h)^2]\le 4m+4(1-F^2)\le12m.
\]

**Why the quadratic test costs only 2.** CHECKED. For \(u,v>0\),
\[
 (u^2-v^2)\log(u/v)\ge2(u-v)^2 .
\]
Indeed \(\log t-2(t-1)/(t+1)\) vanishes at 1 and has derivative \((t-1)^2/[t(t+1)^2]\). Apply this with a,b and integrate. Since \(\log(a/b)=g(x,y)+g(z,t)-g(x,t)-g(z,y)\), the two pairings give
\[
 4m=2\int(a-b)^2\le\int(a^2-b^2)\log(a/b)=4C,\qquad
 C=\int (p-r\otimes r)g .
\]
Here p is the joint law from the first paragraph and \(r\otimes r\) the product of its marginals. Relative to \(\mu=s\otimes s\) let their densities be u,v and write \(z=u-v,\ \ell=\log(u/v)\). The Gram bound gives \(qu\le1\). Spectral expansion with eigenvalues in [0,1] gives \(r(x)=(M^2)(x,x)\le M(x,x)\), hence \(qv\le1\). The two laws have identical marginals, and \(\ell-2g\) is a sum of one-variable functions. Thus
\[
 E_\mu[z\ell]=2C,\qquad q z^2\le z\ell
\]
where the inequality follows from the scalar bound and \(q(u+v)\le2\). Complete the square \((qz-2g)^2\ge0\) to obtain \(4qzg\le qz\ell+4g^2\). Integrating leaves \(4qC\le2qC+4J\). This proves the claim.

For comparison the direct estimate costs 8. Write \(D=\log(a/b)\). Symmetry gives \(m=E_P[1-\operatorname{sech}D]\le E_P[D^2]/2\) since the derivative of \(1-\operatorname{sech}t\) is at most t on \(t\ge0\). Squaring the sum of four signed evaluations of g costs a factor four. Each evaluation has law p or \(r\otimes r\), so \(qm\le8J\). Large negative log values may still make this version too expensive when a clipped test works.

For a finite increasing sequence of information sets on a slice, from trivial to full, let \(D_i\) be successive differences of conditional expectations under s. The two independent coordinates give commuting orthogonal projections. Telescoping in both variables gives \(g=\sum_{i,j}D_i^xD_j^y f\) and
\[
 J=\sum_{i,j}\|D_i^x D_j^y f\|_2^2 .
\]
This needs no independence of blocks *within* one slice. If a last reveal is omitted the partial sum is a lower bound only. Any centered unit test c in \(L^2(s)\) gives \(J\ge |E_{s,s}[c(x)c(y) f(x,y)]|^2\) by orthogonality and Cauchy.

## Limits

**CHECKED sharpness.** On indices 0,…,n let \(v=(1,1/n,\ldots,1/n)^t,\ K=vv^t+\delta\,\mathrm{diag}(0,1,\ldots,1),\ Z=\operatorname{Tr}K^2,\ M=K/\sqrt Z\). All entries are strictly positive. The squared-minor expansion gives \(m=2\sum_{i<j,k<l}\det(M_{\{i,j\},\{k,l\}})^2\) by expanding the squares. Just the principal minors containing 0 give \(m\ge 2n\delta^2/Z^2\). The independent contrast vanishes unless one of four edges repeats a nonzero index. Hence \(U\le4n r(1)^2\).

For δ=1/n, put h=1/n. Then \(Z=1+3h+3h^2,\ L=(2+h)/\sqrt Z\le2,\ r(1)=(2h^2+3h^3)/Z\le2h^2\). Thus \(m\ge2h/49,\ U\le16h^3\). With δ=1/√n, \(Z=(1+1/n)^2+2\delta/n+n\delta^2\to2,\ r(1)=O(1/n)\), so U tends to zero while the lower bound on m tends to 1/2. This rules out omitting the shorter trace in a uniform same-period upper estimate.

**CHECKED scope.** [Lean source](../work/2026-12-25/b04/Independent.lean) and output cover the cleared posterior comparison, composition polynomial, split, linear expectation implications with prescribed moments, both numerical budgets, converse inequality, four weights, and parts of the examples. [Additional Lean proof](../work/2026-12-25/b04/Variance.lean) and output cover the quadratic comparison given the scalar log inequality, density bounds and explicit expectation identities, plus the new budget and the arithmetic of the SU(2) example. The trace formula, passage to the indicated product measures, cyclic integration, spectral comparison, Hölder for arbitrary parameters, differentiation of the logarithm, Haar moments, orthogonal decompositions, asymptotics and any Wilson estimates are outside this formalization.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, open. For each axis set \(Z_j=\operatorname{Tr}T^j\) on the current transverse box. Take \(M=T^{D/2}/\sqrt{Z_D}\), with D even and a positive transfer with the stated properties. Then \(B=Z_{2D}/Z_D^2,\ L^2=Z_{D/2}^2/Z_D\) and r,s are the one-slice laws at periods D,D/2. On each of the four successive rectangular doublings it suffices to have either \(6004^3L^2U\le1\) or \(6004 L^2 V\le1\). Each gives \(1500m\le1-m\), so \(-\log B\le m/(1-m)\le1/1500\). The four log costs have weights 8,4,2,1. First test the half-period price and rare repeated edge example above. A weakly coupled abelian comparison can obey all identities. A selective estimate of the independent interaction is missing.
- **SU(2) falsifier (2026-12-26)** — ARGUED, open. A third sufficient test is \(3002 J\le q\) at each shape. Use c equal to the sign of the fundamental trace around one spatial winding loop. For the finite positive periodic Wilson density a center flip of one transverse stack of spatial links at every time preserves Haar measure and the plaquettes, and reverses this trace. A simple loop has zero trace with probability zero by absolute continuity. Thus c has zero mean and unit norm. If \(3002|E[c(x)c(y)f(x,y)]|^2>q\), stop this variance route at that size. A small coefficient cannot certify the variance upper bound. Test center-even fields too.
- **SU(2) class-function example (2026-12-26)** — CHECKED, worked. On Haar SU(2) take \(v(x)=\operatorname{tr}x\) in the fundamental representation, \(K(x,y)=1+\epsilon v(x)v(y)\) with \(0<\epsilon<1/4\). In unit quaternion coordinates v is twice the first coordinate, so its law is \(2\cos\theta\) with density \((2/\pi)\sin^2\theta\,d\theta\) on [0,π] for the angle. Integration gives zero mean, second moment 1 and fourth moment 2. K has two nonzero eigenvalues 1 and ε. Normalize by \(\sqrt{1+\epsilon^2}\). Thus \(m=2\epsilon^2/(1+\epsilon^2)^2,\ q=(1+\epsilon^2)/(1+\epsilon)^2,\ s=(1+\epsilon v^2)/(1+\epsilon)\) and \(d=E_s v^2=(1+2\epsilon)/(1+\epsilon)\). The log diagonal terms vanish in the centering. Projection onto \(v(x)v(y)/d\) and the derivative bound for the log give
  \[
   \epsilon^2 d^2\le J\le \epsilon^2 d^2/(1-4\epsilon)^2 .
  \]
  For the lower bound flip x by the center, replacing the log by \(\operatorname{arctanh}(\epsilon v(x)v(y))\) in this coefficient. Use \(t\operatorname{arctanh}t\ge t^2\). For the upper bound the projection onto the centered subspace contracts the norm. Consequently \(qm/J\to2\). At ε=1/64 we have \(1/4096\le J\le(11/650)^2,\ q=4097/4225\), so \(3002J<q<12008J\). The improved test passes while estimating the four squares separately would miss this case. This is a finite-rank model on the group, with no claim about Wilson dynamics.
- **Unequal marginals (2026-12-26)** — CHECKED, worked. For \(K=\left(\begin{smallmatrix}3&1\\1&2\end{smallmatrix}\right)\), \(M=K/\sqrt{15}\), the first masses of r and s are 2/3 and 3/5. The eigenvalues of K are positive by its positive pivot and determinant 5. Only unequal rows and unequal columns contribute, with \(X=(35/37)^2\) there. Thus \(U=(4/9)^2(35/37)^2,\ V=(7/15)^2(35/37)^2\), while the four-cycle gives \(m=2/9\). [Lean enumeration](../work/2026-12-25/b04/Example.lean) with kernel output sums the sixteen outcomes directly and compares both intermediate laws and the trace.
- **Binary transfer (2026-12-26)** — CHECKED, worked. On uniform signs the kernel \(T(x,y)=1+(1-16/D)xy\) for even D≥32 has half power proportional after normalization to \(1+\epsilon xy\), \(\epsilon=(1-16/D)^{D/2}\le e^{-8}<1/256\). Both marginals are uniform, \(L^2=(1+\epsilon)^2/(1+\epsilon^2)\le2\). Only opposite rows and opposite columns contribute (probability 1/4), with \(|w|=\tanh(4\operatorname{arctanh}\epsilon)\le4\epsilon\). Thus \(V\le4\epsilon^2\) passes the mixed test. Direct diagonalization gives \(m=2\epsilon^2/(1+\epsilon^2)^2\). This tests the price when the correlation length in steps grows with D.
