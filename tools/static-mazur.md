---
name: Static commutator dual to a conserved-current projection
does: Bound the unequal-energy part of a thermal susceptibility from below by a finite matrix of equal-time commutators.
use_when: A response subtracts spectral weight and trial observables can be commuted with the Hamiltonian.
kind: bound
field: Quantum statistical mechanics
status: proved
checked: CHECKED by Codex by cancellation in the energy basis and explicit saturation including degeneracies
source: https://hexagonmath.org/2612.07023v1 §2, static collapse lemma, Schur bound and variational dual
found: 2026-12-26
---

## Statement

PROVED. Let \(H,J,O_i\) be Hermitian matrices on a finite-dimensional Hilbert space, \(\beta,V>0,\ p_n=e^{-\beta E_n}/Z\) in an energy basis. Let brackets denote thermal expectation. Define
\[
 X=V^{-1}\sum_{E_m\ne E_n}\frac{p_n-p_m}{E_m-E_n}|J_{nm}|^2,\quad
 b_i=V^{-1}\langle i[J,O_i]\rangle,\quad
 M_{ij}=V^{-1}\langle[O_i,[H,O_j]]\rangle .
\]
Then \(M\succeq0,\ b\in\operatorname{ran}M,\ X\ge b^TM^+b\), with \(+\) the Moore–Penrose inverse. For a known scalar \(K\), \(K-X\le\inf_c(K-2c^Tb+c^TMc)\). Equality holds for a spanning family of Hermitian tests.

## Why it works

CHECKED. Weight unequal-energy matrix entries by the positive quotient in \(X\) including \(1/V\), taking the real inner product. Multiplication by \(i(E_n-E_m)\) in \(i[H,O_i]\) cancels the denominator. Its pairing with \(J\) is \(b_i\) and its Gram matrix is \(M\). Projecting gives the inequality. Take \(O_{nm}=iJ_{nm}/(E_m-E_n)\) on unequal blocks, zero on equal ones. This is Hermitian and has image exactly the desired part of \(J\).

## Limits

ARGUED. This inverts no energy difference inside degenerate blocks. A saturating test may be highly nonlocal and large when spacings shrink. I did not audit zero-temperature or thermodynamic extrapolations or numerical results.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. A finite test bounds a response, with the wrong direction for excluding small frequencies. A two-level Hamiltonian with energies \(0,\delta\) and a diagonal current has \(X=0\) for arbitrarily small \(\delta>0\). No direct gap use.
