---
name: Local state counting without a microscopic rank factor
does: Upgrade heat-kernel locality to trace-class localization and glue overlapping counts with leading constant one.
use_when: Low-energy modes are locally detectable but microscopic row spaces grow with the cutoff.
kind: decay-and-gaps
field: Ising scaling limits
status: proved
checked: CHECKED by Codex by telescoping projections and controlling both cross terms
source: https://mathpreprints.org/JLPDQ.NZZWL/ v1 §3 Lemmas 3.1–3.2 pp. 7–8 and §5 Proposition 5.1 pp. 11–12
found: 2026-12-26
---

## Statement

**PROVED** for the row projections in the paper. **CHECKED** abstract version. Let \(H\ge0\) be self-adjoint, \(P\) a spectral projection below or at \(a<\infty\). Let \(E_I\) be orthogonal projections increasing under inclusion. Use Schatten norms. Suppose \(A=e^{-tH}E_I\) is Hilbert–Schmidt, \(t>0\), and \(E_s\) for integer enlargements of \(I\) increases strongly to 1. Given \(\|PE_s\|_2\le M_s,\ \|(1-E_s)A\|_2\le b_s\),
\[
 \|PE_I\|_1\le e^{at}\left(M_0\|A\|_2+\sum_{s\ge0}M_{s+1}b_s\right).
\]
One may take \(M_s=e^{at_s}\|e^{-t_sH}E_s\|_2\). For \(I_1,I_2\subset J\), put \(F(I)=\|E_IP\|_2^2\), \(D=(E_J-E_{I_1})(E_J-E_{I_2})P\). If \(\|D\|\le\delta,\ \|E_JP\|_1\le M\), then
\[
 F(J)\le F(I_1)+F(I_2)+2\sqrt{F(I_2)\delta M}+\delta M .
\]
No commutation between the two smaller projections is needed.

## Why it works

**CHECKED.** In \(PA\), telescope the identity as \(E_0+\sum E_{s+1}(E_{s+1}-E_s)\). Each product costs two Hilbert–Schmidt norms. Multiply by \(Pe^{tH}\) on the left. For gluing, \(\|D\|_2^2\le\|D\|\|D\|_1\le\delta M\). Split \(E_JP\) orthogonally at \(E_{I_1}\), insert \(E_{I_2}\) in the remainder, then square.

**PROVED** §5 uses a second useful comparison. On a common finite observation space compress two heat operators by isometries to \(A_t,B_t\). If both the absolute trace difference and operator norm difference are at most \(e\), and \(Q\) projects onto the compressed low strip modes of rank \(r\), the first compressed low-energy count is at most
\[
 r+e^{at}\{\mathrm{Tr}((1-Q)B_t)+(1+r)e\}.
\]
Indeed bound the low projector by identity on \(Q\), by the scaled heat operator on its complement, and subtract the rank-\(r\) trace from the full trace. Relative entrywise control for nonnegative kernels of bounded norm and bounded trace gives precisely the two errors.

## Limits

The geometric sum must converge uniformly. An operator norm difference alone does not bound the trace difference. The paper starts with earlier mixing and spectral information and uses a separate strip count. I did not check the imported Ising results or the continuum embedding.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Try bounding a local gauge-invariant heat trace and its collar tail on a physical time slice. Kill if the norm cost grows like the microscopic face dimension or if the locality estimate already assumes the desired mass. A transfer gap alone misses multiplicities.
- Mass counting in the planar Ising field beyond the first thresholds (2026-12-26) — **ARGUED, untested.** The cost of two separated excitations must exceed the chosen spectral window. This fails once the window enters a two-particle continuum.
