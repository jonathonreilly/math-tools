---
name: Remove controlled tightness with one stopping radius
does: Upgrade a stopped error estimate to full-time convergence using only a deterministic skeleton bound.
use_when: The noisy controlled paths lack a global moment bound but the noise can be solved separately until first exit.
kind: concentration
field: Stochastic evolution equations
status: proved
checked: Codex derived the tail inequality and checked the initial-time and equality cases by hand.
source: https://arxiv.org/pdf/2612.41178v1, §5, pp. 26–29, proof of Theorem 5.1, (5.2)–(5.10)
found: 2026-12-26
---

## Statement

PROVED in the proof of Theorem 5.1. The following is its abstract comparison step. On \([0,T]\) take random paths \(X,u\) with common initial data and measurable restriction norms \(E_t,M_t\), nondecreasing in \(t\). Suppose \(E_t(X)\) is continuous, adapted and starts at most at \(N\), \(E_T(u)\le N\) almost surely, and \(E_t(v)\le c M_t(v)\) for zero-initial differences, \(0<c<\infty\) independent of \(0<t\le T\). Fix \(n>N\), let \(\tau\) be first hitting of \(E_t(X)\ge n\), capped at \(T\). Assume \(X-u=w+z\) through \(\tau\), with
\[
 M_T(w)^p\le A M_T(z)^p e^{B},\qquad \mathbb E M_T(z)^p\le L^p\varepsilon^{p/2}
\]
for \(p\ge1,\ A,L,B\ge0\) uniform over the controls at this one radius. For \(\eta>0\),
\[
\Pr(M_T(X-u)>\eta)\le
\left(\frac{(1+(Ae^B)^{1/p})L\sqrt\varepsilon}
{\min(\eta,(n-N)/c)}\right)^p .
\]
The same convergence in probability holds if one knows only \(M_T(z)\to0\) in probability.

## Why it works

CHECKED on exit, even at \(T\), the triangle inequality forces \(cM_\tau(X-u)\ge n-N\). Otherwise \(\tau=T\). Thus the bad event forces a single weak inequality for \(M_T(z)\), and Markov gives the display. In the paper \(z\) solves a stochastic equation with fixed principal operator and the noise integrand switched off after exit. Subtract it, solve along \(u\) pathwise, absorb a small multiple of the error, and use Gronwall with integrated coefficient at most \(T^{1+\kappa}/(1+\kappa)+2n^p\) before the constant multiplier (5.9).

## Limits

The display extracts a bound from the argument. It assumes the two estimates and does not assert the full large deviation theorem. I did not verify weighted maximal regularity, the weak convergence criterion or the uniform subcritical extension. An embedding constant blowing up on short intervals breaks the exit step.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, untested for stochastic quantization. Look first for a cutoff-independent deterministic bound in an invariant norm and a stopped noise estimate there. If either grows with the cutoff, or the dynamics gives only a simulation-time bound, there is no physical gap estimate.
