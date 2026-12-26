---
name: Selecting a Hodge type by weight and a filtered projector
does: Force an entire generalized Hecke summand into one Hodge type without a semisimplicity assumption.
use_when: A polynomial gives several possible Frobenius roots but complex weight leaves a single extreme slope.
kind: rigidity
field: Arithmetic Hodge theory
status: proved
checked: CHECKED by Codex on reciprocal normalization, root moduli, both filtration inequalities and the missing-projector counterexample.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-rational-Hodge-conjecture-for-CM-abelian-varieties-October-6-2026/paper.pdf §§5.4 and 6.1–6.3
found: 2026-12-26
---

## Statement

PROVED. Let $A$ over a number field $K\subset\mathbb C$ have good reduction at a completion $K_v=\mathbb Q_q$, $q$ prime. Fix compatible algebraic coefficient embeddings and $v_q(q)=1$. Let a commutative rational algebra of $K$-endomorphisms up to isogeny extending over the good model act on $H^1$. On the crystalline realization suppose its operators $D_i$ commute with Frobenius $F$ and
\[
 F^3-D_1 F^2+qD_2 F-q^3D_3=0 .
\]
For a full character of this algebra assume the values on $D_i$ are $(q e_1(\alpha),q e_2(\alpha), e_3(\alpha))$ for elementary symmetric $e_i$, with
\[
 \alpha=b(q^{1/2},q^{-1/2},e),\quad b^3e\text{ a root of unity},\quad
 |\sigma e|=1\text{ for all complex embeddings},\quad v_q(e)=\pm3/2 .
\]
Then the **generalized** character space in complex Betti cohomology has type $(t,1-t)$ with $t=1/2-v_q(e)/3$. One may sum over all extensions of a partial character with that same $t$.

## Why it works

PROVED. Use the idempotent of the local Artinian factor after splitting the coefficient algebra. Triangularize commuting operators. The diagonal cubic factors as $\prod_j(X-q\alpha_j)$. CITED Weil weight one, transported via the faithful prime-to-$q$ Tate module and Cayley–Hamilton, forces modulus $\sqrt q$. The three candidates have moduli $q^{3/2},q^{1/2},q$, so only $b\sqrt q$ remains. Jordan parts cannot change slopes.

CHECKED. The determinant condition gives $3v_q(b)=-v_q(e)$. On the filtered summand **and its complement**, CITED crystalline comparison and weak admissibility give Hodge number at most Newton number. Their totals agree, so each is equal. Thus $\dim F^1=t\dim$ on the summand. Ranks of the projected de Rham filtration over the actual compositum of $K$ and the projector coefficients compare to Betti ranks. Repeat separately for each conjugate projector on the same variety.

In §6.1 a radial local input satisfies $\mathcal D b_j=q^{3/2} b_{j+1}$ for $b_j=1_{q^j\mathbb Z_q^3}$. Lattice counts use $q+1$ planes and one line through a primitive residue vector. On $\mathcal D=e_0$ the raw parameter is $(q^{1/2},q^{-1/2},e_0)$. Geometric pullback uses the inverse coset, so $e=e_0^{-1}$. Scalar covariance with an element of norm one supported at the active conjugate primes yields $v_q(\sigma e)=-3v(\sigma|_E)/2$ for the desired CM sign $v$. Hence the complete conjugate types agree. Extending a map from one embedding line by zero and applying trace descent gives the rational Hodge-map span.

## Limits

CHECKED counterexample. For $F=\operatorname{diag}(1,q)$ and $F^1=\langle e_0+e_1\rangle$ with filtration indices zero and one, both eigenspaces have induced $F^1=0$. Their inequalities hold and totals agree on the whole space. The slope-one projector fails to preserve the filtration. I did not independently verify the global Weil representation, comparison theorems or the existence of the input character.

## Tried on

- Hodge conjecture for Shimura varieties (2026-12-26). ARGUED try another low-weight Hecke summand. Two surviving Weil roots with different slopes or an interior common slope kill this pure-type inference.
- Yang–Mills (2026-12-26). ARGUED no evident use. Euclidean reflection positivity supplies neither an arithmetic weight nor a polynomial with isolated candidate roots.
