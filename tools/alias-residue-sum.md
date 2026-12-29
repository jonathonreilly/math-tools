---
name: Residue summation near undamped grid modes
does: Recover second-order error at positive time despite infinitely many weakly damped aliases.
use_when: The symbol damps with distance to a periodic set of zeros and coefficients decay algebraically.
kind: bound
field: Numerical analysis
status: proved
checked: CHECKED by Codex by hand for the high-mode bound, both ends of the period and the constant in the residue sum.
source: https://doi.org/10.5281/zenodo.25657098 §4, pp. 4–5, Props. 8–9 and Thm 4
found: 2026-12-26
---

## Statement

PROVED. On \([0,L], L>0\) use n≥1 midpoint cells of width \(h=L/n\), Neumann heat equation \(u_t=D u_{xx}\), \(D>0\), initial \(f\in C^2\), and the three-point second difference with reflected ghost values equal to the adjacent endpoint cells. Use Heun steps in exact arithmetic, \(\tau_j\ge0,\ 2D\tau_j\le h^2,\ t=\sum\tau_j>0\), starting from exact midpoint samples. With \(R=|f'(0)|+|f'(L)|+L\|f''\|_\infty\) the maximum cell error versus the solution at the midpoints is at most
\((2R/L)(1+L^2/(Dt))h^2\). Endpoint derivative compatibility is unnecessary.

## Why it works

PROVED. Sum over the original cosine indices, even those above Nyquist. With \(k_m=m\pi/L\), nonconstant coefficients obey \(|a_m|\le2R/(L k_m^2)\) by two integrations by parts. The low modes \(2m\le n\) have gain error ≤ \(4h^2/(3Dt)\) by damping the local defect. CHECKED. For \(z=4D\tau_j h^{-2}\sin^2(k_mh/2)\) the multiplier is \(1-z+z^2/2\), between \(e^{-Dk_m^2\tau_j}\) and \(e^{-z(1-z/2)}\). Hence total gain ≤ \(\exp[-Dt\sin^2(m\pi/n)/h^2]\). For \(2m>n,\ m=qn+r,\ 0\le r<n\), use
\(m^{-2}\le4n^{-2}(q+1)^{-2}\).
Pair residues r and n−r. Since \(\sin(\pi r/n)\ge 2\min(r,n-r)/n\), the sum of the envelope in one period is ≤ \(1+\pi^2 L^2/(12Dt)\) by \(e^{-x}\le1/x\). This leaves order \(n^{-2}\) after summing q, even at exact aliases. The high part costs at most \(2/3\) times that parenthesis in units \(2Rh^2/L\), and the low part adds \(2L^2/(9Dt)\).

## Limits

Fixed positive time is essential here. The paper’s binary64 allowance grows with step count. Neither convergence at fixed precision nor its Lean proof follows from this tail check. I did not replay the solver or rederive the low-mode constant.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. A transfer trace would need a summable weight per repeated band after representation multiplicities. Polynomial growth of those multiplicities defeats this argument absent independent decay.
