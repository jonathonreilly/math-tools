---
name: Signed dyadic merger of paired information
does: Bound information density from a thermal cube and subvolume positive increments.
use_when: Two stationary bands share large internal boundary entropies.
kind: multiscale
field: Information theory
status: proved
checked: 2511 A1–A5 rederived constants and controls conditional on the cited tail
source: [Methods L218–244](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L218-L244) and [check C97–107](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L97-L107)
found: 2026-12-19
---

## Statement

For a translation-invariant pair of finite-alphabet fields on $\mathbb Z^3$ write $I_s$ for mutual information of their side-$s$ cubes. For eight children $E_s=I_{2s}-8I_s=TC(XY)-TC(X)-TC(Y)$ where $TC(V)=\sum H(V_i)-H(V)$. For $t\ge1$ start at $s_0=\lceil t\rceil$, double to $s_*\ge t^4$. If $I_{s_0}\le K$ and $(E_s)_+\le K(s/t)^{3-\gamma}$ for prior doublings, $\gamma>0$, then $(t/s_*)^3I_{s_*}\le K+K/[8(1-2^{-\gamma})]$. Add any proven normalized tail error to pass to the limit.

## Why it works

Expand entropies before taking positive parts. The normalized increments are $t^3 E_s/(8s^3)$. Starting at one instead needs a small-scale gain over cubic growth to avoid a logarithm.

## Limits

Swapping two independent fair bits across children creates $2\log2$ from zero child information. A repeated shared bit passes the later start yet violates bounded $t^3I_1$.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Test the first merger on the same infinite cylinder, avoiding a periodic seam. The cited tail is $O(t^4/s_*)$. The check found no bound for the thermal cube or the signed increments.
