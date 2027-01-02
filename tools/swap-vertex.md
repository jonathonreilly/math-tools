---
name: A signed swap bound anchored at one vertex
does: Bound a zero-sum quadratic form of swap energies by a diagonal cost on a star.
use_when: A signed graph Laplacian factors into centered columns but swap energies need not have negative type.
kind: comparison
field: Quantum spin systems
status: proved
checked: Gram identity and two-singlet sharpness test by Codex (hand check)
source: https://hexagonmath.org/2612.09517v1 §10, vertex inequality, sharpness and factorized version
found: 2026-12-29
---

## Statement

PROVED. On $(\mathbb C^p)^{\otimes V}$, finite $V$, integer $p\ge2$, let $P_{ij}$ exchange tensor positions, $P_{ii}=I$. Put $e_{ij}=\langle\psi,(I-P_{ij})\psi\rangle$ for any vector. For $k\in V$, $u\in\mathbb R^V$ with $\sum u_i=0$,
$$\sum_{ij}u_i u_j e_{ij}\le p\sum_i u_i^2e_{ik}.$$
For a real symmetric signed weight $b$ with Laplacian $L_b=RR^T$ and columns of $R$ indexed by $V$, this gives $-\sum_{ij}b_{ij}e_{ij}\le p\sum_{ik} R_{ik}^2 e_{ik}$.

## Why it works

CHECKED. Set $X_i=(I-P_{ik})\psi$. With $c$ a basis configuration and $a,b$ single-site labels, let $Y_i(a,b,c)=1_{c_i=a}X_i(c[i\gets b])$. The real Gram entries of $Y$ are $p\|X_i\|^2$ on the diagonal and $\operatorname{Re}\langle X_i,P_{ij} X_j\rangle$ elsewhere, by matching $c_i=c_j$. Add twice the real Gram of $X$. For distinct $i,j,k$, the two oriented three-cycles in the expansion have identical real expectation and cancel. The result is
$$2(e_{ik}+e_{jk}-e_{ij})+2p\,1_{i=j}e_{ik}.$$
This also holds for repeated indices since $X_k=0$. Apply Gram positivity and cancel the two one-index terms. For the second form, $R^T{\bf1}=0$ follows by taking its squared norm. Sum the first inequality over columns.

## Limits

CHECKED sharpness at $p=2$. Use normalized singlets on pairs $(0,1),(2,3)$ and a separate pure qubit at site 4. With $u=(1,1,-1,-1,0)$ and $k=4$, pair energies are 2 within singlets and $1/2$ across them or to site 4. The ordered left sum is 4 and the unscaled star cost 2. I did not check the subsequent coloring algorithm.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, open as a local test. On fundamental SU(2) legs $I-P$ is twice the singlet projector. Try this on a signed combination of recoupling terms after site integration. Reject a dimension-free claim if blocking requires treating an unbounded spin as a single tensor site. A fixed-leg inequality does not bound the trace.
