---
name: Transporting weak sign biases through a contraction
does: Turn independent biased signs into approximately independent output signs with prescribed linearly mixed means.
use_when: A linear mixture of many weak measurements has the right signal but introduces correlated noise.
kind: construction
field: Probability
status: proved
checked: Codex derived an energy-dependent error with explicit clipping cost by hand
source: Note 000064 [Definition 8.3, Lemmas 13.2 and 13.7, pp. 12, 28–30](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000064-key-agreement-from-planted-clique/key-agreement-from-planted-clique.pdf)
found: 2026-12-22
---

## Statement

**PROVED** in the note with sign-coherent rows and an asymptotic error. **CHECKED** with an energy cost that also allows sign changes. Let $L:\mathbb R^n\to\mathbb R^d$ have operator norm at most one. Let $X_1,\ldots,X_R$ be vectors of independent signs, independent also across columns, with unknown means $\mu_j$. Write $u=\sum_j\mu_j/\sqrt R$, $b=\sqrt n+\sqrt d$. Assume $\nu>0$ and $\|Lu\|_\infty\le\nu/2$. For an integer $M\ge4b^2R$ the following randomized map has output within
$$\frac{4b^3}{\sqrt R}+\frac2R\sum_j\|\mu_j\|_2^2+\frac{4d}{\nu^2}e^{-\nu^2/16}$$
in total variation of independent signs of means $Lu/\nu$.

1. Take $Q=(I-LL^t)^{1/2}$. With independent fresh fair sign vectors $\epsilon_j$ in dimension $d$ form $V=R^{-1/2}\sum_j(LX_j+Q\epsilon_j)$.
2. Given $V$, draw $M$ independent signs per coordinate with mean $V_i/\sqrt M$. Let $T_i$ be their sum divided by $\sqrt M$.
3. Draw conditionally independent signs with means $\operatorname{clip}_{[-1,1]}(T_i/\nu)$.

## Why it works

**CHECKED.** Compare each summand with $L\mu_j+\epsilon'_j$ using fresh independent fair signs. Both have norm at most $b$ and equal means. Their second-moment difference is $-L\operatorname{diag}(\mu_j^2)L^t$, of Frobenius norm at most $\|\mu_j\|_2^2$. The [sign smoothing estimate](sign-smoothing.md) after step 2 gives the first two terms. Step 3 cannot enlarge TV.

In the comparison law the coordinates are independent. The fluctuation of $V_i$ around $(Lu)_i$ and the conditional fluctuation of $T_i$ around $V_i$ each have moment generating function bounded by $e^{t^2/2}$ by Hoeffding. Therefore $\Pr(|T_i|>\nu+s)\le2e^{-(\nu/2+s)^2/4}$ for $s\ge0$. Integrating this tail gives mean clipping error at most $8e^{-\nu^2/16}/\nu^2$. Each sign costs half this in TV. Sum over coordinates.

## Limits

A contraction is needed to make the covariance complement positive. The common energy budget is essential for this proof. On sign-coherent rows with $\|u\|_\infty\le1$ the energy is at most $n\sqrt R$. The output weakens the signal by $\nu$. No implementation-size or formal proof check.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, untested.** A map of weak gauge-invariant reports on a slice could be tested after conditioning on the field. Measure the energy term and the number of reported modes first. A growing required $\nu$ may erase the very modes one wants to detect. Conditional independence of the artificial reports says nothing by itself about the field or the full trace.
