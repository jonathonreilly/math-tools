---
name: Localizing algebraic branches by overlapping windows
does: Force every conjugate solution to depend algebraically only on the intersection of all windows that determine its coordinate up to finitely many choices.
use_when: Local Jacobians prove finite ambiguity but spurious branches might survive globalization.
kind: algebraic
field: Hamiltonian identification
status: proved
checked: Codex checked the field argument and central rate signs and obtained both determinants by exact polynomial differentiation. Lean confirmed modular inverse witnesses. The resource bounds were not replayed.
source: https://github.com/gjf-web/Jinfu-Gu-Research/blob/d16b2c87cd597f5d0a184f58314d3bf1092e336b/papers/ixz-single-input.pdf §§3–5, pp. 3–5, especially §5
found: 2026-12-28
---

## Statement

**PROVED** mechanism, stated in field form. Let $K$ have characteristic zero and $y_1,\ldots,y_N$ be independent indeterminates. For each of finitely many windows $W$ take outputs $F_W\subset K(y_W)$ such that $K(y_W)/K(F_W)$ is finite. Assume the windows cover all variables. Write $F$ for all outputs. For every $K(F)$-embedding $\sigma$ of $K(y)$ into its algebraic closure, $\sigma(y_i)$ is algebraic over $K(y_{I_i})$, $I_i=\bigcap_{W\ni i}W$. In particular every partial derivative in an omitted variable kills it. If all such embeddings fix every variable, the inverse is rational over $K(F)$.

## Why it works

**CHECKED.** Each containing window supplies a polynomial over its outputs for the image. The global extension is finite separable. Derivations extend uniquely by implicit differentiation of minimal polynomials. A partial outside one window annihilates its coefficients and hence its root. Conversely differentiate the monic minimal polynomial over $K(y)$ for that root. The resulting shorter polynomial must vanish coefficientwise. Rational functions annihilated by all omitted partials use only the intersection variables. The final assertion counts separable embeddings.

**PROVED** in the chain application the Taylor probability of an excited string is divided by the vacuum probability to remove disconnected terms. Project out the two endpoint excursion columns using singleton readings. Six four-site windows in a nine-site segment restrict each central site conjugate to its own site. If $D$ is an internal edge energy and $r,s$ the two directed rates, singleton comparisons give $r'\partial_D D'=r,\ s'\partial_D D'=s$ (primes denote conjugates). Rates are independent of $D$, so $\partial_D^2D'=0$. Pair data have the same nonzero quadratic leading coefficient, forcing $(\partial_D D')^2=1$. The two edge signs at the middle site must preserve a known weighted sum of outgoing rates. Nonzero summands and nonzero sum exclude all flips.

**CHECKED · Finite input.** [Direct calculation](../work/2026-12-26/b32/IXZ.py) and values. On four bits let $N_i$ be the occupied-bit indicator and $X_i$ the bit toggle. Use one-site terms $d_iN_i+a_iX_i$, nearest-neighbour terms $e_i N_iN_{i+1}+b_iX_iX_{i+1}$ and both directed terms $u_{ij}N_iX_j$. Then $r_{ij}=a_j+u_{ij}$ and $D_{i,i+1}=d_i+d_{i+1}+e_i$. For mask $S\ne0$ let $A_k(S)=(H^k)_{S,0}$ and $m$ be one for a singleton or adjacent pair, two otherwise. The scaled next probability coefficient and nuisance columns are
$$
 Q_S=(m+2)A_{m+1}(S)^2-2(m+1)A_m(S)A_{m+2}(S),\qquad
 v_{j,S}=-2(m+1)A_m(S)\binom{m+2}{3}A_{m-1}(S\triangle\{j\}),\quad j=1,4 .
$$
Use the specialization in §3, p. 3. Vary the site coordinate $U_i$ by changing the left outgoing rate by $b_{i-1}\Delta U_i$ and the right rate by $-b_i\Delta U_i$, omitting absent neighbours. Vary $d$ at fixed $D$. Keep first-order coefficients of the entire matrix recursion through $H^4$. On masks 1 through 13 the eleven derivatives with the two $v$ columns have determinant $937\bmod 1009$.

For one new site retain **all** powers of the three changes $(x,u,z)=(\Delta d_1,\Delta U_1,\Delta D_{12})$. The changes in the $Q$ rows have degree at most two. Mask 2 gives $-2242416x+342975072u-2373360z$. Eliminate $z$. On masks $1,3,5,7,9,11,8$, the columns $x,u,x^2,u^2,xu,v_1,v_4$ have determinant $971\bmod1009$. I computed exact determinants over the rationals before reduction. [Lean](../work/2026-12-26/b32/IXZ.lean) separately checks right inverses modulo 1009 of the two supplied matrices and a unit witness for the denominator. These checks share the matrix extraction, which is outside Lean.

## Limits

A local full Jacobian rank at a regular specialization gives generic finiteness, never automatic degree one. Squared coordinates alone retain sign branches. The use of these finite certificates for long chains still requires the exterior excursion identity and gauge choice. The field argument gives no noise bound. I did not exhaustively verify exterior excursions or the short-chain spectral argument.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED, untested.** For a finite parametrization of blocked interactions test the Jacobian after quotienting gauge symmetries and exterior contributions. A positive-dimensional fibre kills this inverse route. Generic identification gives no uniform mixing.
- Hamiltonian learning (2026-12-28) · **PROVED** used for generic open real chains of length at least nine, with one all-zero input and computational basis output. The paper treats shorter chains by a different spectral argument.
