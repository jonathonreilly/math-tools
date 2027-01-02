---
name: Reading a commutator with a reference qubit
does: Recover a linear response and its entanglement cost by measuring two product parities.
use_when: Local sequential measurements lose an imaginary interference term or the measurement can record parity without resolving the factors.
kind: comparison
field: Quantum measurement theory
status: proved
checked: Codex checked the sign with YX, the partial-transpose blocks and the compatibility criterion. No experimental calibration checked.
source: https://arxiv.org/pdf/2612.35674v1 Theorem 1, Props. 1–4, 7, Theorem 2, (27)–(31), Apps. A,C pp. 3–8, 12–14, 19–20, 22
found: 2026-12-26
---

## Statement

PROVED. Use independent finite qubit systems with product input $\rho\otimes\sigma$ and product channel $E\otimes F$ (completely positive, trace preserving). On the first system measure a Pauli string $A$ by its two spectral projectors $P_\pm$, using the Lüders update $P_a\rho P_a$. After $E$ measure a Hermitian involution $M$. Put
$$z_A=\operatorname{Tr}M E(A\rho),\quad C_A=P_+\rho P_-,\quad H_A=(C_A-C_A^\dagger)/i.$$
Use $B,N,\sigma,F$ on the other side. The local mean of the outcome product is $\operatorname{Re}z_A$. With a single coarse measurement of $A\otimes B$ and final $M\otimes N$ it is $\operatorname{Re}(z_Az_B)$. Thus the defect from the product of local means is $-\operatorname{Im}z_A\operatorname{Im}z_B$, with $\operatorname{Im}z_A=\operatorname{Tr}M E(H_A)$. Optimizing the absolute defect over final involutions gives
$$\|E(H_A)\|_1\|F(H_B)\|_1\le 4\|C_A\|_1\|C_B\|_1=2\overline{\mathcal N}.$$
Here $\overline{\mathcal N}$ is the outcome-weighted average of $(\|\tau^{T_B}\|_1-1)/2$ immediately after the first coarse measurement. Isometric channels attain the bound.

For one unknown qubit $\sigma,F$, use the reference $|0\rangle,\mathrm{id},A=X,M=Y$. For $B=\sigma_k,N=\sigma_l$ from $X,Y,Z$, the nine product means $c_{kl}$ give
$$[\sigma\otimes I,J(F)]=\frac i2\sum_{k,l}c_{kl}\sigma_k\otimes\sigma_l,\quad
J(F)=\sum_{ij}|i\rangle\langle j|\otimes F(|j\rangle\langle i|).$$
The Hilbert–Schmidt norm is $\|c\|_2$ treating the array as a vector. With $N_0$ independent runs per setting, probability at least $1-\delta$ gives error at most $3\sqrt{2\log(18/\delta)/N_0}$ in that norm for $0<\delta<1$ (CITED Hoeffding plus union bound).

## Why it works

CHECKED. The signed update is the anticommutator divided by two. Take the real part after tensor multiplication. Since $YX=-iZ$ the reference contributes $-i$, so the global product reads out the positive imaginary part. Orthogonality of Pauli tensors gives the inversion. Partial transpose of each unnormalized parity output leaves its positive diagonal blocks in the original parity space and puts a Hermitian off-diagonal matrix in the opposite space. Its singular values are those of $C_A\otimes C_B$ each twice, allowing adjoints and transpose. This gives the negativity formula, including zero-probability outcomes by positivity. Use the sign observable of each output and trace-norm contraction on Hermitian inputs.

PROVED criterion in any finite dimension. In a $\sigma$ eigenbasis the $(i,j)$ block of the commutator is $(s_i-s_j)F(|j\rangle\langle i|)$. Vanishing is equivalent to $F=F\circ\mathcal P_\sigma$ where $\mathcal P_\sigma$ pinches by distinct eigenvalues including zero. This is exactly compatibility with recording those eigenvalues without changing the channel on any input. Indeed, use $F(\Pi_k\,\cdot\,\Pi_k)$ for the instrument in one direction. Conversely its Kraus operators have sum of squares $\sum_r K_{kr}^\dagger K_{kr}=\Pi_k$, so each kills the complementary space.

## Limits

ARGUED. Reading the individual spins and multiplying the recorded signs destroys the effect. The commutator criterion retains arbitrary coherence inside a degenerate eigenspace. Exact compatibility can be ill-conditioned near degeneracy. For an identity channel, an arbitrarily small nonzero polarization still changes the pinching from identity to complete dephasing.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct gap bound. A parity comparison could test missing antisymmetric blocks in a replica calculation. On a tracial state every commutator here vanishes even for identity dynamics, where there is no contraction. That falsifies any gap argument from small defect alone.
