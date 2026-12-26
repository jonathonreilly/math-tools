---
name: Local corrections to a trace-free index form
does: Turn intermittent favorable directions into a quantitative negative index despite cancellation of the trace.
use_when: Positive directions vary from interval to interval and no fixed vector has the right sign everywhere.
kind: bound
field: Riemannian geometry
status: proved
checked: Codex checked the quadratic gain and block length for general rank
source: https://hexagonmath.org/2612.08383v1 §5, Lemma 5.1 and (5.4), pp. 10–11
found: 2026-12-26
---

## Statement

PROVED in rank three, CHECKED general form. For integrable symmetric $r\times r$ matrices $J(t)$ of trace zero on $[0,L]$ put $I(f)=\int(|f'|^2-f^TJf)$ on $H^1_0$. In every full integer unit interval assume there is a subinterval of length $h\sigma$ and a fixed unit vector $u$ there with $u^TJu\ge ad/\sigma^2$ almost everywhere, $a,h>0$ fixed, $\sigma,d>0$ allowed to vary, and $d^2/\sigma\ge\delta^2>0$. Choose any nonnegative nonzero smooth bump $\psi$ supported inside $(0,h)$ and set $c=a^2(\int\psi)^2/\int|\psi'|^2$. For each positive integer $N$ with $cN^2\delta^2>2r$, the negative index is at least $\lfloor L/(3N)\rfloor$.

## Why it works

CHECKED. On a length-$3N$ block take the $r$ coordinate fields with a common trapezoid cutoff rising and falling in $N$ units and flat between. Their forms sum to $2r/N$. In each middle unit add $\theta u_i u\psi((t-t_0)/\sigma)$ to field $i$ on the chosen interval starting at $t_0$. The summed derivative cross term vanishes there. The change is at most $(\theta^2\int|\psi'|^2-2\theta ad\int\psi)/\sigma$. Minimization gains $cd^2/\sigma$. At least one corrected field has negative form. Extend by zero and use disjoint blocks.

## Limits

This constructs negative directions, with no positive lower bound on the whole form. It needs a fixed direction throughout each short interval. The source's geometric estimates producing these intervals were not rebuilt.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, possible falsifier for a uniform curvature method. Look for a trace-free component in a parallel frame and price the full positive background before claiming a negative direction. Reject if the background exceeds the bump gain. This cannot by itself produce a physical gap.
