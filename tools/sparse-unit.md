---
name: Recognizing a formal unit from sparse reductions
does: Recover integral exponents on a fixed pole set from unit reductions at any infinite set of finite places.
use_when: A power series is integral almost everywhere but rationality of its reductions is available on very few primes.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: Codex by hand, the all-prime derivative identity and final order comparison
source: https://hexagonmath.org/2612.08134v1 §3 lemma immediately before the theorem on powers of Φ and prime quotients
found: 2026-12-26
---

## Statement

PROVED. Let $K$ be a number field, $H\in K[Z]$ squarefree with $H(0)\ne0$, and $U\in K[[Z]]$ with nonzero constant. Assume all coefficients integral outside one finite set of places. If at infinitely many finite places the reduced series expands a unit of $\kappa[Z,1/\bar H]$ over the residue field $\kappa$, then, writing $H/H(0)=\prod_i(1-\theta_i Z)$,
$$
 U/U(0)=\prod_i(1-\theta_i Z)^{n_i},\qquad n_i\in\mathbb Z .
$$

## Why it works

PROVED. In a Galois splitting field over the rationals containing $K$, solve $a_j=[Z^{j-1}]U'/U=-\sum_i r_i\theta_i^j$ for $1\le j\le\deg H$. Distinct nonzero roots give an invertible Vandermonde system. At the good reductions the residues are the reduced exponents. Every further coefficient identity lifts since its error vanishes infinitely often.

CHECKED. At **all** remaining sufficiently large primes of residue characteristic $p$, factor $U/U(0)=\prod_{l\ge1}(1-b_lZ^l)$ recursively. Then $a_j=-\sum_{l\mid j}l b_l^{j/l}$ gives $a_{jp}=a_j^p$. Vandermonde on $\theta_i^p$ forces $r_i^p=r_i$ modulo the place. CITED Chebotarev now fixes each $r_i$ under every automorphism. Clear rational denominators by $m$ and integrate the logarithmic derivative in characteristic zero. At one good split-field reduction the orders of the resulting rational product are $mr_i$, multiples of $m$ because the reduced left side is the $m$-th power of a rational function. Thus $r_i$ are integral.

## Limits

Uniform integrality away from a fixed finite set enables the switch from sparse to all primes. Rational reductions with unbounded moving zero sets do not meet the hypothesis. I did not check the earlier representation theorem or Chebotarev.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Wilson partition functions lack this fixed finite divisor support.
- Grothendieck–Katz p-curvature question (2026-12-26) · ARGUED. A model for recovering scalar logarithmic residues. The argument uses commutativity and does not supply higher-rank descent.
