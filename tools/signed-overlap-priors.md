---
name: Controlling a signed overlap by an inclusion recurrence
does: Separate a union event while keeping a fixed-sample likelihood Gram form small for unequal probabilities.
use_when: Low-order subset inclusion moments match and replacing a polynomial by an exponential inside a signed sum is invalid.
kind: bound
field: Statistical lower bounds
status: proved
checked: CHECKED by Codex · verified the Chebyshev normalization and recurrence including repeated indices
source: https://hexagonmath.org/2612.09595v1 · §§5–7, row hybrid, two priors and unequal sampling frequencies
found: 2026-12-29
---

## Statement

PROVED. Let \(L\ge1,\ j\ge800L^2\) be integers, \(v=400L^2/j\). There exist probability laws \(P,Q\) on subsets of a \(j\)-set with \(P(S\ne\varnothing)-Q(S\ne\varnothing)\ge7/16\). For \(u=P-Q,\ n\ge0\) integral and \(0\le c_a\le c\),
\[
 \sum_{S,T}u(S)u(T)(1+\sum_{a\in S\cap T}c_a)^n
 \le 4^{-L}\exp(j(2v)^2(e^{nc}-1)).
\]

## Why it works

Map \(\cos(i\pi/L)\) affinely onto \([\alpha,1]\), \(\alpha=1/(100L^2)\), in increasing order. Use half the Lagrange weights for evaluation at zero. CHECKED. They sum to \(1/2\), kill powers 1 through \(L\), and their absolute sum is \(T_L((1+\alpha)/(1-\alpha))/2<1\) by alternating signs and the hyperbolic cosine formula. Mix independent subset inclusions at rates \(v\) times these nodes, positive and negative weights separately, filling both laws with empty sets. Each rate is at least \(4/j\). Hence the gap is at least \(1/2-e^{-4}\), and \(2^L|\sum_{S\supset U}u(S)|\le(2v)^{|U|}\).

Restrict the displayed Gram sum of degree \(i\) to \(U\subseteq S\cap T\), obtaining \(F_i(U)\). At zero degree it is a square. Iterate \(F_{i+1}(U)=F_i(U)+\sum_a c_a F_i(U\cup\{a\})\). Compare termwise to independent inclusions at rate \(2v\) and common cost \(c\). Only now use the exponential and binomial overlap.

## Limits

The exponent must stay small relative to \(L\). In the paper one binary reward row with advantage \(M\) gives \(c_a=4M^2p_a\) from the joint logging masses. I did not check the entire minimax argument.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct application. Signed representation coefficients need a positive inclusion recursion of exactly this type. A negative transition coefficient breaks the comparison.
