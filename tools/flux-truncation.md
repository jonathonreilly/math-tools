---
name: Finite flux correction against a growing background
does: Make a variational defect integrable by correcting a relative flux error only to the first sufficient order.
use_when: The primal energy grows exponentially, a dual flux must obey an exact conservation law and linearization is safe only away from a thin strip.
kind: multiscale
field: Nonlinear elliptic PDE
status: proved
checked: I checked the coercive interval, thresholds and integration. I did not rebuild the angular eigenfunction construction.
source: https://arxiv.org/pdf/2612.35857v1 Lemma 3.1 and §§5.1–5.3, pp. 20–24, equations (5.4)–(5.11)
found: 2026-12-26
---

## Statement

**PROVED** (error estimate in Lemma 3.1). On \(z\ge0\) times a compact angular manifold with measure \(d\sigma\), let \(1<p<\infty,\ p\ne2,\ q=p-1,\ \delta=\min(1,q),\ N=\lfloor p/(2\delta)\rfloor\). Set
\[
 F(X)=e^{a(z+\chi)}|RX|^p/p,\quad G(X,J)=F(X)+F^*(J)-J\cdot X .
\]
Here \(a\) is fixed, \(\chi\), \(R\) and \(R^{-1}\) are uniformly bounded angular data, and the dual is in \(X\). Suppose \(k\to\infty\), \(H>0,\ \int H^p\le C,\ g=e^{kz}H,\ r=e^{-\delta kz+C_0z}\). For \(z\ge L_0/k\) assume \(|X|\asymp g\) and
\[
 |J-F_X(X)|\le C e^{az}g^q r^{N+1}\le |F_X(X)|/2 .
\]
In the remaining strip assume \(|X|\le CH,\ |J|\le CH^q\). With fixed uniform constants, \(\int G\,dz\,d\sigma=O(k^{-1})\). In use \(X=DW\) and \(\mathrm{div}\,J=0\), so the linear term gives only interface flux on compact variations.

## Why it works

**CHECKED.** On the segment to the exact flux, the dual Hessian is bounded by \(C e^{-az}g^{2-p}\). The constant and linear errors vanish. Taylor gives \(G\le CH^p\exp(([p-2(N+1)\delta]k+C')z)\). The bracket is strictly negative. Integrate, and use \(G\le CH^p\) on the short strip, even at zeros.

**PROVED · how to obtain the hypothesis.** In a separated expansion around a nonzero homogeneous gradient, cancel each Taylor coefficient of the flux divergence. At order \(2\le j\le N\) a mode has rate \(\rho=(1-j\delta)k+O(1)\). For \(\beta=(p-2)k+a\), the angular equation has mass \(-\rho(\beta+\rho)\) times a positive coefficient. Since \(\delta<j\delta\le p/2<\max(1,q)\), the mass is positive of order \(k^2\). The first mode carries the desired boundary data and is solved separately.

## Limits

**CHECKED.** One correction suffices precisely for \(4/3<p<4\) within this range excluding 2. At either endpoint the next correction is needed. Small relative error without exact conservation leaves an interior linear term. Estimates on the background and uniform angular solvability are separate obligations.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open.** On a block compare a trial change of variables to a flux satisfying the Haar integration-by-parts identity exactly. Try to cancel the linear boundary error before summing scales. Test a single SU(2) link with vanishing staple and with opposite holonomy. The Wilson potential loses convexity near the latter, so the raw pointwise Taylor argument fails. A viable version needs an integrated positive defect and a bound on the exceptional region independent of the cutoff.
