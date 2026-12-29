---
name: Joint mixing of an SU(2) product and its two interleaved subproducts
does: Bound a three-variable density uniformly after a number of pairs linear in the maximum tilt and condition on both subproducts even at rare values.
use_when: Use when Wilson links are conditionally independent and an endpoint records the two ordered subproducts.
kind: decay-and-gaps
field: Compact group analysis and lattice gauge theory
status: conditional
checked: CHECKED by Codex by hand, with the overlap and selected arithmetic in Lean. The source proves a tensor contraction, not this application.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Cyclic-Polytabloid-Proof-of-Saxls-Conjecture-September-24-2026/paper.pdf §5 path contraction (pairing idea only). Separate application here using the library line-holonomy, line-holonomy-2026-12-26-b10 and singlet-products
found: 2026-12-28
---

## Statement

**CHECKED — separate derivation.** Given any exterior, let \(x_i,y_i,\ 1\le i\le m\), be mutually independent SU(2) variables. Each is a left and right translate of Haar probability tilted by \(\exp(\kappa\operatorname{tr}(g)/2)\), with arbitrary fixed translates and \(0\le\kappa\le K-4,\ K\ge4\), all possibly different except the common bound. Inversions are allowed. Put
\[
 W=x_1y_1\cdots x_my_m,\qquad X=x_1\cdots x_m,\qquad Y=y_1\cdots y_m .
\]
For \(m\ge4\), \((W,X,Y)\) has a continuous conditional density \(f\) on three copies of the group with respect to product Haar probability. Set \(B=7K^{3/2},\ t=m/(34K)\). For \(t\ge40\),
\[
 \|f-1\|_\infty\le\Delta=2^{21}e^{-t}+2B^8 e^{-(m-4)/34}<2^{-18}.
\]
For **every** value of \((X,Y)\), the continuous version of the conditional density of \(W\) differs from one by at most \(2\Delta/(1-\Delta)\), by dividing by the marginal density. Any further averaging or nonnegative integrable tilt of the record with positive mean preserves this last bound.

**PROVED** in the Saxl paper is an alternating tensor contraction. [Adjugate paths](adjugate-path.md) suggested comparing pairings. The calculation below extends the library's one-line and four-singlet calculations to three group coordinates jointly. It needs no hypotheses about a transfer spectrum.

## Why it works

**CITED** Schur orthogonality, Peter–Weyl, and SU(2) tensor rules. Label irreducibles by dimension. Dimensions in \(V_d\otimes V_e\) run once from \(|d-e|+1\) to \(d+e-1\) in steps of two. The following steps refer throughout to a fixed exterior.

**1. CHECKED — a tilted link.** The library's line-holonomy-2026-12-26-b10 gives the adjacent ratio used here. For clarity let \(I_j=\pi^{-1}\int_0^\pi e^{\kappa\cos\theta}\cos(j\theta)\,d\theta\). For \(\kappa>0\) the scalar on dimension \(n\) is \(I_n/I_1\) by the character formula and \(I_{j-1}-I_{j+1}=2j I_j/\kappa\). Substitution and integration by parts give
\[
 I_j=\frac{\kappa^j}{\pi(2j-1)!!}\int_{-1}^1 e^{\kappa u}(1-u^2)^{j-1/2}\,du .
\]
Indeed the right side agrees at \(j=0,1\) with \((-1)!!=1\) and satisfies the same recurrence by integrating the derivative of \(u(1-u^2)^{j-1/2} e^{\kappa u}\). Under the normalized integral, \(r_j=I_{j+1}/I_j=\mathbb Eu\) and \((2j+1)r_j=\kappa\mathbb E(1-u^2)\le2\kappa(1-r_j)\). Multiply the bounds on \(r_1,\ldots,r_{n-1}\) and retain the linear terms in the denominator to get
\[
 0\le I_n/I_1\le \big(1+(n^2-1)/(2K)\big)^{-1}.
\]
Zero tilt is Haar. Translates insert unitaries preserving each total-spin subspace. Also each density is bounded by \(B\). In the Haar radial integral for \(s=1-u\), restrict \(2\sqrt{s(2-s)}e^{-\kappa s}/\pi\) to \(0\le s\le(1+\kappa)^{-1}\) to lower-bound its integral by \(4(1+\kappa)^{-3/2}/(3\pi e)\).

**2. CHECKED — two low-spin projections.** A Fourier block of one triple \((xy,x,y)\) on \(V_d\otimes V_e\otimes V_f\) is the product of the averages acting on legs 12 and 13. Write \(D=\max(d,e,f)\ge2\) and
\[
 L=\max(1,\lfloor D^{1/4}/2\rfloor).
\]
Project by \(P,Q\) onto dimensions at most \(L\) in pairs 12 and 13 respectively, leaving the third leg alone. Then \(\|PQ\|\le1/2\).

For \(L=1\), either one projection is zero or \(d=e=f\ge2\). In dual bases the normalized singlet has coefficients \(\delta_{ij}/\sqrt d\). Contracting through the common first leg gives \(PQP=P/d^2\) and \(QPQ=Q/d^2\). For \(L\ge2\), each pair projection has rank at most \(L^2\) before adding its spectator. Its partial trace onto the shared leg is scalar by equivariance. Thus
\[
 \|PQ\|^2\le\operatorname{Tr}(PQ)
 =\frac{\operatorname{rank}(P_{12})\operatorname{rank}(Q_{13})}{d}
 \le L^4/d .
\]
When both ranks are positive, \(D\le d+L\) by the tensor rule. Since \(16L^4\le D\), this gives the claim.

**3. CHECKED — loss depending on the largest dimension.** On either high complement the link bound is at most \(p=(1+\sqrt D/(16K))^{-1}\) since \((L+1)^2-1\ge \sqrt D/8\). Factor the first average as a contraction times \(P+p(I-P)\), the second as \(Q+p(I-Q)\) times a contraction. Each average preserves its own splitting. Now \(\|P+Q\|\le1+\|PQ\|\), by the block Gram matrix of the two inclusions. Expanding the middle product gives
\[
 p^2+\tfrac32p(1-p)+\tfrac12(1-p)^2=(1+p)/2
 \le \exp[-\min(\sqrt D/K,1)/34].
\]
This is per pair, including triples with trivial legs except \((1,1,1)\). Independence gives ordered multiplication of the Fourier blocks.

**4. CHECKED — summing every spin.** For \(2\le D\le K^2\) there are at most \(3D^2\) triples at level \(D\). Uniform inversion costs at most \((def)^2\le D^6\) times the operator norm, where \(def\) denotes the product of the three dimensions. Group by \(j\le\sqrt D<j+1\). The total cost is at most
\[
 3\sum_{D\ge2}D^8e^{-t\sqrt D}
 \le9\cdot2^{16}\sum_{j\ge1}j^{17}e^{-tj}
 \le2^{21}e^{-t}.
\]
Use \(j\le2^{j-1}\).

For the infinite tail reserve two pairs at each end. With four independent Haar links the two-pair transform vanishes unless \(d=e=f\), when it is \((PQ)^2\) of rank \(d\) and nonzero singular values \(d^{-3}\). The squared density norm by Plancherel is \(\sum_{d\ge1}d^3 d\,d^{-6}\le2\). For arbitrary tilts domination of the four-link law by \(B^4\) times product Haar gives squared norm at most \(2B^8\) after pushforward. Thus the two end densities are in \(L^2\), giving continuity for \(m\ge4\). For \(D>K^2\) use the middle operator norm bound \(e^{-(m-4)/34}\). Cauchy–Schwarz in the two end Hilbert–Schmidt norms, with Plancherel weights \(def\), bounds the uniform tail by \(2B^8 e^{-(m-4)/34}\). At \(t\ge40\) the low part is below \(2^{-19}\) and the tail below \(2^{26-28K}\), using \(K\le 2^K\).

**CHECKED by a second route.** At two Haar pairs, condition on \(X=a,Y=b\). The independent first entries \(u,v\) are still Haar, and \(W=u v u^{-1}a v^{-1} b=a[a^{-1}u,v]b\). The Haar commutator multiplier in dimension \(d\) is \(1/d^2\), by first integrating conjugation and then using character orthogonality. Conditional Plancherel on one group gives \(\sum_d d^2/d^4\) for the squared norm. This independently recovers the two-pair cost without the three-leg decomposition.

[Triple.lean](../work/Triple.lean) and its [kernel log](../work/triple01.log) check the unnormalized overlap for all dimensions on integer arrays, rank and cutoff arithmetic, the scalar norm expansion and budget constants. The finite linear identity extends by basis testing. Integration, representation theory, spectral estimates and the infinite sum were checked by hand.

## Limits

For U(1), \(W=XY\) identically. Even for SU(2), exposing all consecutive products \(x_i y_i\) fixes \(W\). Arbitrary weights depending jointly on the full link lists lie outside the theorem. There is a scale obstruction even without records. With all central tilts equal to \(\kappa\to\infty\), the fundamental multiplier is \(\mathbb E u\) and \(1-\mathbb E u\le3/(2\kappa)\) by integrating the derivative of \((1-u)\sqrt{1-u^2}e^{\kappa u}\) and using \(u/(1+u)\le1/2\). Thus \(m=o(\kappa)\) cannot work uniformly. The constants above are sufficient only.

## Tried on

- **Yang–Mills (2026-12-28), worked on conditional straight lines.** Take a periodic four-dimensional Wilson lattice with sides at least three, \(\beta\ge0\), and weight \(\exp(\beta\operatorname{tr}(U_p)/2)\) per plaquette. Freeze all links outside one straight line of \(2m\) consecutive distinct links. Each plaquette meets it at most once and the sum of six unit staples gives a linear tilt of length at most \(6\beta\). Take \(K=4+6\beta\). Record the two alternating subproducts. To make them covariant, insert exterior paths across missing links. Equivalently transport each link to a common base using a fixed exterior path for each vertex. Adjacent connectors cancel in \(W\) and the changes in \(X,Y\) are prescribed translations of individual factors. This works when those paths are available, for example around a time circle using one other line.
- **Yang–Mills (2026-12-28), CHECKED for many lines.** Fix the exterior of \(M\) straight parallel time circles of length \(2m\). Choose connectors using only this exterior. Given all other lines, the one-line estimate is uniform. For a nonnegative function of all triples replace one triple at a time by a Haar integral at cost between \(1-\Delta\) and \(1+\Delta\). The resulting function ignores that line, so one may condition anew under the original law. This bounds the joint triple density between \((1-\Delta)^M\) and \((1+\Delta)^M\) almost everywhere even for neighboring lines. After revealing all \(X,Y\), the joint \(W\)-density lies between \(((1-\Delta)/(1+\Delta))^M\) and its reciprocal for almost every record. For \(M=O(m^3)\) and \(\beta=O(\log m)\) both bounds tend to one.
- **Yang–Mills pressure (2026-12-28), open.** Test whether a normalized invariant boundary observable can be recovered from the exterior and these two records with small error. A matching character of \(W\) cannot. Its conditional second moment in absolute value is at least \(1-\epsilon\) and its mean has modulus at most \(\epsilon\) for a nontrivial irreducible, where \(\epsilon=2\Delta/(1-\Delta)\), by orthogonality. The mean-square residual is at least \(1-\epsilon-\epsilon^2\). A sector untouched by these products can carry an arbitrary slow mode. No bound on the full torus trace follows.
