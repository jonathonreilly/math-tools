---
name: Reconstructing incidence by disposable markers
does: Recover points and Zariski closed sets from inclusion of eventual triple supports.
use_when: Splicing realizes unions up to boundary errors and the observable sets lack singletons.
kind: rigidity
field: Algebraic dynamics and order reconstruction
status: proved
checked: Codex checked the marker bound, cyclic differences, maximality and a longer-window extension by hand.
source: https://doi.org/10.5281/zenodo.25653784 (pp. 2–4, Lemmas 2–3, Proposition 4 and Theorem 5)
found: 2026-12-26
---

## Statement

PROVED. For a one-sided infinite word over \(\mathbb C\), take the Zariski closures in \(\mathbb C^3\) of its consecutive triples after each finite initial deletion. They stabilize by Noetherianity. Let \(\mathcal V\) be the family of resulting sets, ordered by inclusion (reverse the order on the corresponding eventual vanishing ideals). From that order alone one can recover the points, incidence and all closed sets. More precisely:
\[
 A\subseteq B\cup C\iff (\forall W\in\mathcal V)\ (B,C\subseteq W\implies A\subseteq W).
\]
The maximal proper sets among \(U(A,B)=\{C\in\mathcal V:A\subseteq B\cup C\}\) are exactly the families of sets through one point. Each closed set is an intersection of at most four members of \(\mathcal V\).

## Why it works

CHECKED. Cut the two realizing tails past stabilization. For each increasing length starting at three, concatenate that prefix of each tail with a symbol \(c\) separating every block. Each internal triple at fixed offset recurs and every splice error meets \(H_c=\{\prod_{i=1}^3(x_i-c)=0\}\). The resulting common upper bound lies in \(B\cup C\cup H_c\). Four distinct markers cannot all occur in one triple. Intersection proves the test.

For \(p=xyz\) choose \(c\) distinct from its letters. Repeat \(ccxyccyz\) cyclically for \(B\), append \(ccxyz\) to the period for \(A\). New proper fragments of \(xyz\) next to the markers already occur in \(B\), so \(A\setminus B=\{p\}\). Repeating \(xyzcc\) separates \(p\) from any given different point if the marker avoids both. Now \(U(A,B)\) is the intersection of the families through each point of \(A\setminus B\). These families are incomparable and proper, giving the characterization.

For nonempty closed \(Z\), repeat each member of a countable Euclidean-dense list infinitely often with two marker symbols between triples. Intersect four versions to obtain \(Z\). Two different constant words suffice for the empty set.

## Limits

CHECKED extension. For fixed length \(d\ge2\) use \(d+1\) markers, buffers of length \(d\), and a period comprising the length-\((d-1)\) prefix and suffix of the target, each preceded by a buffer. Adding the buffered target adds exactly one window. Every other window in that insertion is entirely marker or contains a proper prefix or suffix already present. This extends the incidence argument, without proving any classification of automorphisms for larger \(d\).

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. A Haar-supported local marginal already has full support at finite coupling. Distinct weights can give identical incidence and different spectra.
