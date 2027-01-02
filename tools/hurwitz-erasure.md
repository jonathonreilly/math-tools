---
name: Vanishing under stabilization of a branched cover
does: Kill pullbacks of stable curve classes on the open locus of simple pencils by stabilizing the source and target differently.
use_when: A forgetful map intertwines a homologically torsion stabilization with injective stabilization on its target.
kind: local-to-global
field: Moduli spaces and algebraic topology
status: proved
checked: CHECKED by hand the genus shift, stability range and localization implication.
source: https://arxiv.org/pdf/2612.36755v1 Propositions 1.1 and 2.2, §4 pp. 8–11 Lemma 4.1 and Proposition 4.2
found: 2026-12-29
---

## Statement

PROVED over $\mathbb Q$. For the moduli stack $\mathcal M_g$ of smooth complex curves, $g\ge2$, $m\ge4$, let $U$ consist of pairs $(C,V)$ with $V$ a basepoint-free two-plane in $H^0(C,\omega_C^m)$ whose map to the projective line has exactly one simple ramification over each branch point. For $j\ge2$, $3j\le 2g-2$, forgetting $V$ pulls $H^j(\mathcal M_g)$ to zero on $U$.

The reusable homological step is this. If $F_n:X_n\to Y_n$ intertwines stabilizations $r,s$ up to homotopy, each rational degree-$j$ class of $X_n$ dies under some power of $r_*$ and the successive $s_*$ are injective, then $(F_n)_*=0$ in that degree.

## Why it works

PROVED. Order three branch points and rigidify sheets at infinity on a finite cover, using the quadratic jet for the two ramified branches. Delete the disc about infinity. The resulting connected degree $e=m(2g-2)$ disc cover has $a=2e+2g-3$ simple branch points and transposition boundary monodromy. In the algebra of disc covers append one pair $(t,t)$ per transposition. The product is central. CITED group completion after inversion has rational circle homology on each component. Thus every source class of degree at least two is killed by some power.

CHECKED. There are $e-1$ boundary circles and Euler characteristic $e-a$, hence genus $(a-2e+3)/2$. Each appended pair adds one handle while preserving boundary count. CITED Harer stability gives injectivity for $3j\le a-2e+1=2g-2$. Commuting the killings past the forgetful map gives zero. Capping and rational transfer descend the conclusion.

## Limits

ARGUED. Equality of stable limits alone would not imply this without target injectivity. Degree one survives the source calculation. I did not verify the cited stability and completion theorems or all discriminant pushforwards.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct use. Homological vanishing has no quantitative excited-trace content.
