---
name: Trace-preserving flow with prescribed word velocity
does: Turn a regular cocycle into a norm-controlled motion of free Haar generators.
use_when: A long word must move a macroscopic distance while each generator barely moves.
kind: algebraic
field: Operator algebras
status: proved
checked: Codex checked the initial variation and rotating-frame calculation by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-isomorphism-of-the-free-group-factors-September-23-2026/An-isomorphism-of-the-free-group-factors-September-23-2026.pdf §§2–5, tracial preliminaries, polynomial flows and one-step perturbation
found: 2026-12-22
---

## Statement

CHECKED linear step. For bounded $P$ between Hilbert spaces, $Q=PP^*$, $E=1_{(s,\infty)}(Q)$, $s>0$, unit $v$ and real $R$, set $h=RP^*Q^{-1}Ev$ using only the cut inverse. Then $Ph=REv$, $\|h\|^2=R^2\langle Q^{-1}Ev,Ev\rangle\le R^2/s$ and the squared miss is $R^2\|(1-E)v\|^2$. In a positive unitary word, the right-trivialized derivative for left perturbations $e^{th_i}u_i$ sums the conjugates of the skew-adjoint $h_i$ by the prefixes preceding their occurrences. Stack repeated columns first. The following nonlinear realization uses the special regular cocycle in [small-cocycle](small-cocycle.md).

PROVED. Let $(A_1,\ldots,A_n,C)$ be unitaries generating a finite von Neumann algebra with faithful normal tracial state, with trace zero on every nonidentity reduced free word. Write $A_g$ for evaluation at $A$ of $g\in F_n$, $S=\arg C\in(-\pi,\pi]$ by Borel calculus. Take real finite-support vectors $h_j$ on $F_n$ and the left regular cocycle $D_{x_j}=h_j$, $D_{uv}=D_u+\lambda(u)D_v$. There is a normal trace-preserving automorphism group $\beta_t$ fixing $S$ with
\[
 \|\beta_t(A_j)-A_j\|\le3\pi |t|\|h_j\|_2,\qquad
 \|\beta_t(A_w)-e^{itS}A_w\|\le3\pi |t|\|D_w-\delta_e\|_2
\]
for every word and real $t$. For $n\ge3$, [prefix inversion](small-cocycle.md) and an inverse basis change $C\mapsto CA_w^*$ after time one give an automorphism moving each $A_j$ by less than any prescribed $\epsilon>0$ and sending $A_w$ within $\epsilon$ of the original $C$.

## Why it works

Use $\dot A_j=i s_t(h_j)A_j$ with $s_t(k)=\sum_g k(g) A_g(t)S A_g(t)^*$. Unitarity prevents blowup. Word velocities obey the cocycle rule. CHECKED. Erasing $S$ gives a group label preserved by differentiation. Nonidentity labels have trace zero initially. Identity labels rewrite in $S_g=A_gSA_g^*$, a free family. The velocity of each $S_g$ at zero is conjugation to first order by a sum of the others, since its own term commutes. Conjugating one variable by a unitary in the other algebra preserves joint law. Sum these first variations. The trace thus annihilates the formal derivative of **every** polynomial at zero, hence also all its iterates. Finite supports give degree growth at most linear and derivative bounds $C^{r+1}r!$ for each fixed polynomial. Analytic continuation gives invariance. Reverse time gives surjectivity.

The centered free sum has norm at most $3\pi\|k\|_2$ by separating creation, annihilation and diagonal blocks by first letter. CHECKED. Differentiating $e^{-itS}A_w(t)$ leaves precisely $i e^{-itS}s_t(D_w-\delta_e)A_w(t)$. Integrate before estimating word length.

## Limits

CHECKED. A flow preserving the joint law and fixing $C$ leaves any nonidentity moved word at squared tracial distance two from $C$. This is why the target before the basis change is $CA_w$. Also, $k$ scalar columns $1/\sqrt k$ still have row norm one.

Freeness is used twice. Generic trace-preserving motions need not have the sum bound. The global extension and factor classification were not independently verified.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed for direct substitution. For a fixed matrix $S$ and commuting transports centralizing it, $m$ equal coefficients yield norm $m\|S\|$, violating square-root growth. A Wilson-weighted analogue would also have to cancel the action variation.
