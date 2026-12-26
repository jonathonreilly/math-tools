---
name: Two orientations for nonstationary Salem digits
does: Force a common finite-block entropy loss for independent digits whose laws change at every site.
use_when: A reciprocal field symmetry reflects frequencies but reindexing would change the digit laws.
kind: multiscale
field: Fractal geometry
status: proved
checked: CHECKED by Codex on the same-site reflection identity, recurrence density and separation of growth rates.
source: https://hexagonmath.org/pdf/2612.08177v2 pp. 1, 4–9, Theorem A, Lemmas 2.1, 3.2, 4.1 and Proposition 2.2
found: 2026-12-26
---

## Statement

PROVED. Let \(\beta>1\) be a degree-four Salem number with conjugates \(\beta^{-1},\zeta,\bar\zeta\), \(|\zeta|=1\). For any fixed nonempty finite \(D\subset\mathbb Q(\beta)\) there are \(m\ge1,\epsilon>0\) depending only on \(D,\beta\) such that for independent \(D\)-valued variables with arbitrary marginal laws,
\[
 H\left(\sum_{j=0}^{m-1}\beta^{-j}X_j\right)\le(1-\epsilon)m\log\beta .
\]
Merge coincident values and use natural logarithms.

## Why it works

Clear denominators. Let \(\tau\) exchange the real embeddings, and prime denote evaluation at \(\zeta\). Use an integral multiplier \(c\) with \(\tau c=\sigma\beta^{a+b}c,\ \sigma=\pm1\). At center \(n\) carry the moduli of both Fourier averages with phases \(c\beta^i d\) and \(c\beta^{a+b-i}\tau d\) under the **same** law at \(n-i\) on a core \([a,b]\). The initial choice uses finitely many candidates to keep both moduli away from zero at a positive density of centers (§3.1).

CHECKED. Replace \(c\) by \(c_+=(1-\beta^{-L})c\), extend \(b\) to \(b+L\). The sign flips. The integral trace identifies the new forward phase modulo one with \(\sigma\) times the new reverse phase up to \(2|c_+'d'|\). The two copies use centers \(n,n-L\). If good centers have cyclic density \(\rho\), averaging pair intersections among \(\lceil4/\rho\rceil\) translates by multiples of any proposed return gives a multiple retaining density \(\ge\rho^2/2\).

For \(\delta=|c'|\), §4 budgets these multiples inside \(L\le\delta^{-3/2}\). The new gap costs \(O(1+L\delta^2)\) in negative log modulus. The one-angle return grows \(\log(1/\delta)\) by factor \(5/2\) up to an \(O(2^k)\) loss at step \(k\), summable after division by \((5/2)^k\). Core cost and negative log density grow only as \(O(2^k)\). At \(\log m\asymp(5/2)^k\) take separated frequencies with ratio \(>2\). A product of phased cosine tilts gives an entropy saving \(|J|\alpha^2/2\) for Fourier moduli at least \(\alpha\) on these indices \(J\). This beats the \(2\log m+O(1)\) loss from algebraic atom separation.

## Limits

No practical block length is promised. Two independent unit-circle angles already defeat the exponent balance of this proof. I did not verify all initial multiplier choices or the CITED projection theorems.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Interacting links lack independent digit factors and the reciprocal algebraic return. 
- Higher-degree Salem entropy problem (2026-12-26). ARGUED, open. For two angles and \(L\le\delta^{-a}\), simultaneous Dirichlet gives exponent \(1+a/2\), at most 2 if the gap cost stays bounded. A strict improvement over this balance is the first test.
