---
name: Signed telescoping with two matched laws
does: Cancel the interior levels of a paired comparison by matching opposite ends in its two channels.
use_when: A large term can be moved across a scale in each channel, but the available match goes in opposite directions.
kind: multiscale
field: Probability and signed measures
status: proved
checked: CHECKED by Codex by collecting coefficients of every level, including the single-level case.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000019-walking-out-of-minicrypt/tex/staircases.tex#L29-L51 Signed cancellation, displayed identity | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000019-walking-out-of-minicrypt/tex/proof.tex#L38-L59 cancellation lemma
found: 2026-12-22
---

## Statement

**PROVED** in 000019 for probability laws. Write \(S_j^+,S_j^-\) for finite signed measures on one space, \(0\le j\le m\), and \(R_j^\pm\) for intermediate laws for \(1\le j\le m\). Let \(E\) be a terminal error. Form
\[
 B=S_m^+-S_m^-+2E+
 \sum_{j=1}^m\sum_{\sigma=\pm}
 (S_{j-1}^\sigma+S_j^\sigma-2R_j^\sigma).
\]
If \(R_j^+=S_j^+\), then
\[
 B=S_0^+-S_0^-+2E+2\sum_{j=1}^m(S_{j-1}^--R_j^-).
\]
If the plus match is approximate, add \(2\sum_j(S_j^+-R_j^+)\) on the right. In any common test seminorm the total cost is at most the initial discrepancy plus twice the sum of all residual and terminal costs.

## Why it works

**CHECKED.** Add and subtract twice the matched end in each channel. The plus difference points backward and the minus difference forward. Every interior coefficient becomes zero. The two surviving far endpoints cancel the original pair, also giving the formula for \(m=0\). The paper realizes the coefficients \(1,1,-2\) by sampling one of three alternatives with those absolute weights and attaching a sign. Its extra terminal choice brings the total unsigned weight per channel to \(4m+1\). Keeping the signs until after matching is essential.

## Limits

The combined measure \(B\) must be what one needs to bound. The formula alone gives no estimate for the terminal difference by itself. Separately normalizing unnormalized laws can destroy the match. Uniform per-level error grows linearly and a sampled normalized version dilutes the signal.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, open diagnostic.** Pair the two log partition functions after division by their volumes and try opposite intermediate laws at block steps. First derive an identity for the actual observable, for instance a derivative of the normalized pressure, without adding uncontrolled second differences. An additive discrepancy per site must still be multiplied by the volume. The [pressure calculation](../coverage/anthropic.md) gives a necessary accounting check.
