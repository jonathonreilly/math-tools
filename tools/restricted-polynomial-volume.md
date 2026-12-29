---
name: Image volume from one Jacobian coefficient
does: Keeps a quantitative volume lower bound after restricting a polynomial map to an arbitrary measurable set.
use_when: The good parameters need not contain a ball and one derivative minor is known only by its coefficients.
kind: bound
field: Real algebraic geometry and geometric group theory
status: proved
checked: Codex checked the scalar sublevel induction and derived a stronger multiplicity bound without a coefficient ceiling.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/quasi-isometric-recognition-of-virtually-polycyclic-groups-September-24-2026/paper.pdf §4.1 and §4.3, polynomial image volume and restricted products
found: 2026-12-28
---

## Statement

Let $\Phi:\mathbb R^a\to\mathbb R^b$ have degree $\le D$ with $a\ge b\ge1$, $D\ge1$. Some $b$-column Jacobian minor has a monomial coefficient of absolute value at least $c>0$. Write $d=\max(1,b(D-1))$, $E\subset[-R,R]^a$ Lebesgue measurable, $R\ge1$, $m=|E|>0$. Inner volume is the supremum of volumes of compact subsets. Constants below are positive and depend only on $a,b,D$.

**PROVED.** With coefficients of $\Phi$ bounded in absolute value by $B$, §4.1 gives
\[
 |\Phi(E)|_{\rm in}\ge C\min(c,1)^{b+1}(1+B)^{-b^2}
 m^{1+ad(b+1)}(1+R)^{-a-a^2d(b+1)-Db^2}.
\]
**CHECKED.** A regular-fiber count improves this to
\[
 |\Phi(E)|_{\rm in}\ge C' c\,m^{1+ad}(1+R)^{-(a-b)-a^2d}.
\]
Consequently with fixed dimensions and degree, subexponential $R$, and $m,c\ge e^{-o(r)}$, the output retains volume $\ge e^{-o(r)}$ regardless of growth in other coefficients.

## Why it works

**PROVED.** A scalar degree-$d$ polynomial on a $k$-cube of radius $R$ with a coefficient of magnitude $\ge c$ has sublevel volume at height $\eta<c$ at most $C_{k,d}(1+R)^k(\eta/c)^{1/(kd)}$ for $\eta>0$. In one variable interpolate at $d+1$ points separated by a fixed fraction of the sublevel length. In higher dimensions take the coefficient polynomial in the last-variable expansion containing the large coefficient. Split at $c(\eta/c)^{(k-1)/k}$ and apply induction and the one-dimensional bound on their respective parts.

Retain a compact half of $E$ and cut the minor at $\eta=c[m/(C_0(1+R)^a)]^{ad}$ for large fixed $C_0$. At least $m/4$ survives. Slice in the unused coordinates to keep a compact portion of $b$-volume $\gtrsim m/(1+R)^{a-b}$. The paper chooses a smaller injective cube by controlling the derivative variation.

**CHECKED** alternative. On that slice write $F$ for the square polynomial map. Each fiber has at most $(D+1)^b$ **regular** points. Any finite selection persists by the inverse function theorem after perturbing the $i$th fiber equation by $t x_i^{D+1}$ for common small nonzero $t$. In the perturbed polynomial quotient reduce every $x_i^{D+1}$ to terms of degree at most $D$. Total degree descends, leaving at most $(D+1)^b$ spanning monomials. Evaluation on distinct real solutions is onto by polynomial interpolation, bounding their number. This bounds every initial finite selection. Cover the retained compact slice by finitely many inverse charts and disjointize. Change variables on each and divide the summed image volume by the multiplicity bound. This gives $\eta$ times slice volume divided by $(D+1)^b$.

## Limits

Only inner volume, no lower density everywhere. The map $x\mapsto e^{-r}x$ explains why pointwise submersivity is insufficient. A measurable choice of preimages need not have parameter volume. The power $ad$ deteriorates with the number of coordinates.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), untested for a fixed local move.** Use only on a fixed number of quaternion coordinates after enforcing the sphere constraints in charts. Check one actual independent minor and Jacobian weight. A growing-dimensional use loses the estimate and local image volume gives no global trace bound.
- **PROVED · Quasi-isometry recognition (2026-12-28), worked.** Preserve the exponential volume rate even after requiring all intermediate switches to remain on good sheets. The paper uses the first bound.
