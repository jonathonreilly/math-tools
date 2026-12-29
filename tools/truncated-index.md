---
name: Divisibility from a truncated family of indices
does: Recover the full modulus of a rank from twist divisibility even when the leading degree is a nonunit.
use_when: A complete intersection contributes a large common factor and a second divisibility modulus is known before taking twists.
kind: algebraic
field: Algebraic geometry and arithmetic
status: proved
checked: Codex · Checked coefficient cancellation and proved sharpness for general polynomial multipliers by a geometric sum.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Commuting-Division-Coefficient-Forms-and-the-Artinian-Eisenbud-Green-Harris-Conjecture-September-23-2026/paper.pdf §7.2–7.3, index test and truncation lemma
found: 2026-12-27
---

## Statement

PROVED · Let $D$ be a smooth complete intersection of $s$ hypersurfaces of degree $b\ge2$ in complex projective space of dimension $h+s$. Put $u=1-[\mathcal O_D(-1)]$. Let $e_0,e_1$ be positive integers, $q_j\in e_1\mathbb Z$ for $0\le j\le h$. Suppose
$$
\sum_{j=0}^h q_j\chi(D,u^j\otimes\mathcal O_D(l))\in e_0 e_1\mathbb Z
$$
for every sufficiently large $l$. If $h\ge v_p(e_0)s(p^{v_p(b)}-1)$ for each prime $p\mid e_0$, then $e_0 e_1\mid q_0$. The paper has all integer twists. CHECKED · The eventual version suffices.

More generally, for $A,Q\in\mathbb Z[x]$ and prime $p$, assume $A\bmod p$ has finite order $\nu$ at zero. If $AQ=0\bmod(p^v,x^{h+1})$ with $v\ge1$ and $h\ge v\nu$, then $p^v\mid Q(0)$.

## Why it works

PROVED · With $Q(x)=\sum(q_j/e_1)x^j$, the generating series divided by $e_1$ agrees up to an integral polynomial with
$$
Q(1-t)(1-t^b)^s/(1-t)^{h+s+1}.
$$
The factor $1-t$ takes a backward difference. Discard finitely many initial coefficients, clear denominators before substituting $t=1-x$, then cancel $x^s$ by shifting the truncation. Thus $A Q=0\bmod(e_0,x^{h+1})$, with $A=((1-(1-x)^b)/x)^s$. Frobenius gives order $s(p^{v_p(b)}-1)$ modulo $p$. In the general lemma, divide out $x^\nu$ and a unit modulo $p$. Coefficients of $Q$ through $h-\nu$ are multiples of $p$. Truncate there, divide by $p$, and iterate with one fewer power of $p$.

CHECKED · For $\nu>0$ the general threshold is sharp. Set $A=x^\nu+p$ and $Q=\sum_{i=0}^{v-1}(-p)^{v-1-i}x^{i\nu}$. The product is $x^{v\nu}-(-p)^v$. At $h=v\nu-1$ it vanishes in the required quotient while $Q(0)$ has valuation $v-1$.

## Limits

Divisibility of **every** $q_j$ by $e_1$ is essential for this division step. The source gets it from integral topological $K$-theory on $\mathbb P^h$ after equivariant pullback to a free quotient. A nonequivariant homotopy compares that pullback with a linear section. A Koszul difference preserves the separate twist divisibility. I checked the arithmetic, not all topological pushforwards. Sharpness for arbitrary $A$ need not imply sharpness for this specific $A$.

## Tried on

- Division criterion (2026-12-27) — PROVED application to each finite right module over the new central simple algebra of degree $e_0e_1$. Its reduced rank (dimension over the center divided by the degree) is $\pm q_0$. A proper nonzero right ideal would violate the conclusion. Crucially $h$ can be chosen before the new group order $e_1$ is known.
- Yang–Mills (2026-12-27) — ARGUED, no use seen. Real Boltzmann weights have no integral modulus, and divisibility would not give smallness.
