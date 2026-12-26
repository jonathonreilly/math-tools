---
name: A cycle perturbation invisible to all subset entropies
does: Separate maximum edge-extension entropies even when every subset entropy of the input agrees.
use_when: An entropy comparison tries to reconstruct a joint law on a loopy graph from a table of entropy numbers.
kind: counterexample
field: Information theory
status: proved
checked: Codex checked the alphabet, additivity, marginal cancellation and strict derivative.
source: https://hexagonmath.org/2612.08224v1 §5, forest criterion and switch construction
found: 2026-12-26
---

## Statement

PROVED. Let $F,G$ be finite simple graphs without isolates and with at least one edge, with a homomorphism $F\to G$. For a finite joint input $X$ on vertices of $G$, let $M_\phi$ maximize joint entropy of variables on $F$ with each edge law copied from the corresponding image edge under $\phi$. Use separate variables even at repeated images. For each $\phi$, all subset entropies of $X$ determine $M_\phi$ for all inputs iff $F$ is a forest. Otherwise one pair of exchangeable inputs with uniform sixteen-letter coordinates and equal subset entropies gives different maxima simultaneously for every $\phi$.

## Why it works

CHECKED. Use bits. In $B_j$ give each vertex a fresh fair switch plus a uniform $j$-bit string. Vertices whose switches are on use one shared string. Each other vertex uses its own private string. Switches and the source strings are independent. Any $k$ coordinates have entropy $k+j(k/2+1-2^{-k})$. Thus $P_+=B_0\otimes B_2$ and $P_-=B_1\otimes B_1$ agree. Extension maxima add by subadditivity and independent optimizers.

For $n=|V(F)|$, $M_\phi(B_j)=jn/2+U(j)$ where $U(t)=\max_q[H(q)+t E_q c(S)]$, $q$ ranging over subsets whose indicators on each edge are independent fair bits. Indeed one fresh string per component of $F[S]$ and per off vertex attains the conditional maximum. For a shortest cycle with vertices $C$, perturb uniform $q$ by $\epsilon(-1)^{|C|-|S|}$ on $S\subseteq C$, zero elsewhere. Every edge marginal is unchanged. On these subsets $c(S)=|S|-e(F[S])+1_{S=C}$, so the derivative of expected component count is one while that of entropy vanishes. The optimizer $q_1$ at one therefore has $H(q_1)<n$. Evaluating at $q_1$ gives $U(0)+U(2)-2U(1)\ge n-H(q_1)>0$. For forests sampling children independently given parents attains the edge entropy sum minus $\sum_v(\deg v-1)H(X_{\phi(v)})$.

## Limits

ARGUED. Even the full entropy vector can miss feasibility costs. The argument preserves edge laws during the switch perturbation, while the two final inputs agree on entropy numbers. It does not assert that those inputs have identical edge laws.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — useful negative test for the pressure comparison. Put the four-cycle perturbation on the first proposed coarse loop. If a scheme keeps only subset entropies, require a separate argument ruling out this ambiguity for its Wilson marginals. The graph example alone does not decide the four-link problem.
