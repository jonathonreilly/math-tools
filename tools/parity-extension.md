---
name: Asymmetric extension of a parity annihilator
does: Lift a vector and a coefficient functional together so all even powers vanish against the functional while the first odd pairing survives.
use_when: Finite polynomial models sit isometrically inside larger ones but extending a dual vector by zero destroys an exact symmetry.
kind: construction
field: Operator theory
status: proved
checked: Codex checked exponent windows, restriction, parity and convergence under the stated norm bounds. No full audit of the constructed operator.
source: https://arxiv.org/pdf/2612.37462v1 §4, Lemmas 4.1–4.2 and Proposition 4.3, PDF pp. 24–28
found: 2026-12-29
---

## Statement

PROVED · Use even \(d\ge32\), \(a=(2d)^d,\ m=a^{4d},\ q=2md,\ w=mz^d,\ \chi=(m/a)z^{d-1}\). Take polynomials \(f,G\) of degree below \(d\) vanishing at zero with even product. Let \(\lambda_G(v)=[z^{d-1}]Gv\) on this degree space. Define
\[
\theta=(1-\chi)/2+w^m,\quad \Pi=\sum_{l=0}^{d-1}\chi^{-2l},\qquad
f'=\theta f,\quad G'=m^{1-2m}w^{m-1}\theta(-z)\Pi G .
\]
Then \(f',G'\) are polynomials of degree below \(q\), vanish at zero and have even product. With the new coefficient index \(q-1\), \(\lambda_{G'}\) restricts to \(\lambda_G\) and \([z^{q-2}]G'f'=[z^{d-2}]Gf\).

PROVED · Iterate \(d\gets q\) inside nested polynomial Hilbert spaces with bounded multiplication \(T\) by \(z\) on the completion. Assume the new vector projects to the old and vector and dual increments (extend functionals by zero on orthogonal complements) are each bounded by \(\epsilon_n\) times the respective old norm, \(\sum\epsilon_n^2<\infty\). Then the limits \(F,\lambda\) satisfy \(\lambda(T^{2j}F)=0\) for all \(j\ge0\), \(\lambda(TF)=[z^{d-2}]Gf\) from the initial pair. A nonzero last number gives a nonzero proper closed \(T^2\)-invariant span.

## Why it works

CHECKED · The smallest exponent in \(w^{m-1}\Pi\) is \((m-1)d-2(d-1)^2>0\). The reflected factors multiply to \(((1+2w^m)^2-\chi^2)/4\). After multiplication by \(w^{m-1}\Pi Gf\), only the middle \(w^m\) term can reach \(q-2\). The next Laurent correction would demand degree \(3d-4>2d-2\) of \(Gf\). For restriction, only \(w^m\) in \(\theta(-z)\) and \(l=0\) contribute to \(q-1\). Orthogonal increments bound norm growth by \(\prod_n(1+\epsilon_n^2)^{1/2}\) and give Cauchy tails. The new \(f'\) has degree at most \(q/2+d-1\), leaving room for every fixed power eventually.

## Limits

PROVED · The source supplies the estimated increments in its special product basis. I did not independently verify the full change-of-basis bounds or transitivity. The parity identity alone does not imply transitivity of \(T\).

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — Direct transfer fails. A bounded positive self-adjoint transfer \(T\) is a norm limit of polynomials in \(T^2\) by approximation of the square root. The contrasting odd pairing is then impossible.
- ARGUED · Halmos's powers question (2026-12-29) — this is the square half of the paper's proposed counterexample. For other powers test a root-of-unity product and the corresponding coefficient windows.
