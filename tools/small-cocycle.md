---
name: Amplify a small cocycle on a long word
does: A cutoff inverse prescribes an approximate word displacement from a vanishing generator displacement.
use_when: A word derivative is a sum of translated copies with little spectral mass near zero after normalization.
kind: construction
field: Operator algebras
status: conditional
checked: Codex verified the word derivative and spectral estimates. The free Poisson limit and nonlinear flow were not checked.
source: https://arxiv.org/html/2610.17090v1 §8.4.4 on family 287, Lemma 4.1
found: 2026-12-22
---

## Statement

**CITED** input and application, **CHECKED** conditional implication. In the free group on $a,x_2,x_3$ and possibly more generators, let $\lambda$ denote the left regular representation. Put $b_j=x_2^jx_3x_2^{-j}$, $p_j=(ab_1)\cdots(ab_j)$, $p_0=1$, $w_m=p_ma$, $T_m=\sum_{j=0}^m\lambda(p_j)$. Let $\mu_m$ be the spectral probability of $T_mT_m^*/m$ at $\delta_1$. For any $d>0$ there is a cocycle $b(gh)=b(g)+\lambda(g)b(h)$ zero on every generator except $a$, with
\[
 \|b(a)\|\le(dm)^{-1/2},\qquad
 \|b(w_m)-\delta_1\|^2=\mu_m([0,d)).
\]
If $\mu_m$ converges weakly to a probability with no atom at zero, one can make both errors arbitrarily small, also with finitely supported generator value at an arbitrarily small extra cost.

## Why it works

Freeness extends the assignment $b(a)=h$, with inverse values fixed by the cocycle rule. The occurrences of $a$ have prefixes $p_j$, so $b(w_m)=T_mh$. For $S=T_mT_m^*$ take $h=T_m^*g(S)\delta_1$ with $g(t)=1/t$ on $[dm,\infty)$ and zero elsewhere. Then $T_m h$ is the retained spectral projection of $\delta_1$ and $\|h\|^2=\int t g(t)^2\,d\mu_S(t)\le1/(dm)$ with $\mu_S$ the unscaled law. Choose $d$ small first, then $m$ large using the closed interval $[0,d]$. Finite-support approximation within $\epsilon/(m+1)$ perturbs the word value by at most $\epsilon$.

## Limits

Absence of an atom controls one spectral mass, not the inverse norm without a cutoff. The survey cites a free Poisson limit for this example. The infinitesimal statement does not give a trace-preserving flow or a limiting generation theorem.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, untested.** For a long holonomy perturbation form the sum of adjoint prefix transports acting on one Lie-algebra variation. Inspect its normalized small singular values on physically visible targets. Pure-gauge directions disappear on invariant observables and correlated prefixes need not have the free limit. Large word response alone gives no energy gain.
