---
name: Finite prefixes of an operational fixed point
does: Transport a terminating observation to any fixed point by substituting a finite iterate for an unknown combinator.
use_when: A recursive term is specified by conversion alone and the observation has a finite normalizing reduction.
kind: logic
field: Untyped lambda calculus
status: proved
checked: CHECKED the confluence induction and fresh-variable use in the attached text, not a kernel replay.
source: https://doi.org/10.5281/zenodo.25651137 pp. 2–3, Lemmas 4.1–4.2 and attached proof lines 2379–2388, 2545–2572, 2747–2838
found: 2026-12-26
---

## Statement

PROVED under the stronger input actually used. In pure untyped lambda calculus with full capture-avoiding beta reduction let \(T\) be closed and \(T x=_{\beta}x(Tx)\) for a fresh **free** variable \(x\). Let \(F,M,N\) be possibly open terms, \(FM=_{\beta}M\). If \((TF)N\) reduces to a beta normal form \(n\), then \(MN\) reduces to the same \(n\) up to alpha conversion.

## Why it works

PROVED. Compare syntax trees with bottom below every tree, otherwise comparing matching constructors recursively. The immediate approximation keeps variables, sends a redex or an application with bottom head to bottom, recursively compares arguments, and collapses an abstraction with bottom body to bottom. The paper's approximation lemma lifts the given finite reduction with large numeric labels, normalizes the labelled copy of \(T\), joins the two reductions, and erases labels. It supplies \(T\to^* W\) such that every \(P\) extending the immediate approximation of \(W\) still yields \((PF)N\to^* n\).

CHECKED. A nonbottom approximation of closed \(W\) starts with an abstraction. Open its body at fresh \(x\), obtaining \(U=_{\beta}xU\). A common reduct has form \(xU'\) with \(U\to^*U'\). Immediate approximations increase under reduction. Consequently every finite prefix below that of \(U\) either stops at bottom or fits an application headed by \(x\). Recurse on its strictly smaller argument, using \(U'=_{\beta}xU'\). Thus the approximation of \(W\) lies below \(\lambda x.x^k\bot\) for some finite \(k\). Choose \(x\) also fresh for \(M\) and plug in \(P=\lambda x.x^kM\). Now \(PF=_{\beta}F^kM=_{\beta}M\). Confluence gives the result.

## Limits

The report's Definition 2.2 says the equation is tested on closed inputs. The attached source uses the fixed-point property at de Bruijn variable zero in fpc_omega_bound. A variable is open. I found no bridge from the closed-only premise in this argument. The imported definition is external to the attached file. I did not reconstruct the indexed normalization proof, replay the project, or extend to beta-eta equivalence.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. A finite observation that transfers exactly by syntactic extension is unlike an analytic continuum limit with metric error.
