---
name: Conditional overlap across an annulus
does: Bound the variance left by an intermediate observation using better data and a small fraction of the outer variance.
use_when: Two descriptions of an exterior agree on most configurations but rare failures may carry the entire signal.
kind: comparison
field: Random-cluster models
status: proved
checked: CHECKED by Codex by projection and by a pairwise integral for general readouts
source: https://doi.org/10.5281/zenodo.25649165 pp. 24–26, Lemmas 6.1–6.3
found: 2026-12-26
---

## Statement

PROVED, abstracted from Lemma 6.1. On a standard probability space take observations \(X,Y,T\) with \(\sigma(X)\subseteq\sigma(Y)\cap\sigma(T)\), a binary \(f\), and a bad event \(B\in\sigma(Y)\). Put \(V_Z=E\operatorname{Var}(f\mid Z)\). On \(B^c\), given \(Y\), the two laws of \(T\) conditional on \(f=0,1\) must have overlap \(\int\min(g_0,g_1)\ge a>0\) whenever both values occur. Assume \(P(B\mid T)\le b\) a.s. Then
\[
 V_Y\le (a^{-1}+2)V_T+2b V_X .
\]
CHECKED extension. For real square-integrable \(f\) and jointly measurable conditional densities \(g_s\) of \(T\) given \(Y,f=s\) relative to a common measure at fixed \(Y\), require the same overlap for almost every independent pair \(s,t\) drawn from \(f\mid Y\) on good readings. Replace \(a^{-1}\) by \(a^{-2}\).

## Why it works

CHECKED. Given \(Y\), put \(q=P(f=1\mid Y)\). The remaining mean variance after observing T is \(q(1-q)\int g_0g_1/((1-q)g_0+qg_1)\), at least \(a q(1-q)\). In general use half the average squared difference of two independent conditional copies. Bayes' rule inserts the factor \(\int g_sg_t/\bar g\), with \(\bar g\) the mixture. Cauchy–Schwarz bounds it below by \((\int\sqrt{g_sg_t})^2\ge a^2\). Integrate, then discard Y from the finer predictor.

On B predict with \(q_X=E(f\mid X)\). Split \(f-q_X=(f-q_T)+(q_T-q_X)\). The second square is T-measurable and has mean \(V_X-V_T\), so only a fraction b is lost. In the paper, heavy crossing clusters are overwhelmingly positive, which couples the two exterior readings. Conditional failure control comes from protecting small shells.

## Limits

A small unconditional bad probability fails. Take X constant, Y revealing a rare flag, T revealing that flag and a fair bit, and f the flag times the bit. All variance is on flagged readings. The paper's shell estimates use CITED Ising-specific conditional odds, not checked here. Iteration from R to 4R with polynomial cost of degree A needs \(2b\,4^A<1\) for summability.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open as a way of controlling the conditional variance in the library's coarse-transfer-loss. Under independent endpoint marginals take f to be the square root of the joint density, X coarse common data, Y retained observations and T a finer exterior measurement incomparable with Y. Test overlap at fixed physical collar width and the conditional bad probability before iterating. Reject if a winding sign is recoverable exactly from T but hidden from Y, or the overlap goes to zero with the mesh. This comparison supplies no selective Wilson input. See [return-overlap](return-overlap.md) for a different test that charges failures by their contribution to the trace.
