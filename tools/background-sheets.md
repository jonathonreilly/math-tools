---
name: Removing left and right twists by two trace inequalities
does: Bound a four-dimensional gauge integral by untwisted spin sheets and rings with matching volume powers.
use_when: Each conditioned bond has arbitrary background group elements on both sides of a central kernel.
kind: comparison
field: Lattice gauge theory
status: proved
checked: Codex checked the Schatten rotation and sheet exponents by hand.
source: https://zenodo.org/records/25653821/files/03_Center_Flux_and_Peaked_Weights.pdf?download=1 (Paper III pp. 25–26, Theorem 18)
found: 2026-12-26
---

## Statement

PROVED. On a periodic four-dimensional cube of side \(t\ge2\) use independent Haar probability variables in a compact group on positive links, with reverse links inverse. Each elementary square contributes \(\exp(b S(U_p))\) for its ordered holonomy. \(S\) is real continuous central and \(S(x^{-1}y)\) positive semidefinite. The nonnegative couplings are \(J\) on plane 12, \(K\) on 34 and \(\beta\) on the four mixed planes. With \(Z_d(b;t)\) the periodic \(d\)-dimensional site-spin integral at side \(t\) with weights \(\exp(b S(X^{-1}Y))\) on positive bonds, one has
\[
 Z_4^{\rm gauge}(J,\beta,K;t)
 \le Z_1(J+K;t)^{t^3} Z_2(\beta;t)^{2t^2}.
\]

## Why it works

CHECKED. Convexity of log partition at fixed \(J+K\) and rotation reduce to \(K=0\). Condition on links 1 and 2. The others form \(2t^2\) independent sheets in this integral with bond factors \(f(X^{-1}LYR^{-1})\) for arbitrary backgrounds, \(f=e^{\beta S}\). By the Schur product theorem \(f\) is of positive type. Across rows its tensor convolution \(C\) is positive Hilbert–Schmidt and commutes with the left and right translations \(U_i\). For the positive within-row multipliers \(M_i\), set \(B_i=C^{1/2}M_iC^{1/2}\). Schatten Hölder gives
\[
 |\operatorname{Tr}\prod_i M_i C U_i|=
 |\operatorname{Tr}\prod_i B_i U_i|
 \le\prod_i(\operatorname{Tr} B_i^t)^{1/t}.
\]
Each remaining sheet repeats one row and has no transverse twists. Rotate the sheet and repeat to remove the other twists. Bound the remaining direction-2 links as \(t^3\) twisted rings along direction 1 by the same inequality without row multipliers.

## Limits

ARGUED. The convexity endpoints need not agree on unequal sides. This is an upper bound on an absolute partition function. Taking the difference of upper bounds on two boxes has no justified sign.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Test whether a common background removal error cancels between the two tori before applying Hölder. Any uncompensated positive cost per sheet or site destroys the fixed tolerance. The comparison also works for U(1). No gap implication on its own.
