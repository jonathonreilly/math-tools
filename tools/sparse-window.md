---
name: Lower tails for the success probability of a sparse random observation
does: Turn an average event probability into an exponential lower-tail bound on the success probability with the entire input held fixed.
use_when: A test reads an input-independent random subset of independent coordinates and the inclusion probabilities are small.
kind: concentration
field: Information theory
status: proved
checked: Codex checked the binary divergence, nonuniform product extension and conditional Wilson application by hand
source: Note 000076 [§10.3, Lemmas 10.3–10.4, p. 17](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000076-merkle-puzzles-from-3sum-apsp/merkle-puzzles-from-3sum-apsp.pdf)
found: 2026-12-22
---

## Statement

**PROVED.** For a finite family of independent uniform finite variables $X_i$, let $(A,U)$ be independent of $X$, with $A$ a random index set and $\Pr(i\in A)\le\eta$, $0<\eta\le1$. An event $S$ is determined by $(A,U,X_A)$. Set $g(X)=\Pr(S\mid X)$ and $p=\Pr(S)>0$. Then
$$\Pr(g<p/2)\le\exp(-0.15p/\eta).$$
No independence among the inclusion decisions is needed.

**CHECKED.** For arbitrary independent standard Borel variables and $0\le a<p<1$,
$$\Pr(g\le a)\le\exp[-d(a\Vert p)/\eta],\qquad
d(a\Vert p)=a\log(a/p)+(1-a)\log((1-a)/(1-p)).$$
Use the continuous endpoint convention. At $p=1$ the lower tail is empty. The same bound holds above $a>p$ for $0<p<1$, by complementation.

## Why it works

Condition the product law $P$ on $B=\{g\le a\}$ of mass $\mu>0$ to obtain $Q$. In any fixed order write $\log(1/\mu)=D(Q\Vert P)=\sum_i d_i$, the conditional relative entropy costs against the individual $P_i$. For fixed $A$, forgetting predecessors reduces these costs by convexity, so $D(Q_A\Vert P_A)\le\sum_{i\in A}d_i$. The law of $(A,U)$ is unchanged. The divergence of what the test sees is therefore at most $\eta\log(1/\mu)$. Mapping it to success or failure costs at least $d(a\Vert p)$ by data processing and monotonicity. At $a=p/2$ this is at least $(1-\log 2)p/2>0.15p$. A fresh uniform coin also handles tests in $[0,1]$.

## Limits

Reading adaptively can reveal which coordinates matter. For correlated inputs take every coordinate equal to one fair bit and read one uniformly. Then $\eta=1/n$ but the bad mass stays $1/2$. A common conditioning variable requires a **conditional** baseline $p$. The proof does not control fluctuations of that baseline. The underlying Shearer inequality is CITED in the note. No source formalization replayed.

## Tried on

- **Yang–Mills (2026-12-22) — CHECKED for a conditional test, open for the gap.** On a periodic spatial slice with $D\ge3$, fix one direction. Color links in that direction by the two transverse coordinates so no plaquette contains two chosen links. Use a proper three-coloring of each transverse cycle and sum colors modulo three. A largest class has $n\ge D^3/3$ links. Given every other link, the Wilson weight factors on this class, even at large coupling. Choose $k$ of the $n$ uniformly. Given the exterior $H$, the half-mean tail is at most $\exp(-0.15p_H n/k)$. For any $p_0>0$ the unconditional tail below $p_0/2$ costs at most $\Pr(p_H<p_0)+\exp(-0.15p_0 n/k)$. First test whether $p_H$ is typically much larger than $k/n$. A gauge-invariant mark must use the fixed links as well. The exterior term and the passage to a trace remain open. The product step holds for U(1) too.
