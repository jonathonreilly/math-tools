---
name: Spectral doublet from two cubes sharing a vertex
does: Produce two isolated eigenvalues and a nearly diagonal flag from a constrained flip graph.
use_when: A diagonal occupation penalty must be represented by positive off-diagonal flips.
kind: construction
field: Quantum Hamiltonian complexity
status: proved
checked: Even and odd scalar equations and the interlacing argument by hand (Codex)
source: https://hexagonmath.org/2612.08068v1 §3.2, Lemma 3.2, pp. 7–11
found: 2026-12-26
---

## Statement

PROVED. Take a power of two $p\ge2^{20}$, $d=200\log_2p$, $\mu=p^{-20}$, $N=2^{d+1}$ and $h=d+\mu$. Use independent sets of $K_{d+1,d+1}$ as vertices, joining sets differing at one site. Weight one designated flag flip on each side by $\mu$, all others by one. The symmetric adjacency $A$ has simple top levels $E_+>h>E_-$ with both displacements in $(d/(4N),4d/N)$, and $\lambda_3\le h-\mu$.

In an orthonormal basis of the pair, $A=\bar E I+\frac12(E_+-E_-)X$ with $X$ exchanging basis vectors and $\bar E$ the midpoint. The unweighted right flag flip (zero when forbidden) and right flag occupation compress within operator norm $201p^{-99}$ and $200p^{-99}$ of $\mathrm{diag}(0,1)$ and $\mathrm{diag}(0,1/2)$ respectively.

## Why it works

CHECKED. The sets form two cubes sharing the empty vertex $o$. With one-cube adjacency $B$, $G(E)=[(EI-B)^{-1}]_{oo}$ vanishes for the odd mode off the poles. In the even mode $Ef(o)=2(Bf)(o)$ gives $G(E)=2/E$. The Walsh basis gives the diagonal as the average of $(E-h+2|S|+2b\mu)^{-1}$ over subsets of $d$ sites and a bit $b$. PROVED. Near $h$ the constant pole has residue $1/N$, while the other terms sum to between $3/(4d)$ and $5/(4d)$ by a binomial tail bound. Bracket the roots. Deleting $o$ in the even block gives the odd block. Interlacing and the exclusion of an even root just below $h$ isolate the pair. Adding and subtracting the normalized profiles localizes the qubit to the two sides.

## Limits

Very large parameter powers. I did not recheck the flag norm constants or the soft-to-hard penalty errors for interacting modules. The source hardness premise is CITED.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Useful as a countertest. Nearly coincident Perron levels can coexist with strong separation from every other mode. Test whether a proposed local coercivity estimate sees the odd combination across the shared vertex. No direct Wilson realization.
