---
name: Recovering alternating forms from complementary minors
does: Recognize which partial determinant coefficients come from one alternating form by two formal shear coefficients.
use_when: The observed tuples are exactly those whose complements split into two bases.
kind: rigidity
field: Representable matroids
status: proved
checked: Codex checked sufficiency of a form, the characteristic-two obstruction and the last diagonal isolation
source: https://hexagonmath.org/2612.05893v1 §2, alternating forms from complementary minors, and §§5–8
found: 2026-12-22
---

## Statement

PROVED. Over any field $K$ take an ordered list $(v_i)_{i\in I}$ of $2n+m$ vectors in an $n$-dimensional space $L$, $n,m\ge1$. Use independent indeterminates $\alpha_i,\beta_i,\gamma_i$. Put $C_i=(\alpha_i v_i,\beta_i v_i)^t$ in two stacked blocks and $\Delta_T=\operatorname{sgn}(I\setminus T,T)\det C_{I\setminus T}$ using inherited order. Assume some $m$-set is eligible, meaning its complement partitions into two bases. For scalars $x_T$ put $G=\sum_{|T|=m}x_T\Delta_T\prod_{i\in T}\gamma_i$.

There exists an alternating $m$-linear form $\Omega$ with $x_T=\Omega(v_i:i\in T)$ on every eligible set iff the coefficients of $\lambda^j$, $1\le j\le\min(2,m)$, in $G(\alpha,\beta,\gamma+\lambda\alpha)$ vanish formally. This forces invariance under adding either row family to $\gamma$.

## Why it works

CHECKED. Ordered basis splits give distinct monomials, so ineligible terms vanish. Decompose an alternating form into exterior products of covectors, append their $\gamma$-weighted evaluations as rows, and expand determinants along these rows. The shear adds combinations of existing rows.

PROVED converse strategy. Fix arguments to obtain local forms. Correct their incompatibilities on flats in increasing rank, setting terms with additional supported factors aside for truncation induction. In characteristic two a skew bilinear form can retain a diagonal. The quadratic coefficient, via complementary Plücker coordinates and a spanning test, forces $\delta(x,y)=\sum B(v_i,v_i)x_i y_i$ to vanish on the column-relation space in the reduced problem. CHECKED final isolation. When two disjoint bases remain after deleting $i$ and another label, express $v_i$ in each. The two relations normalized at $i$ overlap only there, so their pairing gives $B(v_i,v_i)=0$.

## Limits

Formal coefficients matter over finite fields. On four copies of $1$ in dimension one in characteristic two with $m=2,x_T=1$, the first coefficient pairs off while the second counts three terms per fixed $\beta$ label. No alternating two-form exists. I did not verify the full gluing induction.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No clear pressure application. Local spin-network constraints do not automatically supply complementary bases.
- White’s symmetric exchange conjecture (2026-12-22). ARGUED · Open as a transfer. The argument constrains quadratic generation. One must still connect the two-base decompositions by the required individual exchanges.
