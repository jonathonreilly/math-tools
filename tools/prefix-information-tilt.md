---
name: A quadratic urn tilt preserving every prefix correlation
does: Realize a prescribed sign correlation and its effective sample information simultaneously for all finite prefixes.
use_when: A lower bound requires one family before a random sample size is revealed.
kind: construction
field: Mathematical statistics
status: proved
checked: CHECKED by Codex · verified the two martingale identities and the derivative of the likelihood at zero
source: https://hexagonmath.org/2612.09589v1 · Correlated-readings appendix, family with the required information and tilt equation
found: 2026-12-29
---

## Statement

PROVED. Fix integer \(L\ge2,\ 0\le\lambda\le1\). There is an exchangeable sign family indexed by real \(t\) near zero with \(E_tY_i=t\), \(\mathrm{Cov}_t(Y_i,Y_j)=\lambda(1-t^2)\) for distinct indices, and prefix Fisher information at zero \(k/c_k\) for every \(1\le k\le L,\ c_k=1+(k-1)\lambda\).

## Why it works

Start with a fair sign and use conditional mean \(\lambda S_k/c_k\) for the next sign, \(S_k=\sum_{i\le k}Y_i\). The base sequence is the symmetric Pólya urn for \(0<\lambda<1\) (CITED), independent or constant at the endpoints. Tilt its length-\(L\) law by the following factor at \(k=L\)
\[
 M_k=1+tS_k/c_k+t^2(1+2\lambda)(S_k^2-kc_k)/(2c_kc_{k+1}).
\]
CHECKED. Conditioning on the prefix scales the next raw sum and centered square back by \(c_{k+1}/c_k\) and \(c_{k+2}/c_k\), respectively. Thus \(M_k\) is the prefix density. The first two prefixes give the desired mean and \(E_t Y_1Y_2=\lambda+(1-\lambda)t^2\). The correction has zero derivative at zero, so the score remains \(S_k/c_k\), with variance \(k/c_k\).

## Limits

Positivity follows for a neighborhood depending on finite \(L\). No assertion of one global tilt for all lengths or means. I did not check the subsequent information lower bound for mixtures of designs.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct Yang–Mills use. This constructs a statistical alternative under a chosen law. It supplies no Wilson interaction bound.
