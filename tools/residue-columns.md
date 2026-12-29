---
name: Continuing a finite-rank residue past a vanishing filter
does: Recover a zero mixed amplitude from filtered pair data by continuing only a real basis of columns.
use_when: Dividing by a polynomial on the target diagonal is singular but off-diagonal directions can vary.
kind: algebraic
field: Mathematical scattering theory
status: proved
checked: CHECKED by Codex for the continuation, the definite form and the rank-zero case.
source: https://doi.org/10.5281/zenodo.25645086 §§4.6–4.7, pp. 15–17, Lemma 4.7 and (4.18)–(4.20).
found: 2026-12-28
---

## Statement

**PROVED** in a mass-shell calculation. **CHECKED** the following abstract version. On real momenta in \(\mathbb R^d,\ d\ge2\), suppose the continuous real symmetric kernel \(G\) has finite rank \(n\) and for every finite list \(K\),
\[
 \begin{pmatrix}G(K,K)&H(K)\\H(K)^\top&c\end{pmatrix}\succeq0.
\]
A common sign change is allowed. Let \(G\) be even separately in each variable. Let \(P\ne0\) be a real polynomial with all zeros real and strictly positive. Write
\[
 D(k,l)=P(-(k-l)^2)P(-(k+l)^2),\quad F=D G
\]
with the complex bilinear square. Fix \(\kappa>0\) and a unit vector \(e\). Assume analytic continuation of \(F\) from real arguments to neighborhoods of the segments \((it\kappa e,it\kappa e')\) and \((it\kappa e',b)\) for \(0\le t\le1\), all nearby real unit \(e'\) including \(e\), and all real \(b\) with \(b\cdot e\ne0\). Require continuation of \(H\) along \(it\kappa e\). If \(F(i\kappa e,i\kappa e')=0\) for all such nearby directions, then \(H(i\kappa e)=0\).

## Why it works

**CHECKED.** If \(n=0\), positivity forces the real column to vanish. Otherwise choose \(n\) basis points \(B\) with \(L=G(B,B)\) invertible, perturbing to avoid \(e^\perp\). With \(v(k)=G(k,B)\), the Schur complement and positivity give
\[
 G(k,l)=v(k)L^{-1}v(l)^\top,\qquad H(k)=v(k)L^{-1}H(B).
\]
Continue \(v\) by \(F/D\) against the basis. Neither polynomial argument meets a root, by the nonzero imaginary parts for \(t>0\) and nonpositive values at zero. Evenness and Schwarz reflection make each continued value real on the imaginary ray (equivalently use real even Taylor coefficients near zero and continue in real \(t\)).

Continue the identity for \(F\) with \(D\) still attached. At the endpoint its factors sample \(\kappa^2|e\pm e'|^2\), avoiding finitely many forbidden values for a sequence \(e'\to e\). Cancel there, then pass to the diagonal. The resulting zero definite quadratic form forces \(v(i\kappa e)=0\), hence the mixed column vanishes.

## Limits

A complex bilinear isotropic vector can be nonzero, so reality is substantive. A single zero on the diagonal is insufficient. The shell rank, common normalization, analytic domains and initial vanishing in the physics application have not been independently established here.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, no use for first establishing a gap. The mass-shell version already isolates finitely many poles below a positive threshold. It could test zeros of mixed glueball amplitudes once that structure is available.
