---
name: "A weighted two-cluster estimate by one exploration score"
does: "Bound the expected weight of interfaces between large clusters at every available distance simultaneously."
use_when: "The target sums over all pairs and an independent edge layer can be set aside with bounded expected degree."
kind: bound
field: "Percolation and martingales"
status: proved
checked: "CHECKED by Codex. Checked the merge identity and derived a smaller constant by clipping the mass and taking a one-sided exponential. The probabilistic improvement is by hand. The clip, one-edge and cost algebra passed the Lean kernel."
source: "https://hexagonmath.org/2612.07431v1 §2, two large clusters, identity and bound. The clipped version is derived here."
found: 2026-12-28
---

## Statement

**PROVED.** The source uses an independent Poisson layer of rates \(E_d\) within a long-range graph on a finite interval. With \(p_d=1-e^{-E_d},\ \kappa=\sum_{d\ge1}p_d\) and \(\kappa M\ge1\), the expected sum of \(p_d\) over pairs at distance \(d\) in distinct clusters of size at least \(M\), added over all distances, is at most \(11|Y|\sqrt{\kappa/M}\).

**CHECKED, extension.** Start with any independent base graph on \(N\) vertices, then add independent Bernoulli bits \(X_e\) with parameters \(p_e\) on unordered pairs. Take \(\max_v\sum_{e\ni v}p_e\le2\kappa\). Let \(C_v\) be the final cluster of \(v\). For every \(M>0\),
\[
 \sum_{e=uv}p_e\,\Pr(C_u\ne C_v,\ |C_u|,|C_v|\ge M)
 \ \le\ \frac{2}{\sqrt{\mathrm e}}\,N\sqrt{\kappa/M}.
\]

## Why it works

**PROVED / CHECKED.** For each cluster \(C\), let \(\sigma_C=\sum_{e\cap C\ne\varnothing}(X_e-p_e)\) and \(t_C=\sum_{e\cap C\ne\varnothing}p_e\), counting an internal edge once. Given all bits except \(e\), opening either changes nothing or merges two components. Thus
\[
 -\mathbb E\sum_C\sigma_C f(|C|)=
 \sum_{e=uv}p_e\,\mathbb E[1_{\{C_u\ne C_v\}}
 (f(|C_u|)+f(|C_v|)-f(|C_u|+|C_v|))].
\]
For the paper’s \(f(a)=1-e^{-a/M}\) the parenthesis factors. Instead take \(f(a)=\min(a/M,1)\). The parenthesis is nonnegative and equals one whenever both are large.

**CHECKED.** Explore from a fixed vertex after revealing the base graph, querying every incident bit once even if both ends have been found. For every \(\nu>0\),
\(\mathbb E e^{-\nu\sigma_C-\nu^2t_C/2}\le1\)
by padding the finite search and using \(e^{-\nu}-1+\nu\le\nu^2/2\) on each fresh bit. Write \(u=f(|C|)/|C|\). Then \(u\le1/M,\ ut_C\le2\kappa\). Apply \(y\le e^{y-1}\) to the exponent to obtain
\[
 \mathbb E[-\sigma_C u]\le \nu\kappa+\frac1{\mathrm e M\nu}.
\]
Optimize and sum over starting vertices. The zero-intensity case is immediate. This saves the factor from passing an exponential cutoff and needs only the negative score.

## Limits

**CHECKED.** [Scalar checks](../work/Contacts.lean) and [log](../work/contacts-final.log) assume the exponential estimate. The bound is for the sum over all pairs. It need not give a useful estimate at a preselected rare pair. A single Bernoulli edge at \(M=1\) contributes \(p(1-p)\), confirming the single counting of unordered pairs. The library’s contact-score method instead estimates a tail for two specified searches. Its hypotheses and output differ.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, untested.** To try this on a loop or surface ensemble, first condition on one local variable. A merge must have a nonnegative subadditivity defect and the unused variables must retain their known conditional law. Splitting or changing signs at a recoupling breaks this proof. There is no current Wilson application.
- **Critical percolation on transitive graphs (2026-12-28), ARGUED.** Try finite restrictions with a common layer budget and uniform control of boundary loss. The first obstacle is converting the averaged interface bound into one at the chosen root without an amenable exhaustion.
