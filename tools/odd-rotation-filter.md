---
name: Positive spectral filtering by odd rotations
does: Approximate a linear spectral mass by a classical mixture of squared odd-amplitude rotations with a dyadic query bound.
use_when: Only forward and inverse calls to an exact block encoding are available and postselection squares the spectrum.
kind: construction
field: Quantum algorithms
status: proved
checked: Codex checked the reflected Fourier identity, truncation and groupwise thinning constants. No oracle implementation or lower bound replay.
source: https://github.com/gjf-web/Jinfu-Gu-Research/blob/d16b2c87cd597f5d0a184f58314d3bf1092e336b/papers/block-state-recovery.pdf §2, (2)–(4), Lemma 1, pp. 2–3
found: 2026-12-28
---

## Statement

**PROVED.** Given a density matrix $\rho$ on dimension $d$ encoded as the clean block of a unitary $U$ with block $\rho/\alpha$ ($\alpha\ge\|\rho\|$, clean ancilla available), allow $U,U^\dagger$ and free known operations. For $0<\beta<1/8$, $A=16\alpha/\beta$, $\eta=\beta/1024$, integer $J\ge1$, put
$$
 h_J(x)=A\sum_{1\le j\le J,\ j\ {\rm odd}}\frac{16\sin^2(j\arcsin(x/A))}{\pi(4j^2-1)}.
$$
For $0\le x\le\alpha$, $x\le h_\infty(x)\le(1+\beta/16)x$, $0\le h_\infty-h_J\le2A/J$. One randomized sweep produces a flagged state with unnormalized masses in the eigenbasis between $(1-10\eta)\eta h_J(x_i)$ and $\eta h_J(x_i)$, at cost $O(J+\sqrt{AdJ})$ calls.

## Why it works

**CHECKED.** Subtract the cosine expansions of $|\sin t|$ and $|\sin(\pi/2-t)|$ and add one. Even frequencies cancel, giving $h_\infty(x)=A(1+x/A-\sqrt{1-(x/A)^2})$. Each coefficient without $A$ is at most $2/j^2$. Dilute the block to $\rho/A$. Alternating the two clean-space reflections gives odd sine amplitudes. Acting on half a maximally entangled state and keeping the acted-on side yields squared masses divided by $d$.

In each nonempty dyadic group $[L,2L)$ let $b_L$ be the sum of coefficients including $A$ and draw $j$ proportionally. Then $b_L\le2A/L$. For raw success $p$, set $f=\eta d b_L$. Since $\sin^2(jt)\le jt\le4Lx/A$, $fp\le8\eta$. Thin by amplitude $\sqrt f/l$ for the smallest positive odd $l\ge\sqrt f$, then amplify $l$ times. The result is between $(1-fp)fp$ and $fp$ by the sine bounds on this interval. Earlier groups cost at most $2\eta$ success probability in total. Return the first success and sum $2L(\sqrt f+2)$ geometrically.

## Limits

The flag is essential. Averaged unnormalized masses are guaranteed. Keeping the reference instead transposes the state. Raw uniform truncation costs $2Ar/J$ for rank $r$, which can be useless in large dimension. Only exact blocks are covered.

## Tried on

- Yang–Mills (2026-12-28) · **CHECKED, conditional test.** For a positive trace-class contraction $F$ with finite $\mathrm{Tr}\sqrt F$, scalar bounds with $\alpha=1$ yield $\mathrm{Tr}(h_\infty-h_J)(F)\le\sqrt{2A(1+\beta/16)/J}\,\mathrm{Tr}\sqrt F$ by the geometric mean. For $F=T^D/\|T^D\|$, reject a cutoff-independent degree if the shorter-time trace diverges or bounding the oscillatory traces needs absolute monomial sums. **ARGUED** no advantage yet over direct transfer estimates.
