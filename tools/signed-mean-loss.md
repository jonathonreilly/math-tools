---
name: Lost intensity as distance to a signed potential range
does: Measures how much mean disappears in two critical Poisson branching limits by an L¹ approximation problem.
use_when: Positive Green functions are too large but signed sources may cancel their tails.
kind: comparison
field: Branching processes
status: proved
checked: Codex checked the two transform limits and the positive-part subsolution argument by hand.
source: https://doi.org/10.5281/zenodo.25647341 §2, Theorem 3 and Remark 4, pp. 9–10.
found: 2026-12-26
---

## Statement

PROVED. On a standard Borel space let \(\mu\ne0\) be sigma finite and \(P\) a Markov kernel preserving it. Each parent at \(x\) has an independent Poisson offspring list of intensity \(P(x,dy)\). For \(m>0\), count generations \(0,\ldots,n\) from Poisson roots of intensity \(m\mu/(n+1)\), or count all descendants including roots after independent edge retention \(\rho<1\) with Poisson roots \(m(1-\rho)\mu\). As \(n\to\infty\) or \(\rho\uparrow1\), respectively, the counts have the same limiting law \(N\) on finite collections of nonnegative integrable tests. For \(D=((I-P)L^2(\mu))\cap L^1(\mu)\),
\[
 \mu f-m^{-1}\mathbb E N(f)=\inf_{b\in D}\|f-b\|_1=\inf_{b\in D}\mu(f-b)_+,\quad f\in L^1_+ .
\]

## Why it works

CHECKED. For the full ordinary tree let \(r=1-\mathbb E_x e^{-N_{\rm tree}(g)}\). Then \((I-P)r=g-q(r)\), \(q(t)=-\log(1-t)-t\). The generation differences telescope, and the thinned recursion integrates to \((1-\rho)\mu r_\rho=\mu(g-q(r_\rho))\). Both give limiting log Laplace exponent \(mH(g)\), \(H=\mu(g-q(r))\). Since \(q\ge t^2/2\), \(r\in L^2\). Choosing \(b=(I-P)r_{tf}/t\le f\) gives one direction as \(t\downarrow0\).

For the reverse take bounded \(v\ge0\) in \(L^2,\ b=(I-P)v\in L^1\). Use \(g_t=(tb+q(tv))_+\). Then \(tv\) is a subsolution, dominated by \(r_{g_t}\) by extinction. A nonnegative \(L^2\) function with integrable difference has nonnegative integrated difference by truncating above a positive floor. Thus \(H(g_t)\ge t\mu b\). Since \(g_t/t\to b_+\), the retained functional dominates \(\mu b\) on \(b_+\). PROVED extension in the source by taking the positive part of the potential and capping it. Subtract \(\mu(b-f)_+\) to obtain the one-sided bound.

## Limits

The range allows signed sources even for positive tests. Finite invariant mass gives zero retained mean since every such difference integrates to zero. I did not audit the general non-Poisson forest extension.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for the normalized finite-volume transfer chain. Its invariant probability makes the test degenerate. Applying this to an infinite signed defect process would first require a branching representation.
