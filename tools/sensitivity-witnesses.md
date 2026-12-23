---
name: Sensitivity tails from boundaries of witness events
does: Turns boundary estimates on intersections of flip events into a high-moment bound without independence.
use_when: Many possible updates act at the same state and each short list of successful updates is observable.
kind: concentration
field: Probability and proof complexity
status: proved
checked: Reader rederived the finite recurrence, Fourier split and multiplicities by hand. No replay of the labeling theorem.
source: Sensitivity, boundary and tail lemmas https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000171-random-cnf-bounded-depth-frege/tex/stacks.tex#L28-L89 | Stable sets https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000171-random-cnf-bounded-depth-frege/tex/labeling.tex#L15-L41
found: 2026-12-22
---

## Statement

PROVED · Here is the finite form of the argument. Let \(m\ge1\) measurable maps act on a probability space. Let \(\sigma(x)\) count the maps changing a bit \(F(x)\). For \(u=0,1\) and each ordered list of \(j<h\) maps, repetitions allowed, form \(E=\{F=u,\ \text{every listed map changes }F\}\). Suppose for all such events
\[
\mathbb E\#\{i:1_E(T_i x)\ne1_E(x)\}\le D\Pr(E)+\delta,\quad D,\delta\ge0.
\]
Then
\[
\Pr(\sigma\ge s)\le s^{-h}\big[D^h+2\delta\sum_{j=0}^{h-1}D^{h-1-j}m^j\big]\quad(s>0).
\]

## Why it works

CHECKED · At a point in \(E\), every flip exits \(E\), even for an unlisted map. Sum the boundary bound over lists. Each point of color \(u\) occurs exactly \(\sigma^j\) times. The two colors together give \(M_{j+1}\le D M_j+2m^j\delta\) for \(M_j=\mathbb E\sigma^j\). Iterate from one and use Markov. Only the outgoing part of the boundary is needed.

PROVED · One way to supply the premise uses independent stacks of fair bits. For each \(k\)-set of stacks pop their tops only on one prescribed top pattern. Assume distinct sets overlap in at most \(q\) stacks, each stack occurs at most \(2^k H\) times, and the event reads finitely many bits. In the Walsh expansion of its indicator, the expected number of changes from these maps is at most
\[
\sum_A[6(k+1)^q H |A|+4|A|^{q+1}]\,\widehat{1_E}(A)^2 .
\]
CHECKED · For one map keep only terms touching a moved stack. After a pop the fresh configuration is independent of the trigger. Before the pop split off terms using more than \(q\) affected tops. These can hit at most \(|A|^{q+1}\) sets per term by uniqueness of each such tuple. Group the rest by their at most \((k+1)^q\) possible top subsets. Cauchy–Schwarz costs this number and conditioning costs the trigger probability \(2^{-k}\). Squaring the before/after difference costs 2 and splitting the before part costs another 2. CITED · The note uses the Linial–Mansour–Nisan Fourier tail for shallow circuits.

## Limits

CHECKED · A mean bound for \(F\) alone misses rare concentrations. The boundary estimate must survive the intersections. Uniform additive errors can grow like \(m^{h-1}\). Nothing here requires stationarity of the maps.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, open as an auxiliary estimate. Count blocks whose refresh changes a threshold test for a winding defect. Put independent update tapes into the state. First measure the outgoing boundary conditional on one specified pivotal block. If it scales with the number of cutoff cells the desired uniform premise fails. Wilson blocks do not have the independent fair-bit law. Even success needs a nonabelian input and a comparison with the trace.
