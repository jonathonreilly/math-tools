---
name: Repeated labels from a moving bilinear phase
does: Force exact collisions among grid labels from a dense approximate edge relation.
use_when: A single frequency per shift is known only through a displacement times a frequency difference.
kind: counting
field: Additive combinatorics
status: proved
checked: CHECKED by Codex by eliminating the long gap error and deriving the collision exponent
source: https://hexagonmath.org/2612.09480v1 §6 Lemmas 6.1–6.4 pp. 9–10, application §7 pp. 11–12
found: 2026-12-29
---

## Statement

PROVED. Let \(X=MN\to\infty,\ X^{0.3}\le M\le N,\ 4000X<p<8000X\) prime, \(X^{-0.001}\le\rho=o(1)\). On two sets of integers in \([1,4M]\) give labels f,g in \(p^{-1}\mathbb Z/\mathbb Z\). If at least \(\rho M^2\) distinct edges satisfy
\[
 \|(s-r)(g(s)-f(r))-b\|_{\mathbb R/\mathbb Z}\le C_0/N
\]
for one b and fixed \(C_0\), then at least \(\rho^{15}M^2X^{-o(1)}\) ordered pairs of distinct right vertices have equal labels.

## Why it works

In a dense left block of length \(\rho^4 M\) count triples with a consecutive short gap \(t\ll1/\rho\) and a long gap \(\rho^5M\ll|l|\ll\rho^4M\) from the same base. The sum of squared surviving right degrees divided by \(O((\rho^4 M)^2/\rho)\) possible triples gives a common neighborhood of size \(\gg\rho^3M\). Subtraction gives \(tg=P_1+e_1,lg=P_2+e_2\) mod one with affine P and errors \(O(1/N)\). The near-integer affine function \(lP_1-tP_2\) admits one real affine remainder on the neighborhood: rationally approximate the slope with denominator \(O(\rho^{-3})\), putting the inputs in one residue class since \(|l|/N=o(\rho^3)\). Subtract that remainder divided by l from \(P_1\), leaving error \(O(t/(|l|N))\).

Substitution back gives a quadratic near-integer constraint of tolerance \(E\ll\rho^{-6}/N\). Lemma 6.3 bounds the number of labels by \(M^{o(1)}d^{-1}(t+pE/M)\) at density \(d\asymp\rho^3\). It uses repeated short and long differences to pin the quadratic coefficient, then counts rational root classes and bounds the remaining slope on each long sublevel interval. Here \(E=o(d^7), d^3M\to\infty\). At most \(X^{o(1)}\rho^{-9}\) labels remain. Squaring the neighborhood size and dividing by this number gives exponent 15, and the diagonal is negligible.

## Limits

The precision gain uses the same b and the same left triple across the neighborhood. Distinct real labels with no grid may differ infinitesimally. I did not check all prime-power cases in Lemma 6.3 or the CITED amplification for the final prime theorem.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen. A continuous holonomy spectrum has no fixed grid forcing exact repetitions.
- Elliott–Halberstam conjecture (2026-12-29) — untested beyond the source. A moving-frequency reduction would have to survive averaging over varying residue classes and larger moduli.
