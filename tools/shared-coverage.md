---
name: Coverage amplification by a shared displacement list
does: Upgrades conditional probability floors with moving exceptional sets to a smaller exceptional set after mixing.
use_when: Many images of a high-entropy starting point see the same cheap random continuation.
kind: local-to-global
field: Information theory and sieves
status: proved
checked: Codex checked the list threshold, the conditioning order and the entropy constants by hand. No full schedule replay.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-Step-Walks-on-Gaussian-Primes-September-26-2026/paper.pdf §5, coverage transfer, and §6, backward induction
found: 2026-12-26
---

## Statement

**PROVED.** Take $k\ge1$ pairs of homomorphisms $\phi_{j,\pm}$ from a free abelian lattice into finite abelian groups of sizes $p_j\in[T,2T]$, $T\ge2$. Write $L=k^{-1}\sum_j\log p_j$. Use $c$ for a signed coordinate and $p$ for its size. A law has coverage $(t,b)$ if fewer than $p^{1-b}$ atoms have probability below $t/p$.

Let $Y=y(A)$ for finite $A$. Given $A$, draw $n\ge1$ iid finite lattice displacements of law depending on $A$, with joint record $R=(h_1,\ldots,h_n)$. Put $Z=Y+h_1$. For an independent uniform $s$-subset of indices with independent fair signs ($1\le s\le k$), require
\[
\mathbb E_S H((\phi_cY)_{c\in S})\ge(1-\epsilon)sL,\qquad H(R)\le\kappa sL.
\]
For each supported $A=a$, at least fraction $1-\eta'$ of signed coordinates of $Z$ have conditional coverage $(t+4d,b')$. Assume
\[
0<t\le3/8,\quad 0<d\le1/64,\quad 0<b'\le b<1,\quad
0<\eta\le1,\quad 0\le\eta'\le\eta d/100,\quad
\epsilon,\kappa\ge0,\quad\epsilon+\kappa\le\eta db'/16.
\]
For each $p$, require $p e^{-d^2 n p^{-b}/2}\le d/100$, $d^{-1}<p^{b'/2}$ and $\log(2e/d)\le (b'/4)\log T$. Then fraction $\ge1-\eta$ have unconditional coverage $(t,b)$.

## Why it works

For each failing coordinate select $u=\lceil p^{1-b}\rceil$ deficient atoms $K$. List the shifts $x$ with at most $n(t+d)u/p$ hits of $x+\phi_ch_i$ in $K$. The true shift passes with probability at least $d/(t+d)\ge d$ by Markov. At a good exact $a$, double counting leaves $<p^{1-b'}/d$ shifts with more than $du$ exceptional targets. Each remaining shift hits with probability $\ge(t+2d)u/p$. A binomial tail and union bound leave a list of size $\le p^{1-b'/2}$ except with probability $d/100$.

**CHECKED.** If the failing fraction exceeds $\eta$, averaging on failures loses at most $\eta'/\eta$ more. Mean probability $v$ of a true shift on a short list exceeds $d/2$. Revealing this success bit costs at most $h(v)\le v\log(2e/d)$ in mean, so average entropy deficit on failures is $\ge db'\log T/8$. But conditioning the sampled joint vector on $R$ costs at most $H(R)$ once. Subadditivity gives mean coordinate deficit $\le(\epsilon+\kappa)L$ with $L\le2\log T$, a contradiction.

## Limits

The floor decreases. The record cost uses **unconditional** entropy. Independent records for each coordinate can exhaust it. Repeated conditional sampling is essential for concentration. The counting identity also holds for right translations in finite groups by bijectivity (**CHECKED**). This says nothing about continuous group discretization.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** Test a family of coarse parallel transports driven by one shared increment record. First measure the unconditional cost against joint entropy after gauge fixing. Discard a proposal if it uses one fresh independent increment per transport, or if its floor comes only from gauge randomness. Even successful coverage needs a separate spectral comparison.

