---
name: Recover a saturated plane from shell counts
does: Identifies a binary sublattice inside a rival of arbitrary rank using only a short initial theta segment.
use_when: Two independent short directions are expected but their relative angle and even the ambient rank are unknown.
kind: rigidity
field: Geometry of numbers
status: proved
checked: CHECKED by Codex by rederiving the shell budget including tied minima. The five-axis enumeration was not run.
source: https://doi.org/10.5281/zenodo.25652991 §13 p. 13 Lemma 4 and saturation paragraph, with §5 p. 5 for the application
found: 2026-12-26
---

## Statement

PROVED. Let \(K\) be a positive definite rank-two lattice containing independent vectors whose squared norms sum to at most \(T\). Let \(Y\) be a positive definite lattice of any finite rank with identical counts at every squared norm through \(T\), counting both signs. Then \(Y\) contains a saturated isometric copy of \(K\) accounting for every vector of squared norm at most \(T\). Saturated means equal to the intersection of its real span with \(Y\). Integrality of inner products is unnecessary for this lemma.

## Why it works

CHECKED. In each lattice take a shortest vector \(u\), of squared norm \(a\). Subtract all multiples from the counts and take a shortest independent \(v\), of squared norm \(b\). Then \(a\le b\), \(a+b\le T\) and \(g=|\langle u,v\rangle|\le a/2\) by testing \(v\pm u\). Reducing both coefficients in the plane to absolute value at most \(1/2\) leaves squared norm at most \((2a+b)/4<b\). Any remainder must be on the first line and vanishes by primitivity. Thus the pair gives the full plane lattice in either ambient space.

In \(K\), beyond the first line and \(\pm v\), the budget through \(a+b\) is one sign pair at \(a+b-2g\) if \(g>0\), two at \(a+b\) otherwise. A second coefficient of magnitude at least two costs at least \(4b-a\) by completing the square. With second coefficient one, shifts of magnitude at least two cost at least \(b+2a\). In \(Y\) the shorter diagonal is mandatory. If the budget has one pair it must spend it at that exact norm. If it has two, any nonzero pairing would spend one too early. This recovers the Gram matrix up to sign, even if the diagonal ties \(b\). Count equality now excludes extra short vectors.

## Limits

The budget requires the sum of the two squared lengths. Ties do not canonically label a preferred axis. The five-dimensional application separately uses divisibility, local transformations and a finite calculation with congruence classes.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no direct use. Transfer energies lack an identified additive lattice with a quadratic norm. A fit of two low levels would leave the mandatory diagonal unjustified.
- Inverse spectral problem for flat tori (2026-12-26), ARGUED, open as a reduction. Look for a separated plane in the dual lattice. A third independent vector within the shell budget invalidates that isolation.
