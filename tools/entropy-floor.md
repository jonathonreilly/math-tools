---
name: Recovering threshold entropy inequalities from mean scores
does: Transfers a family of entropy inequalities for averaged joins to exact inequalities at separately chosen levels.
use_when: A proof controls integrated ranks but taking differences of upper bounds at nearby thresholds is invalid.
kind: local-to-global
field: Information theory and arithmetic geometry
status: proved
checked: CHECKED by hand here, including conditional coding, auxiliary independence, the ordering of scales and the treatment of atoms.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L34563-L34726 (§52, mean scores to levels lemma, protocol at L33634)
found: 2026-12-27
---

## Statement

**PROVED.** Use bounded decreasing flags \(F(t)\) of subobjects of a length-one object in an abelian category with faithful additive finite length \(\ell\). Assume left continuity in the gap \(\ell(A+B)-\ell(A\cap B)\), full below and zero above bounded levels. Allow constants (the full object up to a threshold), positive affine score changes and levelwise joins. For a nonempty family define \(w(S)\) as the mean of the score whose survival function is \(\ell(\bigvee_{s\in S} F_s(t))\).

A protocol has independent finite random inputs \(X_i\), each assigned to sectors \(I_i\), and public outputs \(Y_j\) determined by all inputs and jointly recovering them. Each sector in \(J_j\) can determine \(Y_j\) from its inputs and previous outputs. Assume for every finite choice of sectors, flags and protocol with nonempty assignments,
\[
 \sum_j w(J_j)H(Y_j\mid Y_{<j})\le\sum_i w(I_i)H(X_i).
\]
Then the same inequality holds for \(h(S)=\ell(\bigvee_{s\in S}F_s(t_s))\) for arbitrary thresholds, including empty assignments with \(h(\varnothing)=0\).

## Why it works

**PROVED / CHECKED.** First derive a copying inequality. Giving a variable \(V\) known individually to all senders in \(S\) to a recipient \(q\) costs at most
\[
 [w(S\cup\{q\})-w(S)]H(V\mid P)
\]
for information \(P\) held by all parties. More precisely the sum of costs dominates the total increase of the weighted assignments of original inputs. Use independent long blocks. Index the conditional typical strings, disclosing the exceptional blocks publicly at entropy \(o(N)\). Add a sector below all other flags seeing all inputs for this disclosure. For each index bit give a fresh fair bit to senders and recipient, and announce their sum modulo two with the senders as predictors. The announcements are independent of the original strings. Finally announce the originals using their enlarged assignments. This recovers the fresh bits too. Their input and output weights differ by precisely the displayed increment. Divide by block length and let the coding slack vanish.

Shift thresholds to zero, first avoiding atoms. For \(m\) reads put \(b_j=n^{-2j-1},\ r_j=n^{-2j},\ d=n^{-2m-2}\). Add a constant sector \(b_1\) seeing all inputs. At floor \(u\), maintain that sector \(u+b_j\) knows read \(j\). Thus sector \(u\) gets all reads free. To raise the floor by \(d\), give each predictor a copy with score \(u+r_j(F-u)\). The original predictor and \(u\) together can send the assigned inputs freely since this score lies below their join. Earlier reads cost nothing to copy since \(b_{j-1}/r_j=n\). Copy read \(j\) from its new predictors and \(u+b_j\) to \(u+b_j+d\), conditioning on earlier reads.

Raising a constant floor by \(d\) integrates the fraction below it. The unscaled thresholds lie between \(u+b_j/r_j\) and \(u+(b_j+d)/r_j\), uniformly tending to zero for \(0\le u\le1/n\). Hence the increment is \(d(1-h(J_j)+o(1))\). At the end replace the initial constant by \(1/n\). Multiply by \(n\) and use equality of total input and output entropy. Approach atoms from below. The staggered offsets also handle empty predictor sets. **CITED** Only conditional typical coding and the flag calculus are needed here. The subsequent use for tensor products adapts the Dec 19 symmetric-powers conditioning argument.

## Limits

Requires the hypothesis for enlarged protocols, duplicated and rescaled flags, and arbitrary block lengths. One averaged inequality cannot simply be differentiated. Universal validity for the chosen flag family is the main input.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27).** No immediate use. A bound on one integrated entropy or two-slice law does not supply the whole protocol inequality. A non-arithmetic target is the entropy region problem for four or more variables, specifically whether inequalities established for averaged subspace data survive conditioning at fixed ranks. Untested.
