---
name: A reset itinerary that distinguishes time reversal
does: Separate forward from backward infinite realizability despite agreement of all finite reversal tests.
use_when: Local paths are reversible as a class but a return parameter drifts in a bounded direction.
kind: counterexample
field: Algebraic dynamics
status: proved
checked: Codex checked the return constraint including the zero-length case and the density on the plane by hand.
source: https://doi.org/10.5281/zenodo.25653784 (pp. 4–5 and 7, Lemmas 6 and 9)
found: 2026-12-26
---

## Statement

PROVED. Call a set realized if it is the stable Zariski closure of consecutive triples of tails of a one-sided infinite complex word. Reversal \(\rho(x,y,z)=(z,y,x)\) preserves realizability of every finite set. Yet
\[
 W=\{z=2y-x+1\}\ \cup\ \{(b,0,b-1):b\in\mathbb C\}
\]
is realized and \(\rho W\) is not.

## Why it works

CHECKED. For a nonempty finite support, use each triple as an edge \(xy\to yz\). Eventual recurrence of every edge forces strong connectivity on its endpoints. A finite closed walk covering the edges gives the converse. Reversal reverses all arrows and swaps pair coordinates.

Write \(A\) for the plane and \(B\) for the line. After a reset in \(B\setminus A\) the current pair is \((0,b-1)\). Plane steps follow \(u_j=j(b-1)+j(j-1)/2\). After \(k\ge0\) such steps a reset requires \(u_{k+1}=0\), hence \(b=1-k/2\) and \(u_k=b-1\). Parameter 1 is the intersection with the plane and is excluded for a genuine reset. Take \(b=0,-1,-2,\ldots\). These visits are dense in the Zariski topology of \(B\). For every fixed \(j\) the plane visits with \(k>j\) are dense on
\[
 x=jd-j(j+1)/2,\qquad d=y-x.
\]
Every tail contains infinitely many distinct such lines in its closure. A nonzero polynomial cannot have all their linear factors.

The reversed word would need infinitely many genuine resets since the plane alone is closed. Read each finite intervening path backwards. Successive parameters in the reversed itinerary increase by one while every new parameter lies in \(1-\mathbb N_0/2\), a contradiction.

## Limits

ARGUED. Infinite density is essential. Repeating a finite itinerary cannot give this obstruction. The example detects orientation through return lengths, without making the underlying second-order plane recurrence irreversible.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct application. The periodic reflection-symmetric model has no such one-way recurrent support. Any transfer interpretation must first preserve reflection positivity.
