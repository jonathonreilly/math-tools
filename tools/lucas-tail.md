---
name: Tail divisibility for Lucas sequences
does: Convert a gcd constraint on indices into ideal membership even for noncoprime recurrence coefficients.
use_when: A second-order recurrence controls which matrix powers clear denominators.
kind: algebraic
field: Algebraic number theory
status: proved
checked: CHECKED by Codex by the local argument and a sharpness example
source: https://arxiv.org/pdf/2612.41322 · §2 Theorem 2.1, pp. 4–5 and §3 Theorem 3.1
found: 2026-12-26
---

## Statement

**PROVED.** Over the ring of integers $R$ of any number field take $P,Q\in R$, $U_0=0,U_1=1,U_{j+2}=PU_{j+1}-QU_j$. For any nonempty finite list of positive indices $s_i$ and positive $n\ge\max s_i$ divisible by $\gcd_i s_i$,
$$U_n\in\sum_i R U_{s_i}.$$
Include the indices of zero terms. For a two by two matrix $A$ over the field with integral trace $P$ and determinant $Q$, integrality of every $A^{s_i}$ thus implies integrality of $A^n$.

## Why it works

**CHECKED.** Above each prime in a splitting field order the two integral roots so that $\lambda$ has smaller or equal valuation. Put $z=\mu/\lambda$ in the local ring and $G_j=1+\cdots+z^{j-1}$ (with $G_1=1$). Then $U_j=\lambda^{j-1}G_j$ even for a repeated root. The equality $G_{a+b}-z^bG_a=G_b$ preserves the two-generator ideal in each Euclidean subtraction. Thus the $G_{s_i}$ generate $G_{\gcd s_i}$, a divisor of $G_n$. Restoring the power $\lambda^{n-1}$ leaves only nonnegative exponents $n-s_i$. Valuations descend by the common ramification factor. Two zero roots give $U_j=0$ for $j>1$. Cayley–Hamilton gives $A^j=U_j A-Q U_{j-1}I$, so one need only clear $U_j A$.

## Limits

**CHECKED.** For $P=Q=3$, $U_2=3,U_3=6$ cannot generate $U_1=1$. The lower bound on the target index matters. No analogous assertion for arbitrary higher order follows. I did not check the whole semigroup classification.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. Even an exact two-root transfer recurrence would only give divisibility, with no control of the real ratio of the roots.
