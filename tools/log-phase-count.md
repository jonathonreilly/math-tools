---
name: Counting signs from a rotating recurrence
does: Turn a log-periodic phase into the full ordinary counting profile of a determinant with variable sublinear gaps.
use_when: A recurrence has two equal-growth conjugate modes and the leading terms cancel in a product difference.
kind: counting
field: Asymptotic analysis of orthogonal polynomials
status: proved
checked: Codex checked the conjugation, quadratic form, switching error and endpoints of the counting profile
source: https://hexagonmath.org/2612.08016v1 §5 Signs in the intermediate intervals and Counting profiles for sublinear gaps
found: 2026-12-26
---

## Statement

**PROVED** Fix nonzero real initial data \((f_0,f_1)\ne(0,0)\), \(z_1=f_1-f_0\). For \(n\ge1\) iterate
\[
 z_{n+1}=k_n z_n+c_n f_n,\qquad f_{n+1}=f_n+z_{n+1}/(n+1).
\]
Take one row below and fix \(\tau<x<1/2\).

| \(k_n\) | \(c_n\) | \(d\) | \(\lambda\) | \(\tau\) |
|---|---|---|---|---|
| \(n/(n+1)\) | \((x-1)/(2(n+1))\) | 1 | \((x-1)/2\) | \(-1\) |
| \(n^2/(n+1)^2\) | \((2n+1)(x-1)/(n+1)^2\) | 2 | \(2(x-1)\) | \(-1/8\) |

Put \(\sigma=-d/2,\ \nu=\sqrt{-\lambda-d^2/4},\ \mu=\nu^2+\sigma/2,\ R=\sqrt{\sigma^2+\nu^2}/2,\ L=\arccos(\mu/R)/\nu,\ T=\pi/\nu\).
For **any** positive integer gaps \(a=a_n,b=b_n\) with \(a+b=o(n)\), set \(H_n=f_{n+a}f_{n+b}-f_nf_{n+a+b}\). There is a phase \(\alpha\) independent of the gaps such that
\[
 N^{-1}\#\{1\le n\le N:H_n<0\}=D(\log N-\alpha)+o(1),\qquad
 D(u)=\int_0^\infty e^{-v}1_{(0,L)}((u-v)\bmod T)\,dv .
\]
The set of subsequential limits is the entire interval
\[
 [(e^L-1)/(e^T-1),\ (1-e^{-L})/(1-e^{-T})].
\]
The logarithmic density is \(L/T\). For the positive sign take complements. The raw count error is \(O(\log(2N))\) for bounded gaps and \(O(N^\eta)\) if \(a+b=O(n^\eta),\ 0<\eta<1\).

## Why it works

**CHECKED** For \(u_n=(f_n,z_n)^t\) the step is \(I+A/n+O(n^{-2})\), \(A=\left(\begin{smallmatrix}0&1\\\lambda&-d\end{smallmatrix}\right)\), with determinant \(k_n>0\). The factors for \(n^{-A}u_n\) differ summably from identity because \(n^{A-\sigma I}\) and its inverse are bounded. Both products and inverses converge with \(O(1/n)\) tails. Thus \(n^{-\sigma}u_n\) is a nonzero constant amplitude times \((\cos\theta,\sigma\cos\theta-\nu\sin\theta)\) up to \(O(1/n)\), with \(\theta=\nu\log n+\phi\).

The cancellation must be performed **before** this substitution. With \(\delta\) the forward difference, subtract \(f_n\sum_{i<a,j<b}\delta^2 f_{n+i+j}\) (indices start at zero) from the product of the two increments. The recurrence gives \(n\delta f_n=z_n+O(\|u_n\|/n)\) and \(n^2\delta^2 f_n=\lambda f_n-(d+1)z_n+O(\|u_n\|/n)\). Over \(i\le a+b\) the state varies by \(O(i\|u_n\|/n)\). Hence \(n^2 H_n/(ab)\) equals
\[
 z_n^2+(d+1)f_n z_n-\lambda f_n^2+O((a+b)\|u_n\|^2/n).
\]
On the unit-amplitude orbit the quadratic becomes \(\nu^2+\sigma\cos^2\theta-\nu\cos\theta\sin\theta\), with mean \(\mu\) and amplitude \(R\).

**CHECKED** The two simple roots per log period produce two geometric sequences of switches. At a switch of size \(m\) only \(O(1+m^\eta)\) integers are ambiguous under the power bound. For general sublinear gaps take arbitrarily small fixed relative neighborhoods on a tail. Replace each negative interval by its length and set \(v=\log(N/t)\) in the resulting integral. The profile solves \(D'=1_{(0,L)}-D\) between switches. Periodicity gives the two endpoints, attained in the limit since log increments tend to zero. Weighting by \(1/n\) instead gives uniform log phase.

## Limits

At a double root the switch error changes order. The phase need not rotate at the upper endpoint. Linear gaps can change the leading quadratic. I did not check the separate computer-assisted positivity certificates.

## Tried on

- **CHECKED** Yang–Mills (2026-12-26). For \(f_n=\int_0^1 t^n d\rho(t)\) with finite positive \(\rho\), tilting by \(t^n\) gives nonnegative covariance of \(t^a,t^b\), so \(H_n\le0\). This kills the oscillating-sign route for a positive transfer spectrum.
