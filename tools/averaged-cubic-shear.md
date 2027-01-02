---
name: Smoothing a cubic inside a complete coefficient average
does: Replace a singular leading form by a smooth one in doubled complete exponential sums without changing their values.
use_when: Adding a multiple of a lower equation would change the prescribed level sets but coefficient pairs are fully averaged after differencing.
kind: algebraic
field: Analytic number theory
status: proved
checked: Codex checked the base-locus avoidance, integral choice and primitive-residue bijection.
source: https://arxiv.org/pdf/2612.37568v1 §3, Lemma 3.6, p. 10 and §6, pp. 17–18
found: 2026-12-31
---

## Statement

PROVED. Let $C,Q\in\mathbb Z[x_1,\dots,x_n]$ have degrees three and two, homogeneous, with smooth complete intersection of dimension $n-3$ in characteristic zero, $n\ge3$. Write $z=(x,y)$ and $F_3=C(x)-C(y), F_2=Q(x)-Q(y)$. There is an integral linear form $L(z)$ such that $F_3+LF_2$ is projectively nonsingular over $\overline{\mathbb Q}$. For every modulus $r\ge1$, frequency $u\in\mathbb Z^{2n}$ and $e_r(t)=\exp(2\pi i t/r)$,
$$\sum_{z\bmod r}\ \sum_{\gcd(a_3,a_2,r)=1}^{a_3,a_2\bmod r}
 e_r(a_3F_3(z)+a_2F_2(z)-u\cdot z)$$
is unchanged by this replacement.

## Why it works

CITED Bertini gives smoothness off the base locus for the linear system spanned by $F_3,z_jF_2$. At smooth base points the gradients are independent. At the finitely many remaining points (Lemma 3.3), simultaneous vanishing of both gradients would contradict smoothness of the original intersection by Euler. With the $F_3$ coefficient normalized to one this excludes only finitely many proper affine conditions there. Integral coefficient vectors are Zariski dense.

CHECKED. For each fixed $z$ separately, adding $a_3L(z)$ to $a_2$ has an inverse modulo $r$ and preserves the ideal generated with $a_3,r$. The linear Fourier term stays fixed. This is why the complete average admits the change even when individual level sets cannot.

## Limits

An external phase involving $a_2$ or a restriction on $a_2$ must also be transported. Smoothness over characteristic zero does not ensure good reduction at every prime. I did not audit the later cubefull estimates or the paper's optimization code.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, failed for a direct character substitution. Nonuniform Wilson coefficients change under the proposed reindexing.
- Hasse principle for systems of mixed degrees (2026-12-31). ARGUED, open extension. Test whether the averaged coefficients are closed under the triangular substitution and whether all singular base points can be avoided at once.
