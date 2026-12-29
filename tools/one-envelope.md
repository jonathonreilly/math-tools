---
name: Complementary interpolation with one frequency envelope
does: Keeps a dyadic error linear in a large data envelope while gaining a summable power at the target regularity.
use_when: A high coefficient multiplies a correction with both a low-order estimate and a sharper estimate carrying the same large norm.
kind: multiscale
field: Nonlinear partial differential equations
status: proved
checked: Codex recomputed the limiting error exponents and the cross-scale summation and checked where the transition order enters.
source: https://hexagonmath.org/pdf/2612.07555v1 §12, (12.18), Lemma 12.3 pp. 34–36 and Theorem 12.5 steps 1–2 pp. 38–43
found: 2026-12-28
---

## Statement

PROVED. The following is the numerical estimate in (12.24)–(12.25), separated from the PDE estimates that produce its inputs. Write \(\theta\ge1,\ H>0,\ N>L,\ a\ge a_0>L\). For \(L\le q\le N\), let \(\lambda=(q-L)/(N-L)\). Suppose
\[
 C[q]\lesssim C[L]^{1-\lambda}C[N]^\lambda,\quad
 C[L]\lesssim1,\quad C[N]\lesssim H\theta^{N-a},\qquad
 0\le F\lesssim \min(\theta^{t-a_0},H\theta^{t-a}).
\]
Constants must be uniform in \(H,\theta\), and \(C\) is nonnegative. Then
\[
 C[q]F\lesssim H\theta^{q-L+t-a-\lambda(a_0-L)}.
\]

For the source application fix \(n\ge2,\ L=n/2+3,\ 0<\delta\le1/2,\ a_0=L+3\delta/4,\ P=L-3+\delta/8\), \(N\) an integer at least \(\lfloor n/2\rfloor+5\). Take integral \(\lfloor n/2\rfloor\le r\le N-2\). Let \(w,d,v\) be nonnegative, with \(w(j),d(j)\lesssim H\theta^{j-a}\), \(v(j)\lesssim H\theta^{j+2-a}\) at all orders used below. Also take \(w(j),d(j)\lesssim\theta^{j-a_0}\) for \(j=P,P+1,P+2\) and \(v(P+1)\lesssim\theta^{P+3-a_0}\). Write \(w_*=w(P+2),\ d_*=d(P+1)\). Every one of the following products is \(O(H\theta^{r-a-\delta/2})\):
\[
\begin{gathered}
 w(r+1)w_*,\quad w(r+2)d(P),\quad w(r+1)d_*,\quad d(r+1)w_*,\\
 d(r+1)d(P),\quad d(r)d_*,\quad v(r+1)w(P),\quad v(P+1)w(r),\\
 C[r+2]\big((w_*+d_*)^2+d(P)^2+v(P+1)w(P)\big).
\end{gathered}
\]
Only include the last line when \(r>\lfloor n/2\rfloor+1\), so \(r+2\ge L\).

## Why it works

CHECKED. Bound \(F^\lambda\) by the low estimate and \(F^{1-\lambda}\) by the high estimate. This supplies exactly the power of \(H\) missing from \(C[q]\). For the first two lines use the high estimate on the \(r\)-dependent factor. The worst excess is \(1+P+2-a_0=-5\delta/8\). In the last line pair \(C[r+2]\) with just one factor and estimate the other at low order. The worst excess is \(2-L+2(P+2)-a_0=-\delta/2\), before the additional interpolation gain.

PROVED use. First close low norms on a time interval fixed by low data. For the inverse, orders up to \(n_0=\lfloor n/2\rfloor+1\) control order \(P\). The estimate at \(b=n_0+1\) needs only that lower interpolation. Interpolate \(n_0,b\) to get \(P+1\) **after** closing \(b\). This avoids assuming the estimate being proved. At \(\theta_k=2^k\theta_0\), use \(H=Kc_k\) with \(c_k=\sum_{j\ge0}2^{-|k-j|/4}d_j\), where \(d_j\) is the data shell norm plus a floor \(M_s\theta_j^{-\delta/4}\) and \(M_s\) is the full data bound. This floor is square summable and pays for smooth initial terms.

CHECKED endpoint. In a Hilbert Sobolev scale, if \(\|u_k\|_{s\pm1}\le c_k\theta_k^{\pm1}\), then for \(j\le k\),
\(|\langle u_j,u_k\rangle_s|\le2^{j-k}c_jc_k\). Thus any finite tail has squared \(H^s\) norm at most \(3\sum c_k^2\) on the full space. On a ball first extend by one operator bounded at both surrounding orders and include its constants. No spectral support of the nonlinear corrections is needed.

## Limits

Positive \(\delta\) supplies strict decay. At \(\delta=0\) the worst power has no slack and the floor is no longer summable. A loss paid at every step independent of frequency is outside this estimate. CITED by the paper is Stein extension. I did not reprove the MHD tame inverse or independently verify every term feeding the product list.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · worth testing for cutoff errors.** Compare two consecutive approximants of the same smeared field in a common Sobolev scale. Test the low and high bounds on one residual with the same shell weights before summing all scales. A marginal correction with constant shell norm defeats this immediately. A toy test of logarithmic running appears in the batch coverage. This does not produce any infrared contraction.
- **Three-dimensional Euler regularity. ARGUED · limited.** Useful for propagation of higher norms only once the low norms close. A divergent low control norm at a proposed blowup ends this inference.
