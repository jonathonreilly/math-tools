---
name: Exposing hidden Jordan blocks in a weight tail
does: Detect semisimplicity of a nilpotent-parameter connection by testing residues of stable submodules.
use_when: Multiplication by the parameter raises weights, so a bad vector disappears in the original residue.
kind: algebraic
field: p-adic Hodge theory
status: proved
checked: CHECKED here over a characteristic-zero field, including a two-generator failure of the whole-module test
source: https://arxiv.org/pdf/2612.36425 §3, Prop 3.6 and Cor 3.7, pp. 9–11
found: 2026-12-27
---

## Statement

PROVED, field case. Over a characteristic-zero field $K$ let $D$ be a finite-dimensional $K$-space with $t^N=0$ on it, $N\ge1$, and $\phi t-t\phi=t$. Then $\phi$ is diagonalizable over $K$ with integer eigenvalues iff on every $(t,\phi)$-stable subspace $W$ it is diagonalizable with integer eigenvalues on $W/tW$.

## Why it works

CHECKED. Use $W=D$ first. On $t^iD/t^{i+1}D$ the eigenvalues are drawn from those of the residue shifted by $i$, by the commutator. This gives a generalized eigenspace decomposition over $K$. If weight $m$ has a Jordan block, take $W=\bigoplus_{b\ge m}D^{\mathrm{gen}}_b$. Since $t$ raises the generalized weight exactly one whenever its image is nonzero, the whole weight-$m$ summand injects into $W/tW$, contradicting semisimplicity there. The converse follows by restriction and quotient.

For a complete torsion-free $K[[t]]$ module finite free over the ring, with a connection satisfying the Euler rule $\phi(fv)=tf'v+f\phi(v)$, apply the finite argument to all truncations if every stable submodule has split integral residue. Lift each eigenvector by taking the matching component of any lift at the next stage. Completeness gives genuine vectors, and a lifted residue basis is a basis by invertibility modulo $t$.

## Limits

CHECKED counterexample to a weaker test. Take $te=f$, $tf=tg=0$, $\phi e=0$, $\phi f=f$, $\phi g=g+f$. The residue of $D$ splits, but $\langle f,g\rangle$ exposes the defect. I did not verify the geometric correspondence or the full projective-module classification.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. Self-adjoint transfer already excludes Jordan blocks. Control near the leading eigenvalue is a different question.
