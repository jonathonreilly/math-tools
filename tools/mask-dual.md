---
name: Squared mask penalties for semidefinite dual certificates
does: Turn a strict bound over supported trace-one matrices into a unit-diagonal certificate with exact edge zeros.
use_when: A graph bound must multiply under entrywise products and no general strong duality theorem is available.
kind: comparison
field: Semidefinite programming
status: proved
checked: Codex derived a complete first-variation argument by hand using the paper’s penalty. The stated edge variation in the distance argument is insufficient. No Lean sources from the paper were run.
source: https://doi.org/10.5281/zenodo.25653588 (pp. 6–7, §4.3, Lemma 4.4 and Proposition 4.5)
found: 2026-12-26
---

## Statement

PROVED conclusion of Proposition 4.5 in its graph application. CHECKED general version. Let \(S\) be the real symmetric positive semidefinite \(N\times N\) matrices of trace one, \(N\ge1\). Let \(J\) be all ones and \(P\) the entry mask that keeps off-diagonal nonedges of a simple graph, in both orientations, and zeros everything else. Use the Frobenius inner product. Suppose \(\langle J,M\rangle<t\) whenever \(M\in S,\ PM=0\). Then a real symmetric \(Q\) exists with
\[
 Q_{ii}=1,\qquad Q_{ij}=0\ \text{on edges},\qquad Q\succeq J/t .
\]

## Why it works

CHECKED. Testing \(I/N\) gives \(t>1\). On compact convex \(S\) minimize
\[
 \|PX\|_F^2+(t-\langle J,X\rangle)_+^2 .
\]
The minimum is positive by hypothesis. Write \(W=PX,\ a=(t-\langle J,X\rangle)_+\) at a minimizer. Differentiate along a segment towards any \(M\in S\). Orthogonality of the mask and differentiability of squared positive part give
\[
 \langle W-aJ,M\rangle\ge \langle W-aJ,X\rangle=\|W\|_F^2+a^2-at .
\]
If \(a=0\), testing \(M=I/N\) contradicts positivity of the minimum. Thus \(a>0\). Add \(atI\) on the left and test every unit rank-one projector. It follows that \(Q=I+W/(at)\) satisfies the claim, including all required zeros.

## Limits

CHECKED. The prose also proposes varying edge entries freely in a supported half-space. At the boundary such changes need not preserve the lower bound on the sum of entries. Edge vanishing does not follow from that argument as written. The mask above imposes it algebraically. The construction uses strict slack. To use the limiting value in a numerical bound, first derive that bound for every larger \(t\), then take the limit.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Try on a truncated representation basis only if the transfer problem has exact algebraic zeros. Test two adjacent spin sectors and increase the spin cutoff. A nonzero forbidden entry or a bound diverging with dimension blocks this certificate. No such uniform estimate obtained.
- Shannon capacity of odd cycles, including \(C_7\) (2026-12-26). ARGUED. With the appropriate complement the construction supplies a theta-type certificate. It cannot by itself beat the corresponding semidefinite optimum.
