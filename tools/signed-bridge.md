---
name: Signed correction of a two-copy bridge
does: Upper bound a trace ratio by one corrected conditional second moment and price the lift back to labelled paths.
use_when: An exchange has large local signed fluctuations that can be integrated out before taking a square.
kind: decay-and-gaps
field: Transfer operators and conditional probability
status: conditional
checked: Codex derived the conditional identities and integration by parts by hand. Lean checks scalar algebra and a sign test. Direct enumeration checks the finite example. No Wilson upper bound.
source: https://arxiv.org/pdf/2612.37435v1 §4 Lemma 4.1 and Proposition 4.2, pp. 14–17 and https://arxiv.org/pdf/2612.37460v1 Eqs. (12)–(18), pp. 3–7, inspiration only. See LIBRARY odd-slab, pairing-projection and midpoint-flux
found: 2026-12-29
---

## Statement

CHECKED · Local synthesis. The two source papers suggest subtracting a divergence and tracking discarded information. Neither states this result. Let \(K\) be a real strictly positive continuous symmetric integral kernel on a compact space with probability measure. Write \(z=\operatorname{Tr}K^4,\ w=\operatorname{Tr}K^8\), and \(R=(z^2-w)/(z^2+w)\). For two ordered pairs \(x=(x_1,x_2),s=(s_1,s_2)\) set
\[
 F=K^2(x_1,s_1)K^2(x_2,s_2),\qquad G=K^2(x_1,s_2)K^2(x_2,s_1),
\]
with operator squares. Give the endpoints \(E=(x,s)\) density \(F(F+G)/(z^2+w)\). Draw a sign \(\sigma=\pm1\) conditionally with probabilities \(F/(F+G),G/(F+G)\). Complete the experiment with arbitrary additional random variables. For a record \(\mathcal O\) containing the endpoints write \(a=\mathbb E[\sigma\mid\mathcal O]\), and take a real square-integrable record function \(r\) satisfying \(\mathbb E[r-a\mid E]=0\). Then
\[
 R=\mathbb E r^2-\mathbb E\operatorname{Var}(r\mid E)\le\mathbb E r^2 .
\]
If \(\rho=1-\mathbb E[a^2\mid E]>0\) a.s., the least second moment of a square-integrable real \(b\) subject to
\(\mathbb E[b\mid \mathcal O]=r,\ \mathbb E[b\mid E,\sigma]=\sigma\)
is
\[
 \boxed{\quad \mathbb E r^2+\mathbb E\frac{(1-\mathbb E[ar\mid E])^2}{\rho}.\quad}
\]
An infinite right side means no finite lift. In particular if the record predicts the sign with error \(p\), then \(1\le\|r\|_2+2\sqrt p\,\|b\|_2\), including the case \(\rho=0\).

## Why it works

CHECKED · Integration gives \(\int F^2=z^2,\ \int FG=w\). The endpoint posterior mean is \(m=(F-G)/(F+G)\). Exchange \(s_1,s_2\) in half the integral to obtain
\[
 \mathbb E m^2=\frac{\int(F-G)^2}{2(z^2+w)}=R.
\]
Orthogonal projection gives the variance identity. A lift must satisfy \(\mathbb E[(\sigma-a)(b-r)\mid E]=1-\mathbb E[ar\mid E]\). Conditional Cauchy–Schwarz is sharp at \(b=r+(\sigma-a)(1-\mathbb E[ar\mid E])/\rho\). It has conditional mean \(m\) and conditional product mean \(\mathbb E[\sigma b\mid E]=1\), which determine both required means for the binary label. For a sign decision \(d\), write \(1=\mathbb E[dr]+\mathbb E[(\sigma-d)b]\), and use \(\|\sigma-d\|_2=2\sqrt p\).

**A trial with no unknown conditional mean in the correction.** CHECKED · On ordered pairs write
\[
 f_{xy}=K(x_1,y_1)K(x_2,y_2),\quad g_{xy}=K(x_1,y_2)K(x_2,y_1),\quad
 S=(f+g)/2,\quad A=(f-g)/2 .
\]
Take a hidden midpoint pair \(y\) with its order randomized uniformly. Given \(E,\sigma\), give it density proportional to \(W+\sigma H\), where \(W=S_{xy}S_{ys}, H=A_{xy}A_{ys}\). Integrating these two choices gives \(F,G\), respectively, since the sum and difference project onto the two swap eigenspaces. Thus the record \(E,y\) has conditional density \(W/\int W\,dy\) and \(a=H/W\). Keep the sign of both factors until this averaging.

For smooth \(K\) and smooth probability volume on a closed compact manifold, \(r=a+\operatorname{div}_y J/W\) is admissible for every smooth field \(J(E,y)\), with divergence relative to that volume. Choose finitely many smooth divergence-free \(y\)-fields \(X_i\), \(Lh=\sum_i X_i(WX_i h)/W\). For \(U=\mathbb E a^2,\ V=\mathbb E\sum_i(X_i a)^2,\ B=\mathbb E(La)^2\), integration by parts gives
\[
 R\le\mathbb E(a+tLa)^2=U-2tV+t^2 B,\qquad
 R\le U-V^2/B\quad(B>0).
\]
If \(B=0\), \(V=0\). These expectations can equally be evaluated for these quadratic statistics using four ordered pair vertices with density proportional to \(S_{xy}S_{ys}S_{st}S_{tx}\) when the trial respects endpoint parity. Indeed integrating \(t\) gives \((F+G)/2\) and averaging \(F\) under the endpoint swap gives the same factor. Here parity means \(r\) changes sign under the swap, so its square is unchanged.

CHECKED · The exact slack is a conditional variance. A gauge-orbit derivative annihilates a gauge-invariant \(a\), and swapping \(y_1,y_2\) flips both odd factors together. Neither reduces this slack by itself. Unlike a marginal comparison the residual is on the hidden two-path bridge. The minimum over unrestricted \(r\) just returns \(m\), which requires the longer kernel.

## Limits

CHECKED · Even for nonnegative positive definite \(K\), absolute values can change the decision. In counting measure take the three-state matrix with diagonal 11 and off-diagonal 8. A probability normalization cancels from all ratios. Its eigenvalues are \(27,3,3\), and the matrix of exterior minors has diagonal 57 and upper off-diagonal \(24,-24,24\) in lexicographic order. The even trace is \(729^4+2\cdot81^4+3\cdot9^4\). The odd fourth trace is \(2\cdot81^4+9^4\). Taking absolute values of the entries before multiplication replaces it by \(105^4+2\cdot33^4\). An ordered-pair implementation gives the same absolute trace, as two orderings cancel each factor \(1/2\) along the cycle.

The signed ratio is \(13123/43059846<1/3001\). The absolute majorant \(509969/1162615842>1/2999\) fails the certificate despite a passing true value. [Lean](../work/2026-12-23/b20/Transfer.lean) checks the minors' fourth-trace arithmetic, threshold algebra and a consequence of the lift inequality. [Enumeration](../work/2026-12-23/b20/curl-check.py) sums all ordered cycles directly, with output. No infinite-dimensional or real integration argument is formalized.

ARGUED · The positive four-cycle normalizer still contains the desired traces. No bound on its weighted moments is free. The representation does avoid subtracting two nearly equal extensive free energies. Estimates must cover the whole space, including all omitted modes.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — For each rectangular doubling use \(K=T^{D/4}\) with \(4\mid D\). A corrected moment at most \(1/3001\) would suffice on that shape. A large upper bound rejects only the trial. The [spatial test](spatial-seam-test.md) is a sharper rejection for a class of implementations. Place the sign change on the last step before the second endpoint and return with the direct pairing. Conditional on the sign the two laws are exactly the two periodic systems there. For a record containing that test, even \(\mathbb E r^2\le1/4\) requires \(\mathbb E b^2\ge e^{cV_{\rm sp}}/(16C)\) under its hypotheses. This rejects bounded-cost lifts keeping those rows. The midpoint alone need not retain them.
- ARGUED · Nonabelian trial (2026-12-29) — In one midpoint replica take three edge-disjoint based loops. Use the cross product of the imaginary parts of the first two quaternion holonomies as infinitesimal left multiplication on the outgoing first edge of the third. This is divergence-free by Haar invariance and independence of the generator from that edge. The field transforms by conjugation at the base and vanishes on commuting holonomies. CHECKED · Its derivative of the third real trace normalized by two is minus the scalar triple product, equal to \(-1\) at \(i,j,k\). Test \(V^2\ge B(U-1/3001)\) on the actual law when \(B>0\). Modes invariant under every chosen rotation cannot be reduced by this trial. Outcome open. The algebraic choice of generator alone supplies no cutoff estimate.
