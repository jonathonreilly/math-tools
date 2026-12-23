---
name: Parity gluing of smooth square roots
does: Upgrade separate finite-order two-square factorizations to a single smooth four-square factorization.
use_when: Taking an ordinary square root loses regularity near a closed set of flat zeros.
kind: construction
field: Real analysis
status: proved
checked: Codex checked the shell summation and cutoff losses by hand
source: https://hexagonmath.org/2612.05692v1 Theorem 2.4 and Lemma 2.3, pp. 5–9
found: 2026-12-22
---

## Statement

PROVED. On any nonempty open real interval, every nonnegative \(C^\infty\) real function \(f\) equals \(\sum_{i=1}^4 u_i^2\) with all \(u_i\) real smooth and flat at every infinite-order zero of \(f\).

## Why it works

On a bounded chart first multiply by a positive smooth square weight making the extension by zero flat at the endpoints (choose coefficients on successive endpoint collars controlling derivatives through increasing order). Divide it out at the end. Call the weighted function \(g\), its flat set \(E\). On each gap \((l,r)\) put \(\Delta=(x-l)(r-x)/(r-l)\), between half and all of the distance to \(E\). CITED Bony supplies, separately for each \(m\ge1\), a \(C^m\) pair \(v_m\) with squared length \(g\). Its available jets vanish on \(E\). Pick \(r_{m+1}\le r_m/8\) with \(|v_m^{(j)}|\le\Delta^{m-j}/2\) below \(r_m\) for \(j\le m\).

On \(5r_{m+1}/8\le\Delta\le3r_m/4\) only finitely many finite-order zeros occur. Smooth the pair preserving length and the doubled bounds. At a zero of order \(2l_0\) use a smooth signed root \(\sigma\). If \(l_0\le m\), match the quotient's jet through order \(m-l_0\), splice on a scaled collar and normalize. For \(l_0>m\) splice angular lifts to the same constant direction. The paper uses interpolation to absorb derivatives by the excess vanishing.

CHECKED. Use sine and cosine transitions on \([5r_m/8,3r_m/4]\) for neighbouring shells, giving \(\sum\chi_m^2=1\). Use a signed root on the outer region. Since \(|\Delta'|\le1,\ |\Delta''|\le1/(2\Delta)\), cutoff derivatives cost \(O_j(\Delta^{-j})\). The \(j\)-jet of each cutoff pair is \(O_j(\Delta^{m-j})\). Even supports are disjoint, as are odd supports. Summing pairs separately and extending by zero therefore gives flat smooth pairs with the required combined square.

## Limits

Finite-order zeros must be treated before angular smoothing. Plain mollification changes the identity. I did not independently check the high-order angular interpolation estimate or Bony's theorem.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. A scalar decomposition along a coupling path does not factor a reflection-positive kernel.
- ARGUED — minimal smooth square count in one dimension. Test whether the two parity pairs can be joined by smooth rotations with the same jet control.
