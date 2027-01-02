---
name: Coherent difference flags with entropy cost cancellation
does: Reveal a charge difference and choose the better processing direction without paying the apparent dephasing loss.
use_when: A bipartite state is block diagonal in a difference but may retain coherence between equal-difference sectors.
kind: construction
field: Quantum information
status: proved
checked: Codex checked the subtraction isometry, entropy cancellation and fixed-sign condition. Asymptotic protocols taken as cited.
source: https://arxiv.org/pdf/2612.37471v1 Theorem 1 and Appendix B.1–3, (B1)–(B3), PDF pp. 2 and 7–8
found: 2026-12-29
---

## Statement

PROVED · Finite sector form. Let a bipartite density \(\sigma\) have local orthogonal charge decompositions \(x,y=0,\ldots,K\). Suppose \(\sigma=\bigoplus_\delta p_\delta\sigma_\delta\) by \(\delta=y-x\). In each block suppose local marginals are mixtures of normalized identities on their charge spaces, with common weights \(p(x\mid\delta)\) for \(x\) and \(x+\delta\), and both local space dimensions given by the same nondecreasing function \(d(x)\). Use entropy in bits. Write \(I_R=S(A)-S(AB)\) and \(I_C=S(B)-S(AB)\) on the indicated state.

Coherently copy \(y\) to a register \(C\) on Bob's side, transfer it by state merging to Alice, then subtract \(x\) modulo \(2K+1\) on \(C\). With signed cost \(c=S(AC)-S(A)\) after the transfer, the net signed yield satisfies
\[
\sum_\delta p_\delta\max(0,I_R(\sigma_\delta),I_C(\sigma_\delta))-c
\ \ge I_R(\sigma)+\mathbb E\!\left[(\log_2(d(y)/d(x)))_+\right] ,
\]
where the positive part is **inside** the expectation.

## Why it works

CHECKED · After subtraction each block carries a single distinct label, so reading it preserves all coherence inside. The \(AC\) entropy is \(H(\delta)+\sum p_\delta S((\sigma_\delta)_A)\), while \(S(AB)=H(\delta)+\sum p_\delta S(\sigma_\delta)\) initially. Hence \(\sum p_\delta I_R(\sigma_\delta)-c=I_R(\sigma)\). Block marginal entropies have identical mixing terms. The dimension difference has fixed sign in each block, justifying the positive part inside. The source uses two modes per party with \(d(x)=x+1\).

## Limits

CITED · State merging and one-way hashing are asymptotic results. The accounting may require an entanglement seed. Do not silently clip a negative rate before paying for transfer. Infinite sectors require a cutoff argument. Measuring both charges directly can destroy the gain.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No direct use seen. Electric flux sectors may have internal multiplicities and signed entropy differences do not sum the powers of transfer eigenvalues. Test identical sector labels with two distinct neutral eigenvalues first.
