---
name: Short labels for an arbitrary real root
does: Single out a prescribed distinct real root with one integer polynomial sign and a logarithmic-length label.
use_when: A derivative sign string is too long and the desired root may be multiple.
kind: algebraic
field: Real algebraic geometry
status: proved
checked: Codex checked the collision count, sign margin and the need for squarefreeness in the determinant test.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Existential-universal-real-sentences-in-the-counting-hierarchy-October-4-2026/etr-counting-hierarchy.pdf §4, short root labels, §5, one root and one determinant sign
found: 2026-12-26
---

## Statement

PROVED. Let $0\ne P,b_0\in\mathbb Z[t]$ have degrees at most $d\ge2$ and coefficient 1-norms at most $2^b$, $b\ge1$ integral (also allow $b_0=0$). For every real root $\alpha$ with $b_0(\alpha)>0$ there is a label of $O(\log d)$ bits giving a polynomial $L$ with $L(\alpha)\ge1/2$ and $L\le-1/2$ at all other distinct real roots. Every allowed label gives $|L|\ge1/2$ at all real roots and selects only roots with $b_0>0$.

Set $W=2\max(16,d^3)^4$. Choose integers $3\le\mu\le W$, $0\le\gamma<\mu$, $|S|\le dW$, and $w_j=\gamma^j\bmod\mu$. Write $b_j=P^{(j)}$. Use
$$B_0=b+d^2+d(b+1),\quad B=d(bd+B_0)+bd+2,\quad s=16(1+dW),$$
$$C(z)=\prod_{i=-B}^B(2^{\max(i,0)}+2^{\max(-i,0)}z)^{2s},\quad
A(z)=\frac{C(z)-C(-z)}{C(z)+C(-z)}.$$
Multiply $1-4(\sum_{j=1}^d w_j A(b_j)-S)^2-4(A(b_0)-1)^2$ by the square of the product of the $d+1$ denominators to get $L$.

## Why it works

PROVED. Distinct roots have different derivative sign strings by descending from the constant highest derivative and using monotonicity between the two points. Choose a prime $\mu>d^3$ in range. Each difference string rules out at most $d$ values of $\gamma$ by polynomial evaluation. Fewer than $d^3$ are forbidden. Take $S$ the desired weighted sign sum.

For leading coefficient $a$ and $m=\deg P>0$, $a^{m-1}P(t/a)$ is monic integral. Multiplication by $a^d b_j(t/a)$ in its quotient has eigenvalues $a^d b_j(\alpha)$, bounded by $2^{bd+B_0}$ by the root bound. The product of nonzero eigenvalues is a nonzero integer up to sign. Thus nonzero test magnitudes lie in $[2^{-B},2^B]$. A dyadic value within a factor two makes the sign error at most $2\cdot3^{-2s}$. Zero stays zero. Each total error is at most $1/16$, and the denominators are at least one.

## Limits

CHECKED. A wrong integer sum or sign leaves a discrepancy at least $15/16$, while the correct pair costs at most $8/256$ in the test. For squarefree $P$ of degree $m>0$, existence of a positive root test is equivalent to a negative product of $-4mL(\alpha)+e$ over all complex roots for some label and $0\le e\le m$ integral. Conjugate pairs contribute squares and at most $m$ shifts are excluded by zeros. An even root multiplicity defeats this last test. The label is short, the polynomial may be enormous. I did not audit uniform circuit complexity.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A finite characteristic polynomial after truncation would still need a certified tail and a volume-uniform isolation argument. Even selecting the second eigenvalue leaves its multiplicity and the rest of the trace uncontrolled.
