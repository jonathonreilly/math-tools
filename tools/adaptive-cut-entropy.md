---
name: Adaptive product approximation from mean cut entropy
does: Turn an average of bipartite entropies into a bound on approximate product rank.
use_when: A pure quantum state has inexpensive random cuts but the best bases vary with the cut.
kind: bound
field: Quantum information
status: proved
checked: Pair weights, branch accounting and rank truncation by Codex (hand check)
source: https://hexagonmath.org/2612.09520v1 §§3–5, especially the pairing and one-site results in §3
found: 2026-12-29
---

## Statement

PROVED. Take a unit pure tensor-space vector on $n\ge1$ complex sites of dimensions in $[1,d]$, integer $d\ge2$. Let $E$ be the average von Neumann entropy in bits of the reduced state over **all** $2^n$ subsets. There is an orthonormal product basis obtained by measuring in order, with each basis depending on previous outcomes, whose squared coefficients have Shannon entropy at most
$$B=n[h_2(a)+a\log_2(d-1)],\qquad a=\min(1-1/d,500E/n),$$
with $h_2$ binary entropy. CHECKED consequence. For $0<\epsilon<1$, retaining at most $2^{B/\epsilon^2}$ product terms gives Euclidean error at most $\epsilon$ without renormalizing.

## Why it works

PROVED. Pair consecutive Schmidt branches at the next site in decreasing probability order. For a positive pair with normalized amplitudes $s,t$, test the Schmidt basis and the columns of
$\left(\begin{smallmatrix}t&s\\ i^k s&-i^k t\end{smallmatrix}\right)$ for $k=0,1,2,3$.
Distinguishability on a complementary subsystem pays in the original basis. Otherwise fidelity gives a large cross term on the other subsystem, exposed by a phase. Choose **after** summing over complementary cuts. For each pair the average Holevo gain in bits is at least the smaller original probability divided by $180\ln2$.

CHECKED. The rotated outcomes have conditional weights $2s^2t^2,s^4+t^4$. The sum of smaller pair masses dominates half the mass outside the largest Schmidt weight, by monotone ordering (include a possible leftover). A favored outcome in the first pair misses at most twice that outside mass. Therefore its failure probability costs at most $720\ln2<500$ times the expected entropy drop. Drops telescope along the tree. Bound conditional entropy by the truncated $d$-ary entropy curve and use concavity. Finally discard coefficients with surprisal above $B/\epsilon^2$ by Markov, treating zero entropy directly.

## Limits

I did not rederive the two-vector fidelity constants or the unitary coefficient bounds. High local dimension, fixed nonadaptive bases or control only of geometrical cuts can each spoil the conclusion.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, failed as a general consequence of a geometric area law. A tensor of neighboring Bell pairs costs one bit per cut pair, hence $n/4$ bits on average over all subsets even in one dimension. Try only after removing short-range pairs and checking all-subset entropy and representation dimensions uniformly.
