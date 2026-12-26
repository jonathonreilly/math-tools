---
name: Synchronizing branch counts by a circle lift
does: Bounds the discrepancy of active steps for arbitrarily many columns by four and forces a common return increment.
use_when: A piecewise linear two-coordinate update acts on all directions with the same parameter.
kind: rigidity
field: Cluster algebras
status: proved
checked: Codex · Checked the quadrant itinerary, wrap count and finite recurrence. Not the whole invariant-ring classification.
source: https://arxiv.org/abs/2612.40055 §3 Definitions 12–13 and Lemma 3.2, §4 Lemma 4.1
found: 2026-12-26
---

## Statement

**PROVED.** For $h>0$ iterate $T(x,y)=(y,-x+h\max(y,0))$ on any finite nonempty set of vectors, assuming neither coordinate is ever zero. Let $r_i(t)$ count steps with $y>0$ on trajectory $i$ among times $0,\ldots,t-1$. Then $r_i(t)\ge\lfloor t/3\rfloor$ and $|r_i(t)-r_j(t)|\le4$. Given any additional finite-valued state sequence there are even $s<t$ with the same state, the same respective quadrants and parities of counts of visits to quadrant III, and $r_i(t)-r_i(s)=d>0$ independent of $i$.

## Why it works

**CHECKED.** Negative steps go IV to III or III to II. Only IV enters III. Thus counts $c,m$ of IV and III visits differ by at most one. The positively homogeneous map is a homeomorphism with determinant one on each branch. On angles in $[\pi,3\pi)$ choose the increasing lift taking $\pi$ to $\pi/2$. It takes $3\pi/2$ to $\pi$, so exactly a step from III requires a wrap. After $t$ steps two lifted angles remain less than a turn apart, giving $|m_i-m_j|\le1$. Now $r=t-2m+(m-c)$ gives four. Record differences from one reference count with the finite data and repeat far enough apart.

## Limits

The application fixes the signs in two polynomial mutation words and obtains a common matrix power by normalizing the columns in III. The repeated piece may differ from the initial piece. Different parameters, axis hits or noninvertible angular maps invalidate the count.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** I see no common scalar angle lift for the coupled color directions.
