---
name: Retaining the Frobenius term at the exponential radius
does: Turn a nonuniform family of logarithmic series into a corrected formal logarithm over a characteristic-zero valuation domain.
use_when: The degree indexed by the residue characteristic has the same coefficient order as the linear term.
kind: algebraic
field: Valued fields and functional transcendence
status: proved
checked: CHECKED here, coefficient valuations, separated quotient and why the correction cannot be extended as a field map.
source: https://arxiv.org/pdf/2612.39936 §4.1–4.3, equations (4.2)–(4.13), Proposition 4.1
found: 2026-12-26
---

## Statement

**PROVED.** For varying odd primes take \(v_p(p)=1\) on \(\mathbb C_p\), \(\lambda_p^{p-1}=p\), \(y_p=\exp_p x_p\) with \(v_p(x_p)>1/(p-1)\), \(u_p=x_p/\lambda_p,\ w_p=(y_p-1)/\lambda_p\). In \(\mathcal O_p/(p)\),
\[
 u_p=\sum_{j=1}^{p-1}(-1)^{j+1}\lambda_p^{j-1}w_p^j/j+w_p^p .
\]
Form the ultraproduct \(R\) of these quotient rings over a nonprincipal ultrafilter, let \(\lambda=[\lambda_p]\), \(S=R/\bigcap_{N\ge1}\lambda^N R\). Write \(U,W\) for the images and \(\Phi\) for componentwise Frobenius. Then \(S\) is a characteristic-zero valuation domain, \(\Phi\) descends, and for \(X=\lambda U,\ Y=1+\lambda W\)
\[
 X-\lambda\Phi(W)\equiv\sum_{j=1}^N(-1)^{j+1}(Y-1)^j/j\pmod{\lambda^{N+1}S}
\]
for every standard positive \(N\).

## Why it works

**CHECKED.** In the divided logarithm the coefficient valuation is \((j-1)/(p-1)-v_p(j)\). At \(j=p\) the coefficient is exactly one. For \(j>p\) use \(j\ge2p\) if \(v_p(j)=1\) and \(j\ge p^a\) if \(a=v_p(j)\ge2\), giving valuation \(>1\). Back in the ultraproduct of valuation rings the discarded ideal consists of values above every standard multiple of \(v(\lambda)\). It is prime since two bounded multiples add to a bounded multiple. Each nonzero rational survives, while \(\Phi(\lambda)=0\) and \(\lambda\ne0\).

**PROVED.** The source coarsens away infinitesimals relative to \(v(\lambda)\) to turn these congruences into a formal identity. Lifts of a transcendence basis of the Frobenius images can be absorbed into a coefficient field because positive coarsened value forces a power into \(\lambda S\), killed by \(\Phi\).

## Limits

**ARGUED.** Reduction modulo the maximal ideal loses the boundary information. Frobenius cannot subsequently be used on the fraction field. I did not check the formal-group extensions or the curve counts.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no use seen.** There is no corresponding prime-indexed exceptional coefficient or nonarchimedean remainder estimate in the Wilson integral.
