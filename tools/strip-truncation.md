---
name: Low-energy truncation of trace products with time buffers
does: Recover limits of full traces from bounded-energy matrix elements with a controlled tail.
use_when: Each insertion has positive propagation time on both sides and the state space grows with the cutoff.
kind: decay-and-gaps
field: Transfer matrices
status: proved
checked: CHECKED the separate one-insertion estimate, rank count and product telescoping (assistant)
source: https://hexagonmath.org/pdf/2612.07482v1 Lemma 5.3, (5.19), Definition 7.2 and Lemma 7.3, §§5.3 and 7
found: 2026-12-26
---

## Statement

PROVED in a sector decomposition. CHECKED sufficient operator version. Let $U_N$ be self-adjoint finite-dimensional contractions, $p\ge1$ fixed and $X_i=U_N^{j_i}B_iU_N^{j_i}$, with integer $j_i\ge sN$, $s>0$, and $\|B_i\|_{HS}\le C$. Suppose for some $0<t\le2s$ that $\operatorname{Tr}|U_N|^{tN}\le L$ uniformly. Take $P$ to retain $|\lambda|\ge e^{-D/N}$, $D>0$. Its rank is at most $Le^{tD}$. In $\operatorname{Tr}(X_p\cdots X_1)$ compress each factor to $PX_iP$. The absolute change is at most
$$C\sqrt L\, e^{-sD}\quad(p=1),\qquad 2p C^p e^{-sD}\quad(p\ge2).$$
If along unbounded $D$ the retained subspaces eventually have fixed finite labels with convergent matrix entries of each compressed factor, the full trace converges.

## Why it works

CHECKED. Outside $P$, $\|U_N^{j_i}(1-P)\|\le e^{-sD}$. For $p=1$ use cyclicity and pair $B_1$ in Hilbert–Schmidt norm with $(1-P)U_N^{2j_1}$, spending one buffer in operator norm and one in Hilbert–Schmidt norm. For $p\ge2$ each difference costs at most $2Ce^{-sD}$ in Hilbert–Schmidt norm. Pair with a second factor and bound the rest in operator norm. Send $N$ to infinity at fixed $D$ first.

PROVED in Lemma 5.3. Reflect the strip to write its squared norm as a two-insertion trace. A transverse reflection with phases confined away from the insertion controls that trace by a separated four-point function.

## Limits

This argument requires an actual uniform trace budget. I did not verify the six-vertex low-energy classification or Gaussian limits imported in §1.5. Modes with negative eigenvalues must be retained by modulus.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Open. Apply to normalized Wilson transfer matrices on rectangular tori. A fixed physical buffer and a shorter trace bound control multiplicity in the tail. A second mode approaching one still evades contraction. See [the combined test](one-cube-trace.md).
