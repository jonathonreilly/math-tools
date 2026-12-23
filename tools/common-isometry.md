---
name: A common isometry for equivariant coefficient functions
does: Replace a change of measure by one isometry on all equivariant inputs with square-root error.
use_when: A channel average is known uniformly with ancillas but pointwise densities may be singular.
kind: comparison
field: Compact groups and quantum information
status: proved
checked: CHECKED by Codex for the minimax quantifiers, the representation embedding and the two-error bound. Purification results are cited.
source: [117 · isometry and multiplication lemmas](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000117-two-weak-make-one-strong/tex/adaptive.tex#L7-L88)
found: 2026-12-22
---

## Statement

**PROVED.** Let $G$ be compact with Haar probability $dg$, $\mu$ a probability on $G$, $\rho$ continuous unitary and finite dimensional, $Q$ a nonnegative integer, and $U=(1\oplus\rho\oplus\bar\rho)^{\otimes Q}$ on $X$. Let $V$ be the span of its matrix entries in $L^2(dg)$. Assume that the two channels averaging $A\mapsto U(g)AU(g)^*$ under $\mu,dg$ differ in diamond norm by at most $2\epsilon$. Equivalently, with any finite ancillary space and joint input state, output trace distance (half trace norm) is at most $\epsilon$.

Write $R:V\to L^2(\mu)\oplus V$ for evaluation of the continuous representative in the first summand. There is **one** isometry $J$ into that space such that for any finite-dimensional $H$ and $\phi\in V\otimes H$ with $\phi(hg)=S(h)\phi(g)$ for some unitary representation $S$,
$$
\|((R-J)\otimes I_H)\phi\|\le\sqrt{2\epsilon}\,\|\phi\|.
$$

## Why it works

**PROVED.** For $\phi(g)=(U(g)\otimes I)\psi$, $\|\psi\|=1$, the two functions purify the respective output states. **CITED** Fuchs–van de Graaf and Uhlmann give a contraction $W:V\to R(V)$ with real overlap $\operatorname{Re}\langle R\phi,W\phi\rangle\ge1-\epsilon$ for this input. Using the contraction ball makes minimax available. The overlap is bilinear in $W$ and the reduced density of $\psi$ on $X$. Every density admits a purification. Finite-dimensional minimax therefore yields a common $W$. Complete it as $J=(W,\sqrt{I-W^*W})$.

**CHECKED.** Restrict $S$ to the span of the values of $\phi$. Matrix entries against $\phi(h)$ are coordinates of $\phi(gh)$, hence in $V$ by right translation. Schur orthogonality places each irreducible in $U$ and an ancilla supplies multiplicities. Intertwining with that enlarged representation gives the bound. For pointwise unitary multiplication $M$ preserving the required class on a particular input and output, extend it by identity on the second summand. Insert $R$ on both sides to bound $\|\widehat M J\phi-JM\phi\|\le2\sqrt{2\epsilon}\|\phi\|$.

## Limits

No operator norm bound for $R-J$ on arbitrary functions follows. A discrepancy for one scalar coefficient is weaker than the hypothesis. If successive multiplications cost this much, errors can grow linearly. The full note's further computational conclusions were not checked.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** At a separator test the conditional holonomy channel on a fixed finite spin range, with the exterior indices retained as ancillas. Kill the proposal if the channel stays a fixed distance from Haar for smooth backgrounds, if a multiplication exits the spin range, or if the sum of square-root errors grows with refinement. A selected spin range alone misses high-spin multiplicity.
