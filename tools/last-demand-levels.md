---
name: Latest-demand anchors for shared flow capacity
does: Realize a time-varying maximum of fractional assignments by one simultaneously routable set of labels.
use_when: Many demands have separate flow witnesses that may reuse the same arcs.
kind: construction
field: Network optimization
status: proved
checked: Codex checked the threshold counts and all source cuts
source: https://arxiv.org/pdf/2612.40262v1 §2.4 Lemma 2.2 p. 5
found: 2026-12-26
---

## Statement

PROVED · Fix a root \(r\) of a finite directed network, capacities \(x\ge0\), pairs \(p\) of vertices with nonnegative weights \(z_p\) and completion times \(\tau_p\ge0\). Capacities and weights are multiples of \(\mu>0\). Require for **every** \(U\) missing \(r\)
\[
 x(\delta^+ U)\ge\max_{p:\,p\cap U\ne\varnothing}z_p ,
\]
including pairs wholly inside \(U\), empty maximum zero. For each level \(\theta=\mu,2\mu,\ldots,\max z_p\), assign one label of mass \(\mu\) to a latest completing pair among \(z_p\ge\theta\). Write \(\alpha_p\) for mass assigned to \(p\). Then
\[
 \sum_{\tau_p>t}\alpha_p=\max_{\tau_p>t} z_p,\quad
 \sum_p \alpha_p\tau_p=\int_0^\infty\max_{\tau_p>t}z_p\,dt,\quad
 \sum_{p\in I}\alpha_p\le\max_{p\in I}z_p.
\]
Choose either endpoint separately for each label. All chosen masses can be sent simultaneously to \(r\), one path per label. The routing claim survives discarding or reassigning a label to any pair eligible at its level.

## Why it works

CHECKED · A level survives at time \(t\) precisely if some eligible pair survives. Labels on any subset have distinct levels below its largest weight. Attach a supersource with arcs to the chosen endpoints. For each \(U\) excluding \(r\), labels sourced in \(U\) have total mass bounded by the displayed cut. Thus every supersource cut has at least the total mass. Scale by \(1/\mu\) and use integral max flow.

## Limits

Reassignment preserves routability, generally losing the time identity. A cut guarantee only for separated pairs fails for a pair trapped together away from the root. I did not check the full stability proof or the final integrality-gap constant.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Try only after deriving a nonnegative directed capacity model for overlapping boundary defects. Test a cut containing both ends of a defect first. An estimate of separated correlations would leave this cut uncontrolled. No such model established.
