---
name: Two-level exclusion by commutator inertia
does: Certify two excitations below a trial energy using linear bounds on uncertain local moments.
use_when: An affine spectral pencil has a known negative direction and one dominant uncertain mixing term.
kind: computation-to-proof
field: Hamiltonian lattice spectroscopy
status: proved
checked: Codex verified compression, the coupling sign and the interpolation bound by hand. No solver replay.
source: https://arxiv.org/pdf/2612.35624v1 pp. 2–3 (1)–(6), supplement S1 pp. 9–10 (1)–(4)
found: 2026-12-26
---

## Statement

PROVED. Let $H$ have simple ground state $\Omega$ of energy $E_0$. Use a finite family of operators $O_i$ with the following products defined in vacuum expectation and both $O_i\Omega,O_i^*\Omega$ in the energy form domain. Take $w>0$ and a set $F$ containing the true vacuum moments on which
$$M_{ij}=\langle[O_i^*,[H,O_j]]-w[O_i^*,O_j]\rangle$$
is affine Hermitian. In a fixed basis write $M=\left(\begin{smallmatrix}-a&q^*\\q&B\end{smallmatrix}\right)$ with $a\ge\mu>0$ on $F$. Fix $X\succeq0$. If
$$\sup_F\{\operatorname{tr}(XB)+q^*Xq/\mu\}<0,$$
the spectral subspace in $(E_0,E_0+w)$ has dimension at least two. This holds in a specified invariant channel if the projected $O_i\Omega$ lie there. For a single excitation it suffices to exclude $M\succeq0$ throughout $F$.

## Why it works

CHECKED. With $P=1-|\Omega\rangle\langle\Omega|$, $A=\sum x_iO_i$, expansion gives the forms of $H-E_0-w$ on $PA\Omega$ and $H-E_0+w$ on $PA^*\Omega$, added together. Projection of the first vector onto the low spectral window must be injective on any strictly negative subspace. Completing the square leaves $B+qq^*/a$, with a **positive** correction. Its pairing with $X$ is negative. Local commutators can have finite translation support even when correlations have long tails.

PROVED. Retain compensation by bounding $q^*Xq/\mu\le s^2/\mu+R$ with $s$ real affine and $|s|\le L$ (split off one rank-one term of $X$ and bound the rest). Get certified upper bounds at grid points spanning $[-L,L]$ on $h(t)=\sup_F(\operatorname{tr}XB+2ts/\mu)$. On each cell maximize the chord of these bounds minus $t^2/\mu$, then add $R$. Strict negativity on every cell suffices. CHECKED by taking $t=s$ for each moment vector and using convexity of $h$. One need only check endpoints and the vertex if internal.

## Limits

ARGUED. PSD feasibility supplies no lower gap bound. For a lone Hermitian probe the single commutator vanishes. Symmetrizing a degenerate vacuum can change inertia. The paper only sketches the higher-rank version. No numerical spectra or continuum extrapolations checked.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, open as a falsifier. To reject a proposed physical lower bound, search for a negative witness below it at calibrated spacing, with a surviving continuum overlap. Kill the direct proof route immediately by adjoining an unseen low state on which all probes vanish. The moments are unchanged. Hamiltonian-to-Wilson matching is also required.
- Haldane gap for the spin-1 Heisenberg chain (2026-12-26). ARGUED, untested for upper spectral brackets using finite-range spin commutators. No positivity of the gap follows.
