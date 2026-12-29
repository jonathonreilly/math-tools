---
name: Palette parity encoding of a hidden color
does: Convert endpoint color data into four conditional errors and an exact Ingleton deficit.
use_when: Two observations together isolate a choice which either observation barely reveals.
kind: construction
field: Information theory
status: proved
checked: CHECKED by Codex by counting the mask fibers
source: https://hexagonmath.org/2612.09559v1 pp. 1–2 and 8–10, Proposition 2.7 and Lemma 2.9
found: 2026-12-28
---

## Statement

**PROVED.** Let \(X,Y,Z\) be finite random variables, \(Z\in[d]\), with palettes satisfying \(P_X\cap Q_Y=\{Z\}\) almost surely. Take an independent uniform binary \(d\)-vector \(U\) and put \(V=U+e_Z\) modulo two. Let \(r_F\) reveal coordinates outside \(F\) and the parity inside. Set \(A=(X,r_{P_X}(U)), B=(Y,r_{Q_Y}(U))\). Then
\[
 I(U;V)=d\log2-H(Z),\qquad
 I(U;A|V)=I(V;A|U)=I(X;Z)
\]
and similarly for \(B,Y\). For \(\Delta=I(U;V)-I(U;V|A)-I(U;V|B)-I(A;B)\),
\[
 \Delta=H(Z)-I(X;Z)-I(Y;Z)-I(X;Y).
\]

## Why it works

**CHECKED.** Either mask alone is independent of the triple. The reports from \(V\) just toggle the parity. Given \(U\), learning \(V\) is learning the color. Given either endpoint report \(A\), the compatible \(U\)'s number \(2^{|P_X|-1}\), and the two reports identify \(U\) since only one coordinate can remain hidden. Thus \(H(A,B)=H(X,Y)+d\log2\). Substitution gives the formula. On an edge partition into induced matchings take a uniform edge and the two incident color sets. A second common color would make that edge a forbidden cross edge.

## Limits

This uses an independent mask. A common color alone does not make the sampled support a matching. The quantitative converse for all small errors was not replayed.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. Center parity on the lattice obeys constraints and has no supplied independent mask with one flipped coordinate.
- **ARGUED** Sharp Ingleton stability and the Ruzsa–Szemerédi graph problem (2026-12-28) — the paper relates sharpness in this model to more than square-root many linear-sized induced matchings by a fixed power. Existence remains open in this argument.
