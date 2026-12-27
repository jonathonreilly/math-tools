---
name: Testing a local obstruction at an auxiliary prime
does: Convert vanishing at one large auxiliary modulus into a rank bound at the desired modulus via a controlled integral presentation.
use_when: One continuation has different exceptional slots in different reductions and both come from the same integral operator.
kind: bound
field: Arithmetic geometry
status: proved
checked: Codex verified the length rearrangement, Smith normal form analogue and rate. The synthetic torsion estimate, retractions and cutoff descent are not independently checked.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L5682-L5940 (Synthetic IV, §16, loss under reduction and the two reductions of one obstruction)
found: 2026-12-27
---

## Statement

**PROVED** in the paper's controlled lattice category. The reusable numerical hypothesis for a family of integral obstruction maps \(f\) of size \(u\) is a nonnegative rank \(r\), normalized image lengths \(\lambda_Q\ge0\), and a polynomial \(P\) independent of \(Q>1\), such that for all \(t\ge u\)
\[
 0\le(r-\lambda_Q)\log Q\le P(t)r+2e^{-t}.
\]
If \(\log Q\ge2P(t)\) then for **every** other modulus \(M>1\)
\[
 \lambda_M\le r\le2\lambda_Q+4e^{-t}/\log Q .
\]
In particular if \(u=O(1+\log m)\), \(\lambda_{(p')^m}=0\) for one fixed prime \(p'\), and \(D\ge\max(1,\deg P)\), the error at \(p^m\) is \(O(m^{-1}e^{-c m^{1/D}})\) for some \(c>0\).

## Why it works

**CHECKED.** Move the rank term to the left and take \(t=c m^{1/D}\) with \(c\) small. For an ordinary integer matrix with nonzero Smith factors \(d_i\), \(\lambda_Q=\log|\mathrm{im}(f\bmod Q)|/\log Q\). The loss times \(\log Q\) is \(\sum_i\log\gcd(Q,d_i)\), bounded by the log saturation index. IV uses the analogous torsion length, controlled by two lattice radius estimates.

**PROVED** the paper recovers a widened section by a retraction from a long common reading. Restriction to the extra \(p\)-slot is the obstruction. Modulo \((p')^m\) the extension needs only a \(p'\)-slot, so the \(p\)-slot is zero. This explains why two independent extensions without the same integral map would be useless.

## Limits

**CITED** Synthetic II §8 supplies the reduction formula. III supplies the integral models, and IV §§13–15 construct the extensions. An integral matrix multiplied by \(Q\) vanishes modulo \(Q\) without losing rational rank. Its torsion cost invalidates the smallness condition. The estimate alone gives neither a single map exact at all precisions nor removal of a change of cutoff.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), no direct use.** A character expansion would first need an integral obstruction before evaluating real Wilson weights. Test denominator and saturation-index growth in the smallest nontrivial truncation.
- **ARGUED · Tate conjecture for cycles, untested.** Compare simultaneous integral cycle maps if a common height bound controls saturation at the test prime.
