---
name: Summable spin bounds for products of tilted SU(2) commutators
does: Control the full squared Haar density of a commutator product with a number of independent residuals linear in the tilt if regrouping is permitted.
use_when: A transfer estimate needs a sum over all spins and a separate operator norm bound per spin would diverge.
kind: decay-and-gaps
field: Compact groups and lattice gauge theory
status: conditional
checked: Codex derived the spin envelope, tail and obstruction by hand. Lean checked finite sublemmas and constants only. Wilson factorization remains open.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-four-dimensional-Kakeya-set-has-full-Hausdorff-dimension-September-24-2026/paper.pdf) §9, three horizontal traversals, inspiration only. This is a separate derivation extending LIBRARY/tools/staple-commutator.md, Statement and Limits [TeX lines 178–330](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-four-dimensional-Kakeya-set-has-full-Hausdorff-dimension-September-24-2026/build/sections/08-critical-rates.tex#L178-L330)
found: 2026-12-22
---

## Statement

CHECKED by hand. Conditional on an exterior, let $2m$ independent unit quaternions $U_j$ have densities proportional to $\exp(\kappa_j\operatorname{Re}U_j)$ against Haar probability, with $0\le\kappa_j\le K-4,\ K\ge4$. Fixed individual conjugations are allowed. Form $W=\prod_{j=1}^m[U_{2j-1},U_{2j}]$, with $[U,V]=UVU^{-1}V^{-1}$. For every irreducible representation of dimension $d\ge2$ the conditional expectation is scalar, of modulus at most
$$
 \left[\min\left\{1-\frac{12}{5K^2},\
 1-\frac1{220}\min(1,d^2/K^2),\ 4\sqrt{K/d}\right\}\right]^m .
$$
The first term is the earlier library bound and gives the same norm bound on any sum of nontrivial spins. The last two control the **sum** over spins.

For $m\ge110K^2$, the conditional law has a Haar density $f$ satisfying
$$
 \int(f-1)^2 \le S(m,K):=8e^{-4m/(110K^2)}
       +2^{17}K^3e^{-(m-4)/110}.
$$
In particular $m\ge4+440K^2$ gives $S<1/8000$.

**CHECKED, if the word can be chosen.** Put $L=2+\lceil165K\rceil$. Use $4Lm$ independent residuals as above. Form $2m$ disjoint ordered products $V_j$ of length $2L$ each and take
$$
 W_*=\prod_{j=1}^m[V_{2j-1},V_{2j}],\qquad
 \|f_*-1\|_2^2\le 2(7/25)^{2(m-1)}\quad(m\ge1).
$$
Here $f_*$ is its conditional Haar density. Five commutators, using $20L$ links in total, suffice for $1/8000$. This changes the word. The linear order in the tilt is necessary in the worst case for disjoint products of this type. Both results are separate derivations. The paper's endpoint argument prompted the question of how to pay for nearly singular angles.

## Why it works

CHECKED. Write $U=x+\sqrt{1-x^2}\,n$, with $n$ uniform on the two-sphere. The density of $x$ is proportional to $\sqrt{1-x^2}e^{\kappa x}$, by spherical coordinates. Put $r=1-x^2$. Integrating derivatives of $x r^{3/2}e^{\kappa x}$ and $x\sqrt r e^{\kappa x}$ gives, respectively,
$$
 3=4E r+\kappa E[xr],\qquad E[1/r]=2+\kappa E x\le K .
$$
The first yields $E r\ge3/K$. The inverse moment is the extra input for large spin.

For a pair put $a=r_1r_2$ and let $z$ be the dot product of its axes, uniform on $[-1,1]$ independently of the radii. Conjugation rotates one axis by twice the angle of the other quaternion. The commutator angle $\phi$ thus has $\cos\phi=1-2a(1-z^2)$. For $v=\sin^2\phi$,
$$
 4az^2(1-z^2)\le v\le4a,\qquad E_z v=4(10a-8a^2)/15\ge8a/15.
$$
CITED standard SU(2) character formula and Schur's lemma. Centrality makes the multiplier $E F_d$, where $F_d=\sin(d\phi)/(d\sin\phi)$ is the mean of $d$ phases with spacing $2\phi$. Pair consecutive phases, leaving a triple for odd $d$. The pair and triple means have magnitudes $\sqrt{1-v}$ and $|1-4v/3|$, both at most $1-v/2$. This recovers the first term.

CHECKED. Put $u=d^2v$. For $u\le4$, let $\alpha=\min(\phi,\pi-\phi)\le\pi/d$ by the sine chord bound. For $h\le d/2$, $|\sin(h\phi)|\ge h\sqrt v/2$. Hence
$$
 1-|F_d|^2=\frac4{d^2}\sum_{h=1}^{d-1}(d-h)\sin^2(h\phi)
 \ge \frac{v}{2d}\sum_{1\le h\le d/2}h^2\ge u/54.
$$
For $u>4$, $|F_d|\le u^{-1/2}<1/2$. Together $1-|F_d|\ge u/(108+2u)$. Average first in $z$ using the upper bound on the denominator, then in $a$ by convexity of the reciprocal and $E[1/a]\le K^2$. This gives
$$
 1-|E F_d|\ge\frac{8d^2}{15(108K^2+8d^2)}
 \ge \frac1{220}\min(1,d^2/K^2).
$$
For the last term interpolate the trivial and sine bounds to get $|F_d|\le d^{-1/2}v^{-1/4}$. Now $E a^{-1/4}\le\sqrt K$ and
$\int_0^1 z^{-1/2}(1-z^2)^{-1/4} dz\le\int_0^1 [z(1-z)]^{-1/2}dz=\pi$.

Multiply the pair multipliers. For a central law with scalar multipliers $\lambda_d$ the squared excess is $\sum_{d\ge2}d^2|\lambda_d|^2$ when finite. Indeed the characters $dF_d$ are orthonormal for the class measure $(2/\pi)\sin^2\phi\,d\phi$ by sine orthogonality and span the polynomials in $\cos\phi$. The resulting square-integrable series and the given law agree on those polynomials and thus on continuous class functions. Centrality then identifies the law.

For $2\le d\le K$ sum $d^2 e^{-t d^2}$ with $t=m/(110K^2)\ge1$. Successive ratios are below $1/2$, giving $8e^{-4t}$. Above $K$ use the last bound on eight of the $2m$ factors and the middle bound on the rest. Use $\sum_{d>K}d^{-2}\le2/K$. At the stated threshold the two costs are bounded by $8/2^{16}$ and $2^{-31}$, since $K^3\le e^{K^2}$. [Lean](../work/Spin.lean) checks the half-sum, angular polynomial, denominator comparison and final rational budget. Integration, trigonometry and the series argument are hand checks.

**CHECKED, grouping first.** For one residual take $v=1-x^2$ in the same character inequality. Jensen and the inverse moment give
$$
  1-|E F_d|\ge d^2/(108K+2d^2)\ge \min(1,d^2/K)/110,\qquad
  |E F_d|\le\sqrt K/d .
$$
The last inequality follows by Cauchy–Schwarz. For a length-$L$ product split at $d=\sqrt K$. Below the split take $t=L/(55K)\ge3$ in the preceding sum. Above it use four factors of the last bound and $2L-4$ factors of the first. The squared excess is at most
$$
 8e^{-4t}+2K^{3/2}e^{-(L-2)/55}
 \le 8e^{-12}+16e^{-12}<1/100,
$$
since $K^{3/2}e^{-3K}$ decreases for $K\ge4$. Convolving two half densities $1+g,1+h$ gives $1+g*h$ with supremum deviation at most $\|g\|_2\|h\|_2<1/100$.

For two independent Haar inputs the commutator law has multiplier $1/d^2$. Indeed, averaging conjugation first replaces the conjugated matrix by its trace times $I/d$. Taking normalized trace and integrating the other input uses character orthogonality. Thus the Haar commutator density has squared norm $\sum_{d\ge1}d^{-2}\le2$. The actual pair density relative to independent Haar lies in $[0.99^2,1.01^2]$. After pushing forward by the commutator, its density relative to the Haar commutator law stays between those constants. The first commutator has squared excess at most $2(1.01)^4-1<2$. Every subsequent nonconstant multiplier is bounded by $1/4+0.0201<7/25$, since normalized characters have absolute value at most one. Sum the squared coefficients after multiplication. [Lean](../work/Blocks.lean) checks the rational margins and the length inequality below.

## Limits

CHECKED necessity of the scale for this word. With all tilts $\kappa>0$ equal, integrating the derivative of $r^{3/2}e^{\kappa x}$ gives $E r=3E x/\kappa\le3/\kappa$. The dimension-two multiplier per pair is $1-(4/3)(E r)^2\ge1-12/\kappa^2$. When $m=o(\kappa^2)$ it approaches one even after multiplication. In U(1) the word is identically the identity.

CHECKED necessity after regrouping. Give all residuals the same large tilt $\kappa$. Integrating the derivative of $(1-x)\sqrt{1-x^2}e^{\kappa x}$ gives $\kappa E(1-x)=1+E[x/(1+x)]\le3/2$. For the real part $X$ of a length-$l$ product, $E X=(E x)^l$ by centrality and independence. Thus $E(1-X^2)\le3l/\kappa$. For disjoint pairs of lengths $l_i,l_i'$ totaling $n=o(\kappa)$, all fundamental multipliers are eventually nonnegative. Their product is at least
$$
 1-12\sum_i l_i l_i'/\kappa^2\ge 1-3n^2/\kappa^2 .
$$
This tends to one, whereas the Haar multiplier is zero. This obstruction concerns independent central residuals with fixed disjoint groupings.

CHECKED earlier obstruction. Put $q=1-12/(5K^2)$. Let $\mathcal D$ be generated by the exterior and the scalar parts of the individual residuals. For a square-integrable $\mathcal D$-measurable vector $G$ and unitary representation $\rho$ with no invariant vectors, the least squared error of $\rho(W)b$ with exterior-measurable $b$ is at least $(1-q^m)E\|G\|^2$. The optimum is $E[\rho(W)^*G\mid\text{exterior}]$. Conditional on the radii the norm of the mean matrix is at most $\prod_j(1-4a_j/15)$, for the pair products $a_j$. Its squared bound has expectation at most $q^m$. Apply conditional Cauchy–Schwarz and subtract the squared norm of the optimum. For arbitrary $G$, project it onto $\mathcal D$ first and subtract the norm of the projection error from the resulting distance lower bound.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED finite Wilson realization. At periods at least three and $\beta\ge0$, condition on all but $2m$ links with no plaquette containing two chosen links. Orient the six plaquettes at each link $g$ so its exponent is $\beta\operatorname{Re}(gS)$, with $S$ their sum of three-link products. Taking $U=gS/|S|$ (or $g$ if $S=0$) gives the hypotheses with $K=4+6\beta$. ARGUED, open for a physical return. Test whether the actual conditional output can be recovered from this word by a channel carrying Haar to one common reference. A radial spectator surviving the word, or a return conditional that fixes some of the selected links, can kill that route. See [the slice test](../coverage.md#an-su2-test).
- Random walks on compact simple groups — ARGUED, untested in higher rank. Test whether inverse moments of the Weyl denominator survive the commutator map strongly enough to sum the representation dimensions.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Calculated a Haar component of a four-packet product after retaining the action and both interleaved products. Outcome: PROVED (226)–(232). Even under the squared response the mean error is exponentially small in length divided by beta. A commutator is identically one in light. Uniformity at a prescribed rare record does not follow. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
