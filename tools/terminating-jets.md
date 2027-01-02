---
name: Eliminating a telescoping remainder with terminating jets
does: Use four Taylor conditions and two digit patterns to kill a polynomial remainder with five analytic coefficients.
use_when: Horizontal and parameter shifts leave a bounded-degree remainder and the summands terminate to high order.
kind: algebraic
field: Hypergeometric supercongruences
status: proved
checked: CHECKED the valuation split by hand and the determinant in the Lean kernel in work/DigitChecks.lean, jetDet. No independent verification of the exceptional basis at five.
source: https://hexagonmath.org/2612.09700v1 §3, Two compatible shifts and Four Taylor coefficients at terminating parameters
found: 2026-12-29
---

## Statement

PROVED for the shift remainder. CHECKED extraction of the following sufficient test. Let $p>5$ be prime and $C(x,z)=\sum_{j=0}^4c_j(z)x^j$ with restricted $\mathbb Q_p$ series (coefficients tending to zero). For $l=ap^N$, $a=1,2$, all sufficiently large even $N$, suppose
$$\sum_{k=0}^l(-1)^k\binom{2k}k\binom{-z}k^4 C(k,z)=0\bmod (z+l)^4$$
as a Taylor identity at $-l$. Then $C=0$.

## Why it works

If nonzero take the smallest total degree $m$ and scale its signed coefficients $\alpha_j=(-1)^{m-j}[z^{m-j}]c_j$ to be integral with at least one unit. Put $z=-ly$, $y=1-u$, $u^4=0$. Divide by $l^m y^m$. Each column is the signed central-binomial sum with multiplier $\binom{ly}k^4(k/l)^j y^{-j}$. For $k>0$ write the binomial as $\pm(ly/k)\prod_{i<k,i>0}(1-ly/i)$. The four powers clear $(k/l)^j$, so higher total degrees disappear modulo $p$.

At $k=bp^N$ retain $\binom{ay}b^4(b/a)^j y^{-j}(-1)^b\binom{2b}b$. Other indices survive only for $j=4$, and Lucas factorization gives the low-digit sum $5^{N(p-1)/2}-1=0\bmod p$. For $a=1$ the five columns are $1-2y^4,-2y^3,-2y^2,-2y,-2$. Use their four coefficients in $u$ and append the constant row for $a=2$, $(-25,-10,-2,2,4)$. CHECKED determinant 16 forces all five coefficients to vanish modulo $p$.

## Limits

At five the low-digit sum becomes $-1$. The paper changes basis and uses compatibility of the shifts. The determinant check does not verify the identities producing the jets.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct Wilson application. A shift of the coupling gives no finite terminating family with a fixed degree bound.
