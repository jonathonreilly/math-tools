---
name: One energy budget across many history cuts
does: Preserve a single Gaussian reserve by freezing departing Hamiltonians and partitioning by input energy before summing parents.
use_when: A particle survives many layers and giving it a fresh energy allowance at each cut destroys the time gain.
kind: multiscale
field: Hamiltonian particle systems
status: proved
checked: CHECKED by Codex by deriving the switch identity, Gaussian split and velocity cost on one shell.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Boltzmann-Grad-limit-for-stable-radial-potentials-on-regular-kinetic-intervals-September-23-2026/paper.pdf §§5.1, 5.4 and 7.1, energy, parent counting and short-layer factors (04-history-estimates.tex and 06-closure.tex)
found: 2026-12-22
---

## Statement

PROVED. Fix a finite prescription with fixed switching times of Hamiltonian evolutions on groups with kinetic term $\tfrac12\sum |v_i|^2$ and interaction energy $\ge-B|G|$ on each group $G$, $B\ge0$. There are $p$ labelled lifetimes, each injected once with no interaction energy at entry. Changes of the force partition add or remove only zero cross energies. Departing groups freeze intact, and on each segment the flow is invertible volume preserving outside null sets. Put $S=\sum_{\rm inputs}|v_i|^2$. Store all future inputs, current states and departed states in a common array with velocity vector $V(t)$. Then on this prescription the map preserves volume, and at every time
$$
 |V(t)|^2\le S+2Bp,\qquad
 e^{-\beta S}\le e^{\beta Bp}e^{-\beta|V(t)|^2/2}e^{-\beta S/2},\quad\beta>0 .
$$
This uses one split at a chosen mixed array, with an energy bound valid at all times.

## Why it works

Freeze positions as well as velocities. Each step acts by a product of Hamiltonian maps and identities. Total input energy equals current plus departed Hamiltonians and future kinetic energy. Applying stability once to this partition loses at most $Bp$.

CHECKED. For layer length $b=T/L\le1$ and $n_j$ ordinary births with $h_j$ old labels set $q_j=n_j+h_j$. On $rp\le S<(r+1)p$ use $E_r=(r+1+2B)p$ before summing any parent. A sum over up to $q_j$ parents of $1+|w|+|v_{\rm parent}|$ costs at most $q_j(1+|w|+\sqrt{E_r/q_j})$. If the $w$'s are distinct slots of the integrated velocity array, pad to $p$ factors with ones. Since $\sum_{q_j>0} n_j/q_j\le L$, AM–GM and a fixed fraction of the Gaussian bound the normalized speed product integral by $(C\sqrt{L(r+2)})^p$. The source reserve pays $e^{-crp}$. Ordered times give $\prod_j b^{n_j}q_j^{n_j}/n_j!\le b^{\sum n_j} e^{\sum q_j}$. This explains the bulk factor $b\sqrt L$ per new label up to the old-root costs.

## Limits

The prescription is fixed, so this is not a global multiplicity assertion. Positive interaction energy at departure can be large. There is no reverse kinetic inequality. Keeping shell restrictions after enlarging a branch-dependent integral to a product measure also needs justification. I did not check the irregular birth estimates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Scale integration does not preserve the original Hamiltonian on an augmented phase space. Check an exact blocking of two touching plaquettes. Their shared link leaves a nonzero interaction at the putative cut.
