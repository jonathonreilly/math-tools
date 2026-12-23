---
name: Conditional contraction of products of SU(2) commutators
does: Bound every nontrivial spin component of a product built from pairs of independent, tilted unit quaternions.
use_when: A Wilson observable contains a word of disjoint link fluctuations and the exterior may be arbitrary.
kind: decay-and-gaps
field: Lattice gauge theory and harmonic analysis
status: conditional
checked: Codex derived the conditional estimate. Lean checked the scalar inequalities after radial integration and angular averaging
source: https://hexagonmath.org/2612.05871v1 §4.1 for the idea of exchanging two increments only. The SU(2) estimate below is a separate derivation, see work/Checks.lean
found: 2026-12-22
---

## Statement

CHECKED by hand. Let $2m$ independent unit quaternions have laws proportional to $\exp(\kappa_j\,\mathrm{Re}\,U_j)$ times Haar probability, with $0\le\kappa_j\le K-4$ and $K\ge4$. All parameters may be fixed by conditioning on an exterior $\mathcal E$. Allow fixed conjugations of the individual quaternions. For the ordered word $W=\prod_{\ell=1}^m[U_{2\ell-1},U_{2\ell}]$, $[U,V]=UVU^{-1}V^{-1}$, and any unitary direct sum $\rho$ of positive-spin SU(2) representations,
\[
 \left\|E[\rho(W)\mid\mathcal E]\right\|_{\rm op}
 \le q^m,\qquad q=1-\frac{12}{5K^2}.
\]
Here positive spin includes half-integers and excludes the trivial representation.

CHECKED Wilson realization. On a four-dimensional periodic SU(2) lattice with all periods at least three and density proportional to $\exp(\frac{\beta}{2}\sum_p\mathrm{ReTr}\,U_p)$, $\beta\ge0$, select $2m$ links with no plaquette containing two. Condition on all other links. For each selected link $g$ orient the six incident plaquettes to write their exponent as $\beta\,\mathrm{Re}(g S)$, with $S$ the sum of six three-link quaternions. No mixed term remains. Take $U=gS/|S|$ if $S\ne0$, and $U=g$ otherwise. Right invariance of Haar gives exactly the preceding law with $\kappa=\beta|S|\le6\beta$ and $K=4+6\beta$. Exterior transports to a common base act by the allowed conjugations.

## Why it works

CHECKED. Write $U=(x,\sqrt{1-x^2}\,n)$ with $n$ uniform on the two-sphere. The surface element on the unit three-sphere is proportional to $\sqrt{1-x^2}\,dx\,dn$ by polar coordinates. With $s=E(1-x^2)$, integrate the derivative of $x(1-x^2)^{3/2}e^{\kappa x}$ to get $4(1-s)=1+\kappa E[x(1-x^2)]$. Thus $s\ge3/(4+\kappa)$.

For a second quaternion with scalar part $y$, let $z$ be the dot product of the two axes. Given the radii, $z$ is uniform on $[-1,1]$. Conjugating the second axis about the first rotates it by twice the angle of $U$. Taking the scalar part after multiplication by $V^{-1}$ gives $\cos\phi=\mathrm{Re}[U,V]=1-2t$ with $t=a(1-z^2)$ and $a=(1-x^2)(1-y^2)$. Hence
\[
 E_z\sin^2\phi=4E_z[t(1-t)]=4(10a-8a^2)/15\ge8a/15.
\]
Independence gives $E a\ge9/K^2$.

The commutator law is central by simultaneous conjugation. In an irreducible of dimension $d\ge2$ its averaged matrix is scalar by Schur's lemma. CITED standard SU(2) representation formula. In the symmetric power of degree $d-1$ the monomial basis gives eigenvalues $e^{i(d-1-2j)\phi}$, $0\le j<d$. Group consecutive terms into pairs, using one triple when $d$ is odd. The absolute pair mean is $|\cos\phi|\le1-\sin^2\phi/2$ and the triple mean has magnitude $|1-\tfrac43\sin^2\phi|$ with the same upper bound. Average the normalized character and multiply the independent conditional means. The four scalar steps are checked in [Lean](../work/2026-12-22/b10/Checks.lean) as **radialMoment**, **angularSaving**, **characterTriple**, **kickCost**.

## Limits

CHECKED. U(1) has $W=1$ identically. An SU(2) spectator in the trivial representation also survives. Each factor costs order $\beta^{-2}$ in the guaranteed decrement at large $\beta$. The estimate applies to this word of residuals. The Wilson transfer has no demonstrated factorization through this word. Conditioning on the normalized staples would be invalid if they depended on selected links.

CHECKED obstruction by hand. Enlarge $\mathcal E$ to $\mathcal D$ by revealing the scalar parts of every residual. For any $\mathcal D$-measurable square-integrable row vector $G$, even one depending on the action of all the selected links, one has
\[
 \inf_{b\ {\rm measurable\ on}\ \mathcal E} E\|G-\rho(W)b\|^2
 \ \ge\ (1-q^m)E\|G\|^2 .
\]
Indeed, with $a_\ell$ the two radial factors multiplied as above, the angular estimate gives
$\|E[\rho(W)\mid\mathcal D]\|\le\prod_\ell(1-4a_\ell/15)$.
The conditional second moment of this upper bound given $\mathcal E$ is at most $q^m$ since each factor lies in $[0,1]$ and the pairs are independent. The optimal coefficient is $E[\rho(W)^*G\mid\mathcal E]$. Condition first on $\mathcal D$ and apply conditional Cauchy–Schwarz to bound its squared norm in expectation by $q^m E\|G\|^2$. Subtract from $E\|G\|^2$. For arbitrary $G$ the square root of the infimum is at least
\[
 \sqrt{1-q^m}\,\|E[G\mid\mathcal D]\|_2-\|G-E[G\mid\mathcal D]\|_2
\]
by the triangle inequality. Thus suppressing the mean of a word is least useful when the relevant variation is almost entirely radial.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Open. In [return-direction](return-direction.md) take the links on slice $X$ so the guards belong to $\mathcal E$. For the row vector $F_X$, fixed $v=EF_X$ and any exterior-measurable $b$, test an isometric representation on the row space as above (complexify if needed). Conditional expectation onto the guards and the tower law give
\[
 \sqrt Q\le\|F_X-v-\rho(W)b\|_{L^2}+q^m\|b\|_{L^2}.
\]
For a fixed representation the best squared approximation error is exactly $\|F_X-v\|_{L^2}^2-\|b_*\|_{L^2}^2$, where $b_*=E[\rho(W)^*(F_X-v)\mid\mathcal E]$. This follows by completing the conditional square. If that error exceeds the variance budget $1/(18024008\,L)$, discard this approximation. In particular, for an exterior-measurable centered row it is at least $(1-q^{2m})\|F_X-v\|_{L^2}^2$. There is room for order $\beta^2$ separated pairs in a sufficiently large slice, but no estimate here controls the projection error.
