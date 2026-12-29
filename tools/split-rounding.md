---
name: Rounding an approximate separator between standard subspaces
does: Turns two Hilbert–Schmidt leakage bounds into an exact intermediate factorial type I subspace.
use_when: A complex-linear separator is accessible but the inner and outer constraints are real subspaces.
kind: construction
field: Operator algebras and modular theory
status: proved
checked: CHECKED by Codex the projection rounding, ideal membership and center removal. Type I characterization used as cited.
source: https://arxiv.org/pdf/2612.41085v1 §§2–3, Thm. 2.4, Lemmas 3.18–3.19, Thm. 3.20(b), pp. 4, 12–15
found: 2026-12-26
---

## Statement

**PROVED.** Let $K\subseteq H$ be closed real subspaces of a separable complex Hilbert space. Both are standard, meaning $M+iM$ dense and $M\cap iM=0$. Put $M'=(iM)^{\perp_{\mathbb R}}$, $Z(M)=M\cap M'$ and let $E_M$ be real orthogonal projection. Assume $K\cap H'=0$. Suppose a complex-linear positive contraction $c$ satisfies
$$(1-c)E_K,\quad c(1-E_H)\in S_2$$
on the real Hilbert space, where $S_2$ denotes Hilbert–Schmidt. Then some standard $K\subseteq L\subseteq H$ has $Z(L)=0$ and its bosonic Weyl algebra on symmetric Fock space is type I. Equivalently here one can require $[E_L,i]\in S_2$ together with zero center (Thm. 2.4).

## Why it works

**CHECKED.** Cut $c$ at $1/2$ to get $q$. Each leakage norm increases by at most two by scalar spectral calculus. For $X=H\ominus_{\mathbb R} K$, put $D=E_K+E_XqE_X$. Then $B=E_Xq(1-E_X)$ is Hilbert–Schmidt by splitting $1-E_X$ into $E_K$ and $1-E_H$. Now $D-D^2=BB^*$ and $D-q$ is Hilbert–Schmidt by the same block split. Cut $D$ at $1/2$ to get $p$. Since $|\mathbf1_{[1/2,1]}(t)-t|\le2t(1-t)$, $p-D$ is trace class. Thus $K\subseteq M=\operatorname{ran}p\subseteq H$ and $[p,i]$ is Hilbert–Schmidt. It acts by $-i$ on $Z(M)$, which must be finite dimensional.

Add finitely many vectors from $H$ to $M$ to get $N$ with $K\cap N'=0$. Indeed the functionals $\operatorname{Im}\langle\cdot,h\rangle$ for $h\in H$ separate the finite space $K\cap M'$. The center of $N$ remains finite by finite-rank change. Take $L=K\oplus_{\mathbb R}(N\ominus_{\mathbb R}(K+Z(N)))$. Then $N=L+Z(N)$, $L\cap Z(N)=0$ and $L$ has zero center, since $L$ pairs symplectically to zero with $Z(N)$. Standardness follows from the sandwich. Apply the CITED type I criterion.

## Limits

No estimate on a time generator follows. I did not reprove the quasi-free equivalence theorem or the paper's strict comparison with modular nuclearity. A common central direction would obstruct the conclusion.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — Failed as a gap criterion. The hypotheses never mention time. On a fixed split pair one can assign a positive operator with eigenvalues $1/n$ on an orthonormal sequence without changing either leakage. This tests the abstract inference only. Relating an actual interacting phase to time-translated subspaces would be another hypothesis.
