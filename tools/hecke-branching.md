---
name: Orthogonal Hecke branching by Schur weights
does: Factor a type A Hecke Fourier matrix into small orthogonal changes of path indices even when individual generators expand norms.
use_when: A multiplicity-free tower has a positive trace decomposition and a basis indexed by successive coset choices.
kind: algebraic
field: Representation theory
status: proved
checked: CHECKED (Codex) by tracing the weight ratios and checking both rank-two columns. No full quantum circuit or precision analysis replayed.
source: https://github.com/Alphoenixx/preprints/blob/cd08b3e1592051bd19cf9b5c48a28e4982e893f7/preprints/An-Efficient-Quantum-Fourier-Transform-over-Finite-General-Linear-Groups-December-25-2026/paper.pdf pp. 12–13, §2.5, pp. 30–32, Lemmas 8.1–8.2
found: 2026-12-28
---

## Statement

PROVED. For $m\ge1$, real $Q>1$, use the type A Hecke algebra with braid relations and $T_i^2=1+(\sqrt Q-1/\sqrt Q)T_i$. Write $T_w$ for reduced products, orthonormal for the trace taking the identity coefficient and $T_w^*=T_{w^{-1}}$. In orthonormal standard tableau bases write $\pi_\alpha$ for the real Young representations and
$$c_\alpha=Q^{-\sum_i(i-1)\alpha_i}\prod_{\square\in\alpha}\frac{Q^{h(\square)}-1}{Q-1}$$
with hook lengths $h$. The matrix with columns $(c_\alpha^{-1/2}\pi_\alpha(T_w)_{s,t})_{\alpha,s,t}$ factors, apart from index changes, into $m(m-1)/2$ controlled orthogonal layers of dimension at most $m$. CITED inputs are the trace formula and branching by removing a box.

## Why it works

PROVED. Write $w=g_jw'$ with $j=w(m)$, $g_j=s_j\cdots s_{m-1}$, $g_m=1$, $w'\in S_{m-1}$. For shape $\mu$ of size $m-1$, append one box to $u$ of shape $\mu$ to get $u+\alpha$. The branching matrix from $(j,u)$ to $(\alpha,t)$ is
$$D_{(\alpha,t),(j,u)}=\sqrt{c_\mu/c_\alpha}\,\pi_\alpha(T_{g_j})_{t,u+\alpha}.$$
CHECKED. Lengths add. Composing the full transform with the inverse smaller transform exposes $D$ as a unitary block at fixed second tableau. For $j<m$ first recurse on the tableau without its last entry. For two intermediate shapes $\mu,\nu$ mix common predecessors $\beta$ into common successors $\alpha$ by
$$\sqrt{c_\mu c_\nu/(c_\alpha c_\beta)}\,\pi_\alpha(T_{m-1})_{(\beta,\nu,\alpha),(\beta,\mu,\alpha)}.$$
Use the same earlier filling in each chain. If $r$ is the content of the last added box minus that of the preceding box (content is column minus row), the diagonal entry before scaling is $a(r)=(\sqrt Q-1/\sqrt Q)/(1-Q^{-r})$, the exchange entry $\sqrt{1+a(r)a(-r)}$. When $\mu=\nu$ add the $j=m$ column $\sqrt{c_\mu/c_\alpha}$. The smaller normalization cancels the extra factor $\sqrt{c_\nu/c_\beta}$. The first stage and composite are unitary, so each real mixing block is orthogonal. At rank two the columns are $(\sqrt Q,-1),(1,\sqrt Q)$ divided by $\sqrt{Q+1}$.

## Limits

CHECKED. The generators themselves have norm $\sqrt Q$. Normalizing each independently loses the trace identity. Layer count excludes controls and implementation cost. The larger finite-group transform needs further representation-theoretic inputs.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED consider normalization before estimating a spin recoupling product. Orthogonality alone preserves the norm, so it cannot give contraction. A repeated channel with singular value one kills that approach.
