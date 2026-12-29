---
name: Charging visible wall entropy to occupied volume
does: Suppress exponentially infrequent enclosing shapes while bounding the information cost of the remaining walls by their density.
use_when: An entropy bound for a dilute contour field loses a logarithm of its inverse density.
kind: multiscale
field: Statistical mechanics
status: proved
checked: Codex checked the monotone threshold procedure, covering sum and finite-shape entropy
source: https://mathpreprints.org/MGTJT.GJFMH/v2.pdf §3.2 and Lemmas 3.3, 3.6, 3.8, pp. 7–9
found: 2026-12-26
---

## Statement

PROVED in the paper's wall geometry. CHECKED sufficient abstract hypotheses. Consider a stationary family of disjoint finite connected walls on \(\mathbb Z^d\), \(d\ge2\), with fixed finite-range adjacency. Distinguish one translation-covariant anchor per wall. There are at most \(C_0^n\) anchored shapes of size \(n\), each with a filled hull of size at most \(n^d\). Assume nested or disjoint hulls, with a wall hidden whenever it is enclosed by a selected hull (including its own). For \(a>\log C_0\) one can select shapes to hide such that
\[
 P(0\text{ in selected hulls})\le\sum_{n\ge1}n^d C_0^n e^{-an},
\quad
 H(\xi_0)\le (a+1)P(0\text{ on a visible wall}),
\]
where \(\xi_0\) is the visible shape anchored at zero or an empty symbol. The anchor process therefore costs at most this much entropy per site in nats.

## Why it works

PROVED. Enumerate the shapes. Repeatedly select the first unselected shape whose still-visible anchor probability is below \(e^{-a n}\). Selecting can only decrease other probabilities. A qualifying shape cannot wait forever because only finitely many names precede it. Any shape that survives has probability at least the threshold by continuity from above.

CHECKED. Count each selected shape only where visible when added. An already hidden instance has its hull inside an earlier selected one. Iterating strictly decreasing selection times terminates. Translation invariance charges at most \(n^d e^{-an}\) coverage per shape. For surviving probabilities \(p_s\), entropy of the empty atom is at most \(\sum p_s\), while \(-p_s\log p_s\le a|s|p_s\). The sum of \(|s|p_s\) equals visible density by disjointness.

PROVED companion cut trick (Lemma 3.6). For nonnegative layer losses \(V_i\) and reserve \(R>0\), put \(U_j=R+\sum_{i=j}^{M+1}V_i\). If \(U_2/R<(1+c)^{\lfloor(M-2)/2\rfloor}\), some \(2\le j\le M-1\) has \(V_j+V_{j+1}\le c U_{j+2}\), since otherwise alternate tails grow by \(1+c\) at every step. A polynomially small reserve suffices for fixed \(c>0\) and large \(M\).

## Limits

This controls entropy of anchors. To encode a phase partition one still needs few labels per visible wall site and negligible boundary data. The paper treats infinite walls separately by boundary-rooted counting. A probability threshold on the **original** law without updating visibility need not control the final entropy.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED Open for a gauge-covariant collar construction. First check whether the cost can be localized on connected sets with a size-dependent code. CHECKED in copied-link-obstruction. To charge raw copying, anchoring each new component from the first untouched path suffices, even without hiding. No suppression of genuine Wilson excitations follows.
