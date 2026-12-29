---
name: Integral derivative columns from short binomial strings
does: Keep high-order interpolation columns integral while bounding their real size by a rank-sensitive exponential.
use_when: The power basis makes order T cost T log J and the auxiliary determinant needs a smaller height.
kind: algebraic
field: Diophantine approximation
status: proved
checked: CHECKED integrality term by term, the triangular map and size bound (assistant)
source: https://mathpreprints.org/VSTTS.QSFKK/v2.pdf §4, (4.1)–(4.2) and Lemma 4.1, pp. 11–12, application in §5.1
found: 2026-12-26
---

## Statement

PROVED, adapting a CITED transformation of Chim. Let $K,J\ge1$ be integers, $0<\delta\le1$, $\delta J\ge2$, $b=\lfloor\delta J\rfloor$, $R=\operatorname{lcm}(1,\ldots,b)$. For $0\le t\le T\le\delta KJ$ write $t=qb+v$, $0\le v<b$. Define
$$F_t(x)=\binom{x+b}{b}^{q}\binom{x+v}{v}.$$
For $0\le i\le K,\ 0\le j<J$ integers,
$$R^i[x^i]F_t(j+x)\in\mathbb Z_{\ge0},\qquad R^i[x^i]F_t(j+x)\le \exp\{\delta KJ[3+2\log(3e/\delta)]\}.$$
Replacing jet columns $[x^i](j+x)^t$ for $0\le t\le T$ by these columns preserves rank over characteristic zero, also in repeated column groups with an extra factor depending on row and group alone.

## Why it works

CHECKED. The leading coefficient is $1/((b!)^q v!)$ so the change before row scaling is triangular, and the denominator divides $t!$. Each coefficient term deletes $i$ members of consecutive integer strings. For every prime power $p^e\le b$, these strings initially contain at least $q\lfloor b/p^e\rfloor+\lfloor v/p^e\rfloor$ multiples. Deletions lose at most $i$ at that level, exactly covered by $R^i$ upon summing over $e$. Positivity bounds the coefficient by $F_t(j+1)$. Use $\log R\le3b$ from the elementary Chebyshev estimate, $\binom{j+1+b}{b}\le(3e/\delta)^b$ and $(q+1)b\le2\delta KJ$.

PROVED application. In §5.1 shear the auxiliary variable by a linear form before counting dimensions of the Taylor truncation. The row polynomials then have separate degree bounds $K$ in $k-1$ transverse variables and $K+U$ longitudinally. Their dimension is at most $(K+U+1)\binom{K+k-1}{k-1}$. Every nonzero maximal minor must use an error column for each row beyond that dimension. The triangular change costs at most the valuation of $T!$ on these errors.

## Limits

A triangular change preserves rank, with no guarantee that a particular minor stays nonzero. The short strings and the row factors must be counted together. I did not audit the final parameter choices or product-formula comparison.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · No use seen for the real periodic pressure. There is no jet matrix with an arithmetic lower bound in the proposed trace approach. Untested.
