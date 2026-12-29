---
name: Bernoulli correction of exceptional characters
does: Mix within quotient fibers by reserving a few independent half-probability factors for the exceptional Fourier modes.
use_when: Most characters already contract, some must survive, and a short list resists the bulk law.
kind: comparison
field: Analytic number theory
status: proved
checked: Conditioning penalty and fiber normalization by Codex
source: https://hexagonmath.org/2612.07770v1 §4, correction lemma and Equidistribution
found: 2026-12-26
---

## Statement

PROVED finite-group step, abstracted from the proof. Let $H$ be finite abelian, $\pi:H\to Q$ a surjective homomorphism, $X$ an $H$-valued random variable. Outside the characters factoring through $\pi$, assume the sum of $|\mathbb E\chi(X)|$ over all but at most $K$ exceptional characters is at most $a$. Suppose iid candidates $q_j\in H$, $1\le j\le k$, have probability at least $b>0$ of forming an admissible tuple and for each exceptional character
$$\mathbb E|(1+\chi(q_j))/2|^2\le u.$$
There is a fixed admissible tuple such that, with independent fair bits independent of $X$ and $Y=X\prod_j q_j^{B_j}$,
$$\left|\Pr(Y=g)-\frac{|Q|}{|H|}\Pr(\pi Y=\pi g)\right|\le\frac{a+Ku^{k/2}/b}{|H|}$$
simultaneously for all $g$.

## Why it works

The added multiplier of each character is the product of the half-sums. CHECKED. Independence and Cauchy–Schwarz give expected exceptional absolute sum at most $Ku^{k/2}$, even ignoring $X$. Restricting to admissible tuples costs at most $1/b$. All other factors have modulus at most one. Fourier inversion over the surviving characters gives exactly the quotient term. For independent bulk inclusions of probability $r$ the modulus is at most $\exp[-r(1-r)\sum_x(1-\Re\chi(x))]$ where $x$ runs over candidate factors.

## Limits

The quotient distribution is that of the corrected variable. It need not be uniform. The prime application uses GRH for the character estimates and supply arguments that were not checked. The finite lemma needs neither GRH nor primality.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as a diagnostic for averaging electric twists. Test the neutral character first. It has multiplier one under every center average, so even perfect cancellation elsewhere leaves the neutral trace untouched. No direct route to the requested bound.
