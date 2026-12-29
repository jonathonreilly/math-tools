---
name: Descent by finite stabilizers of filling flags
does: Uses an auxiliary flag to preserve a chain equivalence after quotienting by an infinite group.
use_when: A contractible parameter should be forgotten equivariantly but averaging over the full group is impossible.
kind: local-to-global
field: Moduli of surfaces and topological conformal field theory
status: proved
checked: Codex derived the chain criterion by splitting the mapping cone and checked failure in bad characteristic.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/costello-tcft-calabi-yau.html §6, DH 3.43–3.46
found: 2026-12-28
---

## Statement

**PROVED** application in DH 3.46, using a **CITED** comparison theorem. Here is a **CHECKED** sufficient chain version. Let a discrete group $G$ act on two bounded-below chain complexes over a field $k$. Suppose each degree on each side is a direct sum over orbits of modules $kG\otimes_{kH} V$, where the stabilizer $H$ is finite of order invertible in $k$ and $V$ is an $H$-module (e.g. an orientation line). An equivariant quasi-isomorphism $f$ remains one on ordinary coinvariants.

One way to achieve this hypothesis is to attach to every generator an equivariant nonempty ordered flag whose first object is a finite set of marks. Require that any group element fixing these marks individually is trivial. The stabilizer of the generator embeds in a permutation group. Check the invertibility condition as well.

## Why it works

**CHECKED** a $k$-linear lift out of $V$ can be averaged over $H$ to make it equivariant, so induction gives a projective $kG$-module. The acyclic cone of $f$ consists of projectives. Starting at its lowest degree, split the surjection onto each cycle space. Its kernel is the next cycle space and is projective by the splitting. This contracts the cone equivariantly, hence also after coinvariants.

**PROVED** in the paper, the marks are filling arc classes. Rigidity DH 3.43 kills the kernel of their permutation action. Retain the flag while projecting away the Teichmüller simplex. The first flag member controls isotropy on both sides, even when the surface has infinitely many mapping classes.

## Limits

The upstairs comparison, identification of quotient chains with coinvariants and filling rigidity must be checked separately. I did not verify those geometric inputs. **CHECKED** in characteristic $p$ the free resolution of the trivial module of $C_p$ mapping to that module fails the conclusion. Its alternating maps $g-1$ and $\sum g^i$ become zero on coinvariants, leaving homology in every positive degree. The target has noninvertible stabilizer.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, no direct use.** A gauge fixing by marks would still need control of the continuous gauge orbit measures and of the norms of the lifts through refinement. Algebraic splittings supply neither.
