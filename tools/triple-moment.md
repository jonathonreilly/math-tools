---
name: Isolating a marked triple by cost and polarization
does: Extract one diagonal coefficient from a universal expression without requiring independence of the geometric diagonal classes.
use_when: A multiplicative marked generating series has a fixed polynomial expansion in moments, and unmarked intersection data can be realized.
kind: counting
field: Intersection theory on surfaces
status: proved
checked: Codex checked the block costs, point perturbation, Euler derivative and residue change by hand.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-high-arity-counterexample-to-Pixton-completeness-in-Chow-September-24-2026/paper.pdf §5 marked universality and scalar interface, §6 moment additivity and residue
found: 2026-12-26
---

## Statement

**PROVED** (coefficient selection in 053). Use a fixed rational polynomial expansion, coefficient by coefficient at finite cutoff, in closed characteristic numbers and marked moments $M_j(\alpha)=\int_X z^j\alpha$, $j\ge1$, with $X$ a smooth projective surface, $z$ any even inhomogeneous rational cohomology class, $\alpha$ a decoration of nonnegative degree, with $1$ the degree-zero basis. Assume the generating series $\Theta$ has constant term 1, is multiplicative for disjoint unions on genuine data, and marked degree is tracked by $p$ with $M_j$ carrying degree $j$. Set the closed numbers to those of a genuine surface and all marked moments to zero except $M_3(1)=1$. Then under this evaluation
\[
 \Theta=\Theta|_{p=0}\exp(c p^3/3!)
\]
for a series $c$ independent of $p$. Consequently the coefficient of $p^{3t}$ is $\Theta|_{p=0} c^t/(6^t t!)$.

## Why it works

**CHECKED.** The log is additive on integer sums of genuine moment vectors. Polynomial interpolation extends that to their rational span at the cutoff. On a connected surface compare $z=u+\lambda[\mathrm{pt}]$ with $z=u$ for rational scalars. The only changes are $j u^{j-1}\lambda$ in $M_j(1)$, since the point square and positive-degree decorations times the point vanish. Vandermonde inversion isolates the single desired moment. This argument fixes the representative before numerical evaluation.

**PROVED — Why triples.** On the square of a curve, keep all $3t$ marked outputs through a nested Hilbert-scheme recursion. Each reduction replaces a length-$r$ ideal by length $r-1$ plus one residual graph, then pushes the quotient-line powers by Segre classes. Equality edges joining existing components contribute the excess top Chern class. Under isotropic tests on both curve axes a singleton needs two divisor degrees, a pair needs two in addition to the surface diagonal, and a block of $k\ge3$ costs at least $2(k-1)$. At total codimension $4t$ every surviving block must cost exactly $4/3$ per output. Only undecorated triples qualify.

**CHECKED — Noncancellation at the paper's parameters.** Write $\chi=(b-1)^2,\ b\ge5,\ t=25\chi-1$, $w(1+w)=q,\ w(0)=0$. The source reduces its scalar, apart from $1/(6^t t!)$, to
\[
 [q^{24\chi-1}]\,(1+w)^{24\chi}(1+2q)^t(1+4q)^{(3-27\chi)/2}.
\]
Indeed $(q\partial_q)^2w=q(1+2q)/(1+4q)^{3/2}$ is the asserted linear shift coefficient. Substituting $v=1+2w$ in the coefficient residue cancels $(1+v)^{24\chi}$. The result is $2^{24\chi-t-1}$ times the residue at 1 of
\[
 \frac{(1+v^2)^t v^{4-27\chi}}{(v-1)^{24\chi}}\,dv.
\]
The rational function has degree $2-\chi$ at infinity. The only other finite pole is zero with residue $[v^{27\chi-5}]\,(1+v^2)^t(1-v)^{-24\chi}>0$. Hence the selected coefficient is strictly negative.

## Limits

Multiplicativity on genuine surfaces gives linearity of the logarithm only on their span. One must show that the formal test belongs to it. I did not rederive the localization formula or the reduction of the Hilbert series to the displayed coefficient. Isolating a scalar cannot itself prove a Chow relation.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** Keep boundary insertions marked before integrating, then ask whether projection forbids every cheaper connected component. The bare isotropic analogy fails immediately for two fundamental lines paired by the nonzero invariant alternating tensor. Any replacement needs a marked observable with a verified pair cancellation and a uniform estimate on higher terms.
