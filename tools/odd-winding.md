---
name: Odd winding obstruction on a shifted grid
does: Bounds sampled rational approximation to a square root from below even when denominators are arbitrarily small between samples.
use_when: A finite-range stationarity equation gives a rational symbol only on a twisted grid.
kind: rigidity
field: Quantum many-body theory
status: proved
checked: Codex checked the common radius, winding parity and alias threshold
source: https://hexagonmath.org/2612.05849v1 Appendix A.1–A.3, equations (5)–(6), pp. 5–6
found: 2026-12-22
---

## Statement

PROVED · Let \(z_j=e^{i(2\pi j+\phi)/L}\), \(0\le j<L\), with any real twist. Let \(t=1+c+c(z+z^{-1})/2,\ 2\le c\le4\). Laurent polynomials \(N,B\) supported in absolute frequencies at most \(b+1,b\) respectively satisfy \(\max_j|B(z_j)|=1\). Set \(E=2b+2,\ C=16+\log4\). If \(L>2E\), then
\[
 \sum_j |N^2-tB^2|^2(z_j)\ge L\,8^{-2E-2} e^{-8Cb}/(2E+1).
\]
Thus a physical loss bounding the squared cleared residual from above pays at least this much after summation, divided by its comparison constant (the paper uses \(36^2\)).

## Why it works

CHECKED · \(t\) has simple zeros \(-r,-1/r\), \(r+1/r=2+2/c,\ 3/8<r\le1/2\). On \(|z+r|=\rho\in[1/8,1/4]\), \(|z|,|t|\ge1/8\) and \(|z|<1\). Factor \(z^bB\) relative to a maximizing sample. Each root \(\alpha\) contributes at least \(|\rho-a|/(a+3/2)\) with \(a=|\alpha+r|\). For \(a>2\) this exceeds \(1/4\), otherwise the average log loss is at most \(\log4+8\int_{-1}^1-\log|x|\,dx=C\). Average the sum, selecting one circle with \(|B|\ge e^{-2Cb}\) throughout.

If \(|N^2-tB^2|<|tB^2|\) there, \(N^2/(tB^2)\) has winding zero around 0, contradicting odd winding. Apply coefficient Cauchy–Schwarz to \(z^E(N^2-tB^2)\) at the violating point and discrete Parseval on the shifted grid.

## Limits

At equality \(L=2E\) endpoint modes can alias. A double zero loses the parity obstruction. I did not audit the full Gaussian preparation model.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Untested as a falsifier of finite-range transfer ansätze. Look for a twisted momentum row with a forced odd-order branch and a bounded-degree cleared relation. Without such a relation or a comparison with summed physical error the test stops.
