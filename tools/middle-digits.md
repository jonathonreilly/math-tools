---
name: Splitting a middle coefficient by Hasse derivatives
does: Turn an evaluation of the high exponent digits into a second middle coefficient with a bounded evaluation cost.
use_when: A long polynomial functional must be processed recursively over a finite field of characteristic two.
kind: algebraic
field: Algebraic complexity
status: proved
checked: CHECKED by Codex by expanding one monomial and auditing the field-size requirement.
source: [121 · first two lemmas](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000121-perfect-encodings-beyond-log-depth/tex/sums.tex#L6-L30) [121 · recursive application](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000121-perfect-encodings-beyond-log-depth/tex/scales.tex#L17-L25)
found: 2026-12-22
---

## Statement

**PROVED · one doubling step, with the field size written in terms of the smaller base.** Let $1\le m\le b$ be powers of two. Take a finite field $K$ of characteristic two with $|K|\ge mb^2$. Let $\mathcal F_c$ denote the homogeneous polynomials in $m$ variables of degree $m(c-1)$, and $M_c$ the coefficient of $(t_1\cdots t_m)^{c-1}$. For $H=\sum h_e t^e\in\mathcal F_{b^2}$ put
$$
H^\uparrow=\sum_{e\ge0} h_{be+(b-1)\mathbf1}t^e,\qquad
D_wH=[z^{bm(b-1)}]H(t+zw).
$$
Both are in $\mathcal F_b$, $M_bH^\uparrow=M_{b^2}H$, and $M_bD_wH=H^\uparrow(w_1^b,\ldots,w_m^b)$. Thus any sum of $L$ weighted evaluations of $H^\uparrow$ equals the middle coefficient of a sum of $L$ weighted $D_wH$. Evaluating that sum at one point uses at most $Lmb^2$ evaluations of $H$.

**PROVED** initial conversion. For polynomials $g$ of individual degree below $c$ and a linear functional $\phi$, take the degree $m(c-1)$ part of $g\sum_e\phi(t^e)t^{(c-1)\mathbf1-e}$, over $0\le e_i<c$. Its middle coefficient is $\phi(g)$. With $|K|\ge 2mc$ each value needs at most $2mc$ evaluations of $g$ on a line.

## Why it works

**CHECKED.** To retain $t_i^{b-1}$, the binomial coefficient must be odd. In characteristic two $(1+z)^r$ factors over the one bits of $r$, so this happens precisely when all low $\log_2 b$ bits are set. The surviving powers of $w$ are multiples of $b$. Frobenius is bijective, so all desired points are available. The degree in $z$ for the derivative step is at most $m(b^2-1)$, small enough for interpolation at $mb^2$ points. In a binary recursion the number of required points changes from $L$ to at most $b^3L^2$ when $b$ is squared.

## Limits

The source's splitting lemma states the field bound in terms of its **final** base. At the doubling step this means $|K|\ge mb^2$ in the smaller-base notation here. No stronger condition on that lemma is needed. Characteristic two and surjectivity of the power map are essential as written. The count is per branch. A separate estimate must cover the number of branches. I did not verify the full encoding theorem.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed for real weights.** Already $\binom21=2$ survives over the reals. A finite characteristic calculation might test a parity identity for center constraints, but it gives no upper bound on a positive partition sum.
- **ARGUED · polynomial identity testing.** A possible fit for structured circuits over small characteristic if the recursively reached points admit a small common hitting set. The stated cost per branch alone does not derandomize the test.
