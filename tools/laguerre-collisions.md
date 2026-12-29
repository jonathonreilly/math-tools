---
name: A Laguerre lower bound with nonnegative collision corrections
does: Convert overlap decompositions of the lower moments into a high moment floor and bound concentration of the excess.
use_when: Cancelling common entries leaves disjoint collision counts with binomial multiplicities.
kind: bound
field: Additive combinatorics and moment problems
status: proved
checked: CHECKED coefficient signs, propagation of errors and tail comparison by hand. No unconditional arithmetic estimates or numerical tables assumed.
source: https://github.com/pxawtyy/math/blob/8cfa7f518609080d224b51427bc765d32bd3c69a/Erdos28/papers/paper7/paper7.pdf §2.1 pp. 6–8 and https://github.com/pxawtyy/math/blob/8cfa7f518609080d224b51427bc765d32bd3c69a/Erdos28/papers/paper9/paper9.pdf Lemma 3.1 pp. 7–8 and https://github.com/pxawtyy/math/blob/8cfa7f518609080d224b51427bc765d32bd3c69a/Erdos28/papers/paper12/paper12.pdf Theorem 4.1 p. 13
found: 2026-12-28
---

## Statement

PROVED (moment step). Let $h\ge3$, $Z\ge0$ on a finite measure space with finite $h$th moment, and suppose for $0\le j<h$
\[
\int Z^j=j!\sum_{r=0}^j\binom jr u_r+e_j,\quad u_r\ge0,\quad u_0=1.
\]
With $s=\lfloor h/2\rfloor,\ \epsilon=h-2s$ take $D(z)=(s!)^2 z^\epsilon L_s^{(\epsilon)}(z)^2=\sum_{j=0}^h c_jz^j$ using $L_s^{(\epsilon)}=\sum_{i=0}^s(-1)^i\binom{s+\epsilon}{s-i}z^i/i!$. Write $W_r=-\sum_{j=r}^{h-1}c_j j!\binom jr$. Then
\[
\int Z^h=\int D(Z)+\sum_{r<h}W_ru_r-\sum_{j<h}c_j e_j,\quad W_0=h!(1-\binom hs^{-1}),\quad
W_r\ge\frac{h^2-\epsilon}{2h^2}h!\binom hr .
\]
For $T$ above the largest root, a set of measure $\alpha$ carries at most $\alpha T^h+T^h\int D(Z)/D(T)$ of the $h$th moment.

## Why it works

CHECKED. Substitute the moment expansion and use monicity. To verify the signs, $h!\binom hr-W_r$ divided by $(s!)^2(s+1)^\epsilon$ equals
$\sum_{i=0}^s\binom si\binom{s+\epsilon}i\binom{h-2i}{r-2i}$ (out-of-range terms zero).
Indeed generate the full coefficients with $\int_0^\infty D((1+t)x)e^{-x}dx$ and extract $t^r$. For even degree expand the dilated Laguerre polynomial in the ordinary orthogonal basis with coefficients $\binom si(-t)^i(1+t)^{s-i}$ on $L_{s-i}$. For odd degree replace $\binom si$ by $\binom{s+1}i$, use weight $xe^{-x}$ and squared norms $s-i+1$, with an extra factor $1+t$. The last binomial divided by $\binom hr$ is at most $1-2i/h$. Under the normalized first two binomials the mean of $i$ is $s(s+\epsilon)/h$ by drawing a uniform subset. This gives the bound. Above the top root, $D(z)/z^h$ increases as a product of squared factors $1-r_i/z$ since the Laguerre roots are positive (CITED). Split at $T$.

## Limits

ARGUED. Use Parseval for a normalized squared Fourier amplitude. For distinct entries two equal-sum tuples cancel to disjoint sets of size $r$, leaving a common $(j-r)$-set. The latter supplies the binomial factor after normalization. Track repetitions, the removed constant frequency and polar arcs in $e_j$. In particular a bound on moments multiplied by a scale-dependent mean cannot simply be divided by that mean if it tends to zero. The tool assumes the displayed lower moments, with errors retained.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Untested diagnostic. Look for these moment relations in smeared character amplitudes after deleting the vacuum. Reject if a disjoint coefficient is negative or a lower moment error times its factorial coefficient is large. A lower moment floor by itself has the wrong direction for trace purity.
- Erdős–Turán and finite Ruzsa numbers (2026-12-28) · PROVED moment step. The slack limits how much high moment can concentrate on a thin spectral set.
