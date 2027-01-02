---
name: A trace obstruction to preserving observables under downfolding
does: Disprove simultaneous matching of every low-state observable even with a perfect effective spectrum.
use_when: An isometric identification matches energies but uses unrenormalized operators on a reduced space.
kind: counterexample
field: Quantum many-body theory
status: proved
checked: CHECKED by Codex by differentiating the dimer ground energy in the repulsion and summing the four spin correlations.
source: https://arxiv.org/pdf/2612.36012v1 §II.B and Supplement A, pp. 2–3, 14, (S1)–(S8)
found: 2026-12-26
---

## Statement

PROVED. In the half-filled two-site Hubbard model with real hopping $t\ne0$, finite on-site repulsion $U>0$, restrict to the four lowest states. The two-spin-$1/2$ Hamiltonian
$$\tilde H=J(\mathbf S_1\cdot\mathbf S_2-1/4),\quad J=(\sqrt{U^2+16t^2}-U)/2$$
is unitarily equivalent to this restriction. No isometry onto the spin space preserves all four diagonal expectations of the bare spin product. Indeed, writing $s=(1-U/\sqrt{U^2+16t^2})/2$, the trace difference is $3s/4$. At least one absolute expectation error is therefore at least $3s/16$ (CHECKED consequence).

## Why it works

CHECKED. The singlet block on the covalent and coupled ionic states has diagonal $0,U$ and off-diagonal of modulus $2|t|$. Differentiating its eigenvalue $-J$ gives the ionic probability $s$. The other ionic eigenvalue outside this block is $U$ and the three triplets have energy zero. The spin product vanishes on ionic states, so its four diagonal entries are $-3(1-s)/4,1/4,1/4,1/4$. In the spin model their sum is zero in any orthonormal basis. Under the singlet-triplet matching, use the corrected operator $3sI/16+(1-3s/4)\mathbf S_1\cdot\mathbf S_2$.

## Limits

ARGUED. For equal finite dimension $d$ the analogous trace defect divided by $d$ bounds the worst diagonal error, independently of energy degeneracies. A zero defect is only necessary. Padding to a larger effective space requires specifying the matched projection. The hydrogen-chain fits are empirical and were not reproduced.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, untested diagnostic. For a proposed exact sector identification after blocking compare the trace of a compressed plaquette insertion with its proposed coarse image on equal finite spectral windows. A nonzero defect kills bare matching there. It says nothing about an independently renormalized observable or a gap by itself.
