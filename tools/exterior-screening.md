---
name: Uniform exterior screening and Gaussian sampler mixing
does: Exchange static boundary estimates for logarithmic mixing time throughout a family of induced spin systems.
use_when: One controls all exterior Hamiltonians at one temperature or has uniform mixing on all subregions.
kind: decay-and-gaps
field: Quantum statistical mechanics
status: proved
checked: none
source: Hexagon 2612.05196v1 [His thermalization paper, (1.1) and Theorem 1.1](https://hexagonmath.org/pdf/2612.05196v1#page=2) and §8 [2026-12-21 L476](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L476)
found: 2026-12-21
---

## Statement

Fix $q\ge1$ qubits per site of $\mathbb Z^d$ and a family of nonempty finite systems closed under induced restriction. Absorb inverse temperature into the Hermitian interaction $D=\sum_Z D_Z$ with bounded range and $\sup_x\sum_{Z\ni x}\|D_Z\|\le J$ uniformly. Write $\sigma(D)=e^{-D}/\operatorname{Tr}e^{-D}$. Uniformly in each region $\Lambda$, require $\|(\sigma(D+K)-\sigma(D))_X\|_1\le C|X|^a e^{-c\,\mathrm{dist}_1(X,E)}$ for disjoint nonempty $X,E\subset\Lambda$, every Hermitian $K$ on $E$, some $a<\infty$, $C,c>0$. Here the subscript means partial trace to $X$. This is equivalent to trace-norm error $\le\epsilon$ from $\sigma(D)$ for every initial state, $0<\epsilon<1$, $t\ge C'\log(2|\Lambda|/\epsilon)$ under the Gaussian Chen–Kastoryano–Gilyén sampler at inverse temperature one with unit rate per nonidentity on-site Pauli and acceptance $e^{-(z+1)^2/2}$ for frequency $z$.

## Why it works

For the dynamic-to-static direction evolve an observable on the $2r$-neighborhood of $X$, $r=\lfloor\mathrm{dist}_1(X,E)/4\rfloor$. In either Gibbs state the expectation change is at most $C|X||B_{2r}(X)|e^{Ct-cr}$ by cutting the centered generators locally. At a small multiple of $r$ the restricted mixing estimate gives the same approximate scalar in both states. The converse localizes site insertions in a purification and uses entropy transport twice to obtain a uniform entropy contraction.

## Limits

No bound on $K$ inside $E$ is allowed. Only unperturbed induced systems must mix. Normalizing all Pauli rates to total rate one multiplies the time scale by $|\Lambda|(4^q-1)$.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. Decay of covariance in one Wilson state leaves the arbitrary exterior tests unproved. Verify the induced family and the specific generator before comparing rates.
