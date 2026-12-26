---
name: Charge tails obstruct finite module length
does: Turn a raising screening and a tower of charged states into infinitely many ideals and a transcendental Zhu class.
use_when: A screening becomes an internal raising operator on finite energy spaces.
kind: counterexample
field: Vertex operator algebras
status: proved
checked: CHECKED by Codex on the charge grading, the tower momenta and the quadratic energy floor.
source: https://hexagonmath.org/pdf/2612.08191v1 pp. 7–10, (2.3)–(2.5a) and Theorem 1.1(i)
found: 2026-12-26
---

## Statement

PROVED. For a finite irreducible reduced crystallographic root system with two root lengths, normalize long squared length to 2. Write \(s>1\) for the squared length ratio, \(Q\) for the root lattice, \(\Delta\) for the original simple roots and \(L=\sqrt s Q\). In the lattice vertex algebra use screening residues with momenta \(b_\delta=-\delta^\vee/\sqrt s\) for \(\delta\in\Delta\), and background charge \(\xi\) giving each momentum weight \(\|t\|^2/2-(\xi,t)\) and each screening weight one. Their joint kernel \(V\) has an infinite strictly descending chain of graded ideals. Its conformal class in Zhu's algebra satisfies no nonzero polynomial, so \(V\) is not \(C_2\)-cofinite.

## Why it works

A short simple root gives \(b=-\sqrt s\,\alpha\in L\) of squared norm 2 and \((b,\xi)=0\). Opposite exponentials and the charge \(H=b(0)\) yield an \(\mathfrak{sl}_2\) triple of zero modes. Finite weight spaces in the ambient algebra imply nonnegative integral \(H\)-charges in the kernel of the raising mode. The joint kernel splits by momentum since each screening translates it injectively. Modes add charge, so charges \(\ge2k\) form an ideal.

CHECKED. For half the sum \(\rho\) of positive roots, \(t=-2k\sqrt s\,\rho\in L\) pairs to \(2k\) with every \(b_\delta\). Its exponential has no screening residue and witnesses strict inclusion. For every momentum in that ideal, \((b,t-\xi)\ge2k\), giving energy \(\ge k^2-\|\xi\|^2/2\). CITED Zhu theory makes the conformal class act on each nonempty lowest space by its energy and gives a finite-dimensional algebra under \(C_2\)-cofiniteness. The unbounded eigenvalues contradict both algebraicity and finiteness.

## Limits

Use the original simples at the endpoint. Replacing them by simples of the long-root subsystem avoids this witness. The paper's positive equivalence also uses [dilation on radical layers](equivariant-radical-lift.md) to lift tensor comparisons and reconstruct a Nichols algebra. I did not audit that equivalence.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. An infinite tower at increasing energies is compatible with a mass gap. The argument needs a one-sided highest-weight grading.
