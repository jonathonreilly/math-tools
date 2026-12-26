---
name: Binary offsets in an inverse-trace colouring
does: Doubles three field axes while excluding every monochromatic two-by-two-by-two box.
use_when: Taking a difference along one axis removes two offsets and creates a forbidden affine plane.
kind: construction
field: Ramsey theory
status: proved
checked: Codex — verified both cases using the trace of the reciprocal of a trace-zero element
source: https://hexagonmath.org/2612.08334v1 §2, cube construction
found: 2026-12-26
---

## Statement

PROVED. Let \(K=\mathbb F_8\), \(I(u)=u^{-1}\) off zero, \(I(0)=0\), and \(T(u)=u+u^2+u^4\). On \((K\times\mathbb F_2)^3\) colour by
\[
 T(I(x+y)(x+z))+s_x+s_y+s_z,
\]
where the three coordinates are \((x,s_x),(y,s_y),(z,s_z)\). No product of three two-element subsets is monochromatic.

## Why it works

CHECKED. Coincident field components on an axis change the offset, so all three field differences are nonzero. Write them \(a,b,c\). For \(a\ne b\), taking the \(z\)-difference forces the four distinct \((x+y)/c\) to lie in one level of \(T\circ I\). Each level has size four. Its sum is one, whereas the four corners sum to zero. Indeed the three nonzero trace-zero elements satisfy \(u^3+u+1=0\), so their inverses are the three roots of \(v^3+v^2+1\) and sum to one. The complementary sum agrees.

For \(a=b\), sum the four entries in an \(xy\) face. With \(t=(x+y)/a\) one gets \(T(I(t)+I(t+1))=0\). For \(t=0,1\) the argument is one. Otherwise it is the reciprocal of a nonzero trace-zero element \(t^2+t\). Each such reciprocal has trace one since its Frobenius conjugates comprise the cubic’s three roots.

CHECKED by [finite enumeration](../work/2026-12-26/b02/examples.py). Direct enumeration in a polynomial basis found zero monochromatic boxes among all \(1{,}728{,}000\) choices. See the log.

## Limits

ARGUED. Larger fields can contain affine planes in a trace level. No larger-grid optimality follows. I did not check the computer searches in later sections.

## Tried on

- Bipartite and multipartite Ramsey thresholds (2026-12-26) — ARGUED. To extend the construction, test first for a monochromatic affine plane in a derivative level.
- Yang–Mills (2026-12-26) — ARGUED. No use seen. Forbidding binary boxes has no identified relation to the Wilson trace.
