---
name: Dyadic tail absorption with an unknown interior norm
does: Upgrades a decaying bounded profile to square integrability despite an uncontrolled interior mass in its tail estimate.
use_when: An exterior supremum recurs at half the radius with small coefficient and a square-integrable forcing weight.
kind: decay-and-gaps
field: Spectral theory
status: proved
checked: CHECKED by Codex with a direct tail absorption removing Grönwall
source: https://arxiv.org/pdf/2612.41256#page=10 (§3, proof of Theorem 3.1, (3.7) and steps 2–3, pp. 10–12)
found: 2026-12-26
---

## Statement

**PROVED in the source for its eigenfunction, CHECKED here in abstract form.** Let $f$ be bounded measurable on $\mathbb R$, $M(R)=\operatorname{ess\,sup}_{|x|>R}|f(x)|$, $F(R)=\|f\|_{L^2(-R,R)}$. Suppose for almost every sufficiently large $R$,
$$M(R)\le aM(R/2)+b(R)F(R/2),\quad 0\le a<1/\sqrt2,\quad b\ge0,\quad b\in L^2(R_0,\infty).$$
Then $M$ is square integrable at infinity, $f\in L^2$ and $M(R)=o(R^{-1/2})$.

## Why it works

**CHECKED.** Choose $A$ so $\sqrt2(a+\|b\|_{2,(A,\infty)})<1$. On $[A,L]$ write $X=\|M\|_2$ on that interval. The first term costs at most $\sqrt2 a(X+\|M\|_{2,(A/2,A)})$. Also $F(R/2)\le F(A)+\sqrt2 X$ by tail domination almost everywhere. Absorb the two multiples of $X$ uniformly in $L$. Integrate $M^2$ on $[R/2,R]$ for the little-oh.

**PROVED.** In the paper the negative-frequency resolvent at positive energy cancels the projected source after a unit-modulus gauge change. Splitting the convolution at $R/2$ gives a small multiple of $M(R/2)$ and a weight proportional to $R^{-1}+\int_{|y|>R}|q(y)|/|y|\,dy$. The integral is in $L^2$ for $q\in L^2$ by scaling and Minkowski.

## Limits

At equality take $f(x)=\min(1,|x|^{-1/2})$, with $f(0)=1$. Then $b=0$ works for $R\ge2$ and the conclusion fails. Resolvent constants in the paper deteriorate at zero energy.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed as a gap criterion. Even a uniform algebraic tail can coexist with spectral mass arbitrarily near zero. An exponentially weighted recurrence would require new input.
