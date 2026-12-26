---
name: Averaged order maps between shifted finite lattices
does: Approximate a compact ordered lattice by finite lattices with pointwise high-probability consistency.
use_when: Joins jump under small perturbations and a single inverse system would enforce zero dimensionality.
kind: construction
field: Order theory and invariant subspaces
status: proved
checked: Codex checked interpolation, the unstable scale count and the shift loss
source: https://hexagonmath.org/2612.08027v1 §2.1–2.2, Interpolation and proposition with properties P1–P6
found: 2026-12-26
---

## Statement

**PROVED** Let \(X\) be a compact metrizable lattice with closed order and at least two elements. Use continuous increasing functions \(\chi_i:X\to[0,1]\), normalized at bottom and top, which together determine order. Write \(a\preceq_e b\) if \(\chi_i(a)\le\chi_i(b)+e\) for \(i\le1/e\). For integers \(k,N\ge1\), let \(Q\) consist of the vectors \((\lfloor N\chi_i(z)+t\rfloor)_{i\le k}\) for \(z\in X,0\le t<1\), ordered coordinatewise. Let \(L\) consist of sets of common lower bounds in \(Q\) of arbitrary subsets of \(Q\), ordered by inclusion. Denote the principal downset of a rounded vector by \([z]_t\).

For \(0<\eta<1\) there is a refinement of this construction with \(k',N'\ge1/\eta\), a finite nonempty uniformly sampled index set, shifts \(t_\alpha\), increasing bottom/top preserving maps \(\phi_\alpha:L'\to L\), and representatives \(c_{B,\alpha}\in X\) such that

- for each \(z,t\), \(\phi_\alpha([z]'_t)=[z]_{t_\alpha}\) with probability at least \(1-\eta\),
- for each \(B\in L'\), \(\phi_\alpha(B)=[c_{B,\alpha}]_{t_\alpha}\) with probability at least \(1-\eta\),
- always \(B\le[z]'_t\Rightarrow c_{B,\alpha}\preceq_\eta z\), and the reversed comparison holds with both orders reversed.

## Why it works

**CHECKED** Compactness of the hyperspace gives approximate interpolation. Otherwise take Hausdorff limits of increasingly ordered lower and upper sets. The supremum of the limiting lower set interpolates, contradicting failure on the finitely many required coordinates. At each tolerance \(e_r\), interpolate representatives of grid points in \(B\) against all their approximate upper bounds, with output tolerance \(e_{r+1}\ge2e_r\). Then \(c_B^{r+1}\preceq_{e_{r+2}} c_C^r\) for all \(C\ge B\).

Choose \(e_{H+2}\le\delta/2\) with \(2k\delta\le1,\delta\le\eta\). Each of the first \(1/\delta\) coordinates has total upward variation at most one, hence downward variation at most two. At most \(2/\delta^2\) scales fail \(c_B^r\preceq_\delta c_B^{r+1}\). Use \(u\) equally spaced midpoint shifts and set \(\phi_{r,t}(B)=\bigwedge_{C\ge B}[c_C^r]_t\). Away from grid crossings the meet equals the rounded representative. For a true point the total bad fraction is at most \(2/(\delta^2H)+4kN\delta+2k/u\). Take \(u\) large, \(\delta\) small, \(H\) large and the fine grid sufficiently fine for \(e_1\).

## Limits

Exceptional indices depend on the point. No simultaneous agreement follows. **CITED** Ordered separation supplies the \(\chi_i\). I did not verify the later single-operator realization or exclusion of unintended subspaces.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). No ordered family of Wilson boundary laws with these interpolation properties is known here.
- **ARGUED** Hilbert invariant subspace problem. The paper's operator theorem applied to the two-element lattice would be decisive. This approximation lemma alone gives no operator and does not verify that claim.
