---
name: Rational list recovery by eliminating denominator jets
does: Bound how many bounded-degree rational functions agree with lists on many sites without enumerating denominators.
use_when: Both numerator and denominator vary and the field size would dominate a union bound.
kind: counting
field: Finite-field interpolation and coding theory
status: proved
checked: Codex checked the interpolation dimension comparison, generic multiplier, recurrence exponent and Padé uniqueness by hand. No full-paper replay.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000096-shamir-prime-field-leakage-resilient/shamir-prime-field-leakage-resilient.pdf Proposition 11.2, p. 17 and §17, pp. 44–49
found: 2026-12-22
---

## Statement

**PROVED**. Work in $\mathbb F_p$ for a prime $p$. Choose real $0<\delta\le1/3,\ \ell\ge1$, set
$D=\lceil(2000\ell/\delta^3)^{2/\delta}\rceil$, and choose an integer $n$ with $12D^4<n<p$. At each distinct $z_i$ prescribe a list $S_i\subseteq\mathbb F_p$ of size at most $\ell$. For nonnegative integers $a,b$ and real
$\tau\ge\max(n/2,(1+3\delta)(a+b+2D))$,
there are at most $n^{7D}$ distinct rational functions $g/q$, $\deg g\le a,\ 0\ne q,\ \deg q\le b$, regular with value in $S_i$ at at least $\tau$ sites. Count functions modulo common factors.

## Why it works

**PROVED** (§17.2). Jets are Hasse derivatives $f^{[j]}=[T^j]f(X+T)$. Interpolate a nonzero relation $P(X,G_0,\ldots,G_D,U_0,\ldots,U_D)$ valid for the jets of every pair of degrees up to $a+D,b+D$ matching the lists by cross multiplication, over every extension field. For each match impose vanishing modulo $T^M$ after replacing $X$ by $z_i+T$ and
$$
 G_0\mapsto yU_0-\sum_{j=1}^D(-T)^j(G_j-yU_j)+T^{D+1}V .
$$
This is Taylor expansion back to the site, with an unknown remainder. Weight positive jet indices by their order, so each extra jet in the substitution spends at least that much order in $T$.

**CHECKED**. With $M=2D^3,\ \kappa=\tau/(1+3\delta),\ \kappa_2=b+D,\ \kappa_1=\kappa-\kappa_2$, take powers of $X$ below $\delta M\kappa/2$ and powers of each zeroth jet at most $\delta M/2$. For positive jets restrict the weight to $W=(1+\delta)(2D+1)M/\sum_{j=1}^D1/j$ and the sum of the two total degrees weighted by $\kappa_1,\kappa_2$ to $(1+2\delta)M\kappa$. The latter quantity bounds a variable whose mean over the weight simplex is $(1+\delta)M\kappa$. Rounding down preserves the allowed region. In units of $\delta^4M^3n$ times the simplex volume, the dimension is at least $1/64$. The conditions cost at most $4e^2/2000$ in the same units, since the enlarged simplex for exponents after substitution and rounding has volume ratio at most $e^2D^{1/(1+\delta)}$ and there are at most $2M/D$ remainder exponents. Evaluation has degree below $M\tau$ and at least $M\tau$ roots counted with multiplicity.

**CHECKED** (§17.3 and Lemma 17.5). Substitute $G_j=\sum_{l=0}^j Y_l U_{j-l}$. The triangular diagonal $U_0$ preserves nonzeroness. Multiply both candidate polynomials by the same generic degree-$D$ polynomial. Its coefficients map invertibly to the new denominator jets over $\mathbb F_p(X)$, so any nonzero coefficient in the $U$'s gives a common differential equation $Q(Y)=0$ of degree $B\le12D^4$. This is why the extra $D$ was reserved twice.

Differentiate repeatedly in the highest jet present until the last equation vanishing at a candidate has nonzero highest partial $\Delta$. For its top index $j$ the $h$-th Taylor equation has leading coefficient $\binom{h+j}j\Delta$ on jet $j+h<n$. Clear $\Delta^{2h-1}$ recursively. Products of earlier positive increments of total order at most $h$ use exponent at most $2h-2$. For fixed reduced denominator degree $r$, jets through $a+r$ recover both polynomials up to scale by Padé minors. Cross multiplication gives a polynomial of degree at most $a+r$ vanishing to order $a+r+1$, proving uniqueness. The list equalities become zero tests of degree at most $2Bn^2$ on at most $D+1$ variables. **CITED** Rónyai–Babai–Ganapathy zero-pattern counting gives at most $Bn(2B\ell n^3+1)^{D+1}$ including the equation and $r$ choices. Identical patterns force equality at more than $a+b$ sites.

## Limits

The constants are very large. The characteristic bounds protect both differentiation and the binomial coefficients. This is a counting bound without a promised efficient enumeration algorithm. No check here of the larger paper's inverse theorem.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, no direct application. Transfer resolvents are over the reals and the needed control is quantitative under noisy data. Even exact rational interpolation would require a cutoff-independent degree bound.
- Reed–Solomon list recovery (2026-12-22) — **ARGUED**, relevant to extending high-agreement bounds to rational evaluation codes. Test the $n/2$ restriction before using it for lower agreement.
