---
name: Keeping cancellation on untouched coordinates
does: Preserve most of a product Fourier bound when a perturbation couples small sets of coordinates.
use_when: The total phase error decays slowly but each interaction has small support and low amplitude.
kind: bound
field: Fourier analysis and probabilistic number theory
status: conditional
checked: Codex derived the estimate by hand. Lean checked the binary expansion bound given estimates for its terms.
source: https://doi.org/10.5281/zenodo.25655657 §§2–4 and §6(ii) give the data and question. This refinement is separate.
found: 2026-12-26
---

## Statement

**ARGUED extension.** Given exterior information, suppose the coordinates indexed by a finite $B$ are conditionally independent. Write a real phase $V$ as an exterior constant plus $\sum_{p\in B}Z_p(\omega_p)$ and $\sum_{S\subseteq B,\ |S|\ge2} Y_S(\omega_S)$. All functions may depend measurably on the exterior. Fix a real frequency $\xi$. Suppose uniformly in the exterior
$$|E_p e^{i\xi Z_p}|\le\rho,\quad 0<\rho\le1,\qquad |Y_S|\le a_S.$$
Then both the conditional and unconditional characteristic functions have modulus at most
$$\rho^{|B|}\exp\!\left(|\xi|\sum_{|S|\ge2}a_S\rho^{-|S|}\right).$$

## Why it works

Write $D_S=e^{i\xi Y_S}-1$. Expand the product of $1+D_S$. In a term indexed by a list $s$ of selected supports, first integrate out coordinates outside $U=\bigcup_{S\in s} S$. The integrand there is a product, so the term $A(s)$, including its conditional expectation, obeys
$$|A(s)|\le\rho^{|B|-|U|}\prod_{S\in s}|\xi|a_S
\le\rho^{|B|}\prod_{S\in s}w_S,\qquad w_S=|\xi|a_S\rho^{-|S|}.$$
This also holds for lists with repetitions, since the same suprema can be used repeatedly. The negative exponent is harmless when supports overlap. No conditional independence of the interactions is assumed.

**CHECKED by Lean kernel.** [Block.lean](../work/Block.lean), theorem Block.interaction_bound, proves that for any finite list of decisions, the binary expansion including or omitting each decision has size at most $C\prod(1+w_S)$ if its terms have size $\le C\prod_{S\in s}w_S$. The ordered arithmetic laws and subadditivity of size are explicit hypotheses. Lean 4.32.0, Init only, no axioms reported. [Log](../work/lean.log) includes earlier memory failures of larger imports. The complex absolute value instance, the term estimate and the remaining analysis are hand arguments.

**ARGUED.** Take $C=\rho^{|B|}$ and apply $1+x\le e^x$. A growing exponent is acceptable provided it consumes only a fixed fraction of $|B|\log(1/\rho)$.

## Limits

CHECKED. With at least two coordinates let the single exponential factors be independent signs of mean zero and let one interaction exponential be their product. Take $\xi=1$ and arguments zero or $\pi$. The total product is identically one. Omitting $\rho^{-|S|}$ would falsely allow sending $\rho$ to zero.

## Tried on

- Goldbach window variance, density regularity (2026-12-26) — **ARGUED.** [Zkik, §§2–4 and §6(ii)](https://doi.org/10.5281/zenodo.25655657) gives every decay power below one. Use the notation and one-prime estimate in [the source card](prime-block-cancellation.md). Identification of the series with the arithmetic law remains CITED. No three-band calculation is used.

**ARGUED.** For each $S$ collect exactly the squarefree $g$ with prime support intersecting $B$ in $S$. The summable majorant in the card gives
$$a_S=\frac K4\prod_{p\in S}x_p,\qquad
\sum_{|S|\ge2} a_S\rho^{-|S|}
\le \frac K8(s/\rho)^2 e^{s/\rho},\quad s=\sum_{p\in B}x_p.$$
Indeed the outside factors sum to at most $K/J$. Crucially, the singleton terms are still precisely those in Lemma 8, which is uniform in the whole block and in the exterior. Use **all** primes in $[P,1.9P]$, $|\xi|Jx_P=400$, and $\rho=3/4$. CITED prime number theorem gives $|B|\asymp P/\log P$. Since $s=O(1/(P\log P))$ and $|\xi|\asymp P^2$, the exponent is $O((\log P)^{-2})$. Averaging the conditional estimate yields, for large frequencies,
$$|\widehat\nu(\xi)|\le C\exp\!\left(-c\sqrt{|\xi|}/\log|\xi|\right).$$
Every polynomial multiple is integrable, so Fourier inversion gives a bounded smooth density with all derivatives bounded. This addresses §6(ii) conditional on the stated inputs. The quickest way to break the argument would be a singleton estimate valid only after averaging the other block variables. In §4.2 the omitted cofactors instead have a uniform positive tail bound and all retained cofactors divide a fixed small-prime product.

- Yang–Mills mass gap (2026-12-26) — **ARGUED, open.** For a proposed normalized seam observable written as a product of local phases, measure the total support-weighted remainder per genuinely independent block. Reject the test if $\sum|\xi|a_S\rho^{-|S|}$ exhausts $|B|\log(1/\rho)$ or if normalization by the vacuum sector consumes the gain. It requires an actual phase representation and control of the sum over excitations. The Wilson partition ratio has not been put in this form. The expansion alone is group blind.
