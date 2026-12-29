---
name: Reassemble integer Weyl moments after a sector measurement
does: Bounds a coherent moment by sector moments with a loss depending only on the number of sectors.
use_when: Finite Weyl operators shift the joint eigenlabels of commuting observables.
kind: bound
field: Quantum information
status: proved
checked: CHECKED by Codex for the character selection rule, auxiliary Parseval sum and branch loss. Mixed moment estimate read, no program replay.
source: https://doi.org/10.5281/zenodo.25652871 §§2–3.2 pp. 4–8, Lemmas 1–2 and Theorems 1–2
found: 2026-12-26
---

## Statement

PROVED. On a finite tensor product of cyclic systems of dimensions \(d_i\ge2\), let \(D=\prod d_i\) and \(\mathcal W\) consist of all tensor products of shifts and phase powers \(X^aZ^b\), one per label. For a unit vector set \(P_\alpha(v)=D^{-1}\sum_W|\langle v,Wv\rangle|^{2\alpha}\). Take a finite abelian group \(K\) of phased Weyl operators with no nonidentity scalar, \(r=|K|\). Write \(v=\sum_\chi\sqrt{p_\chi}\phi_\chi\) by its joint character spaces with unit conditional states, omitting zero weights. For integer \(\alpha\ge2\),
\[
P_\alpha(v)^{1/(2\alpha)}
\le \sum_\chi p_\chi P_\alpha(\phi_\chi)^{1/(2\alpha)} .
\]
If a unitary \(V\) permutes these spaces and preserves \(P_\alpha\) on unit vectors in each, then \(P_\alpha(v)\le r^{2\alpha-1}P_\alpha(Vv)\).

## Why it works

PROVED. A Weyl operator shifts all labels by one character \(\gamma\). In an expanded modulus power, right multiplication by an element of \(K\) cancels all terms except those whose two lists of incoming characters have equal products. For each surviving term the matrix elements already force the shift, so sum over all Weyls. Lemma 1 bounds the mixed average of \(\alpha\) matrix elements and \(\alpha\) conjugates by the product over their \(4\alpha\) vector slots of \(P_\alpha^{1/(4\alpha)}\). It expands rank-one matrices in Weyls, uses character orthogonality for a zero-sum label constraint, then Cauchy–Schwarz and Hölder.

CHECKED. Put \(c_\chi^2=p_\chi P_\alpha(\phi_\chi)^{1/(2\alpha)}\), \(Z=\sum c_\chi^2\). Fourier expansion of the surviving constraint gives the upper bound
\[
r^{-1}\sum_{\gamma\in\widehat K,\ S\in K}
\left|\sum_\chi c_{\chi\gamma}c_\chi\chi(S)\right|^{2\alpha}.
\]
Each modulus is at most \(Z\), and the normalized sum of squares is \(Z^2\) by orthogonality. For the output retain just commuting Weyls. Averaging their translates by \(K\) and using the power mean followed by Parseval gives at least \(\sum p_\chi^{2\alpha}P_\alpha(\phi_\chi)\), since noncommuting Weyls have zero diagonal sector expectations. Hölder gives the stated loss.

## Limits

The input expansion requires integer order. The sector group need not split into individual qudits. Dimension-free dependence on \(r\) fails at noninteger orders even for a binary control.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, untested. Electric flux labels give a finite character group, but sector labels alone do not supply the full Weyl orthogonality for the remaining degrees of freedom. Test the mixed bound on a finite representation truncation before using it. An \(r^{2\alpha-1}\) loss per block would already be too costly.
