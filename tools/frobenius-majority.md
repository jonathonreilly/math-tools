---
name: Majority prediction through the intersection field
does: Convert a Fourier bound on a prime predicate into a lower bound on the degree needed to predict it.
use_when: A predicate is abelian but the proposed predicting field can have an arbitrary Galois group.
kind: bound
field: Algebraic number theory
status: proved
checked: Coset majority, normalization and character sum losses by hand (Codex)
source: https://hexagonmath.org/2612.08051v1 §§1–2, Lemma 2.1 and Theorem 2.2, pp. 2–4
found: 2026-12-26
---

## Statement

PROVED. For a finite abelian Galois extension $K/\mathbb Q$, $G=\mathrm{Gal}(K/\mathbb Q)$ and sign $f:G\to\{\pm1\}$, predict $f(\mathrm{Frob}_p)$ by any union of conjugacy classes in a finite Galois $L/\mathbb Q$, omitting ramified primes. Write $H=\mathrm{Gal}(K/(K\cap L))$. The optimal density of correct answers is
\[
 \tfrac12+\tfrac12\mathbb E_{g\in G}|\mathbb E_{h\in H} f(gh)|.
\]
If the advantage is at least $\delta>0$, then $4\delta^2\le\sum_{\chi|_H=1}|\widehat f(\chi)|^2$ with uniform probability Fourier normalization.

For $K=\mathbb Q(\zeta_{2q})$, $q\ge2$, let $e$ be $+1$ below $q$ and $-1$ above it on least positive unit representatives modulo $2q$. For $f(g)=\pm e(\alpha g^{-1})$ with $\alpha$ a unit, $[K\cap L:\mathbb Q]\gg_\epsilon\delta^2 q^{1-\epsilon}$ for every $\epsilon>0$.

## Why it works

CITED Chebotarev. CHECKED. In the compositum the two restrictions are uniform subject to agreement on the intersection. Every possible observation fixes a coset. Its majority is a class function because the quotient is abelian. Averaging keeps exactly the quotient characters. Apply Cauchy–Schwarz then Parseval.

PROVED. Even characters cancel in opposite pairs. For an odd character induced from conductor $m\mid 2q$, inclusion–exclusion removes the other prime divisors at cost $2^{\omega(2q)}$. Completing the primitive interval sum costs $O(\sqrt m(1+\log m))$. Division by $\phi(2q)$ gives $O_\epsilon(q^{-1/2+\epsilon})$ uniformly. Sum over the intersection degree and shrink $\epsilon$.

## Limits

Advantage here is over a fair coin. For an unbalanced predicate the constant coefficient participates. The paper's separate sharp $5/6$ result involves a finite enumeration that I did not replay.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. A continuous family of nonabelian transfer kernels is missing the uniform finite fibre law and the flat Fourier estimate.
- Chebotarev descriptions of supercongruences (2026-12-26) — ARGUED. Test parity and the largest Fourier coefficient before searching for small detecting fields.
