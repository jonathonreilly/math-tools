import Init
open Lean.Grind Std
namespace Barrier
set_option maxHeartbeats 2000000
variable {R : Type} [CommRing R]

-- p = 1024 P, pl and pd are partial derivatives.
def p (l d : R) := 222-25*l+d*(617-343*l)+d^2*(368*l-833)
def pl (d : R) := -25-343*d+368*d^2
def pd (l d : R) := 617-343*l+2*d*(368*l-833)

-- 1024^2 times the square-completion remainder divided by l^2 at k = d*l.
def b (l d : R) :=
  2048*l^2*((5-l)*p l d-(4*p l d+l*pl d-d*pd l d)*(2-d)-3*d*pd l d)
  -l^4*(pd l d)^2+2097152*(d^2*(1-4*l+l*d)+l^2)

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
theorem plus {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a+b := by grind
theorem powNN {a : R} (ha : 0 ≤ a) (i : Nat) : 0 ≤ a^i := by
  induction i with
  | zero => grind
  | succ i ih =>
    rw [Semiring.pow_succ]
    exact OrderedRing.mul_nonneg ih ha

theorem term {u v w x : R} (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w) (hx : 0 ≤ x)
    (c i j k m : Nat) : 0 ≤ (OfNat.ofNat c : R)*u^i*v^j*w^k*x^m :=
  OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (OrderedRing.mul_nonneg
    (OrderedRing.mul_nonneg (OrderedRing.ofNat_nonneg c) (powNN hu i)) (powNN hv j))
    (powNN hw k)) (powNN hx m)


theorem box0 (l d : R) (hu : 0 ≤ 8*l-2) (hv : 0 ≤ 6-8*l)
    (hw : 0 ≤ 4*d-0) (hx : 0 ≤ 2-4*d) : 0 ≤ b l d := by
  let u := 8*l-2
  let v := 6-8*l
  let w := 4*d-0
  let x := 2-4*d
  have identity : 134217728 * b l d =
     ((((530732663*u^6*v^0*w^3*x^0 +
     (2284430189*u^6*v^0*w^2*x^1 +
     3309336549*u^6*v^0*w^1*x^2)) +
     ((1244605167*u^6*v^0*w^0*x^3 +
     1461143150*u^5*v^1*w^3*x^0) +
     (7409286346*u^5*v^1*w^2*x^1 +
     13623177066*u^5*v^1*w^1*x^2))) +
     ((6012254478*u^5*v^1*w^0*x^3 +
     (1401847793*u^4*v^2*w^3*x^0 +
     8455789467*u^4*v^2*w^2*x^1)) +
     ((22720040179*u^4*v^2*w^1*x^2 +
     11803275593*u^4*v^2*w^0*x^3) +
     (1408767908*u^3*v^3*w^3*x^0 +
     4210533932*u^3*v^3*w^2*x^1)))) +
     (((19580954412*u^3*v^3*w^1*x^2 +
     (11879717028*u^3*v^3*w^0*x^3 +
     2517520681*u^2*v^4*w^3*x^0)) +
     ((1824681875*u^2*v^4*w^2*x^1 +
     9131749179*u^2*v^4*w^1*x^2) +
     (6340825297*u^2*v^4*w^0*x^3 +
     2293786638*u^1*v^5*w^3*x^0))) +
     ((1513083754*u^1*v^5*w^2*x^1 +
     (2167555018*u^1*v^5*w^1*x^2 +
     1675548782*u^1*v^5*w^0*x^3)) +
     ((713556559*u^0*v^6*w^3*x^0 +
     569060101*u^0*v^6*w^2*x^1) +
     (204128653*u^0*v^6*w^1*x^2 +
     171284695*u^0*v^6*w^0*x^3))))) := by
    unfold b p pl pd
    dsimp only [u,v,w,x]
    grind
  have positive : 0 ≤ 134217728 * b l d := by
    rw [identity]
    exact (plus (plus (plus (plus (term hu hv hw hx 530732663 6 0 3 0)
    (plus (term hu hv hw hx 2284430189 6 0 2 1)
    (term hu hv hw hx 3309336549 6 0 1 2)))
    (plus (plus (term hu hv hw hx 1244605167 6 0 0 3)
    (term hu hv hw hx 1461143150 5 1 3 0))
    (plus (term hu hv hw hx 7409286346 5 1 2 1)
    (term hu hv hw hx 13623177066 5 1 1 2))))
    (plus (plus (term hu hv hw hx 6012254478 5 1 0 3)
    (plus (term hu hv hw hx 1401847793 4 2 3 0)
    (term hu hv hw hx 8455789467 4 2 2 1)))
    (plus (plus (term hu hv hw hx 22720040179 4 2 1 2)
    (term hu hv hw hx 11803275593 4 2 0 3))
    (plus (term hu hv hw hx 1408767908 3 3 3 0)
    (term hu hv hw hx 4210533932 3 3 2 1)))))
    (plus (plus (plus (term hu hv hw hx 19580954412 3 3 1 2)
    (plus (term hu hv hw hx 11879717028 3 3 0 3)
    (term hu hv hw hx 2517520681 2 4 3 0)))
    (plus (plus (term hu hv hw hx 1824681875 2 4 2 1)
    (term hu hv hw hx 9131749179 2 4 1 2))
    (plus (term hu hv hw hx 6340825297 2 4 0 3)
    (term hu hv hw hx 2293786638 1 5 3 0))))
    (plus (plus (term hu hv hw hx 1513083754 1 5 2 1)
    (plus (term hu hv hw hx 2167555018 1 5 1 2)
    (term hu hv hw hx 1675548782 1 5 0 3)))
    (plus (plus (term hu hv hw hx 713556559 0 6 3 0)
    (term hu hv hw hx 569060101 0 6 2 1))
    (plus (term hu hv hw hx 204128653 0 6 1 2)
    (term hu hv hw hx 171284695 0 6 0 3))))))
  clear identity
  grind

theorem box1 (l d : R) (hu : 0 ≤ 8*l-2) (hv : 0 ≤ 6-8*l)
    (hw : 0 ≤ 4*d-2) (hx : 0 ≤ 3-4*d) : 0 ≤ b l d := by
  let u := 8*l-2
  let v := 6-8*l
  let w := 4*d-2
  let x := 3-4*d
  have identity : 16777216 * b l d =
     ((((306664335*u^6*v^0*w^3*x^0 +
     (983134329*u^6*v^0*w^2*x^1 +
     1246081889*u^6*v^0*w^1*x^2)) +
     ((530732663*u^6*v^0*w^0*x^3 +
     953070582*u^5*v^1*w^3*x^0) +
     (2154581010*u^5*v^1*w^2*x^1 +
     2870501002*u^5*v^1*w^1*x^2))) +
     ((1461143150*u^5*v^1*w^0*x^3 +
     (2263078769*u^4*v^2*w^3*x^0 +
     2458798447*u^4*v^2*w^2*x^1)) +
     ((2080420335*u^4*v^2*w^1*x^2 +
     1401847793*u^4*v^2*w^0*x^3) +
     (5875634292*u^3*v^3*w^3*x^0 +
     8088621084*u^3*v^3*w^2*x^1)))) +
     (((4234188620*u^3*v^3*w^1*x^2 +
     (1408767908*u^3*v^3*w^0*x^3 +
     9075667969*u^2*v^4*w^3*x^0)) +
     ((16539179079*u^2*v^4*w^2*x^1 +
     10416502127*u^2*v^4*w^1*x^2) +
     (2517520681*u^2*v^4*w^0*x^3 +
     6642700214*u^1*v^5*w^3*x^0))) +
     ((13755322930*u^1*v^5*w^2*x^1 +
     (9565497994*u^1*v^5*w^1*x^2 +
     2293786638*u^1*v^5*w^0*x^3)) +
     ((1823198431*u^0*v^6*w^3*x^0 +
     4013948785*u^0*v^6*w^2*x^1) +
     (2926474465*u^0*v^6*w^1*x^2 +
     713556559*u^0*v^6*w^0*x^3))))) := by
    unfold b p pl pd
    dsimp only [u,v,w,x]
    grind
  have positive : 0 ≤ 16777216 * b l d := by
    rw [identity]
    exact (plus (plus (plus (plus (term hu hv hw hx 306664335 6 0 3 0)
    (plus (term hu hv hw hx 983134329 6 0 2 1)
    (term hu hv hw hx 1246081889 6 0 1 2)))
    (plus (plus (term hu hv hw hx 530732663 6 0 0 3)
    (term hu hv hw hx 953070582 5 1 3 0))
    (plus (term hu hv hw hx 2154581010 5 1 2 1)
    (term hu hv hw hx 2870501002 5 1 1 2))))
    (plus (plus (term hu hv hw hx 1461143150 5 1 0 3)
    (plus (term hu hv hw hx 2263078769 4 2 3 0)
    (term hu hv hw hx 2458798447 4 2 2 1)))
    (plus (plus (term hu hv hw hx 2080420335 4 2 1 2)
    (term hu hv hw hx 1401847793 4 2 0 3))
    (plus (term hu hv hw hx 5875634292 3 3 3 0)
    (term hu hv hw hx 8088621084 3 3 2 1)))))
    (plus (plus (plus (term hu hv hw hx 4234188620 3 3 1 2)
    (plus (term hu hv hw hx 1408767908 3 3 0 3)
    (term hu hv hw hx 9075667969 2 4 3 0)))
    (plus (plus (term hu hv hw hx 16539179079 2 4 2 1)
    (term hu hv hw hx 10416502127 2 4 1 2))
    (plus (term hu hv hw hx 2517520681 2 4 0 3)
    (term hu hv hw hx 6642700214 1 5 3 0))))
    (plus (plus (term hu hv hw hx 13755322930 1 5 2 1)
    (plus (term hu hv hw hx 9565497994 1 5 1 2)
    (term hu hv hw hx 2293786638 1 5 0 3)))
    (plus (plus (term hu hv hw hx 1823198431 0 6 3 0)
    (term hu hv hw hx 4013948785 0 6 2 1))
    (plus (term hu hv hw hx 2926474465 0 6 1 2)
    (term hu hv hw hx 713556559 0 6 0 3))))))
  clear identity
  grind

theorem box2 (l d : R) (hu : 0 ≤ 8*l-2) (hv : 0 ≤ 6-8*l)
    (hw : 0 ≤ 4*d-3) (hx : 0 ≤ 4-4*d) : 0 ≤ b l d := by
  let u := 8*l-2
  let v := 6-8*l
  let w := 4*d-3
  let x := 4-4*d
  have identity : 16777216 * b l d =
     ((((482208479*u^6*v^0*w^3*x^0 +
     (993516593*u^6*v^0*w^2*x^1 +
     856851681*u^6*v^0*w^1*x^2)) +
     ((306664335*u^6*v^0*w^0*x^3 +
     3286099470*u^5*v^1*w^3*x^0) +
     (5689023946*u^5*v^1*w^2*x^1 +
     3563842482*u^5*v^1*w^1*x^2))) +
     ((953070582*u^5*v^1*w^0*x^3 +
     (11028429241*u^4*v^2*w^3*x^0 +
     19402171775*u^4*v^2*w^2*x^1)) +
     ((11119674167*u^4*v^2*w^1*x^2 +
     2263078769*u^4*v^2*w^0*x^3) +
     (21710199332*u^3*v^3*w^3*x^0 +
     42387315788*u^3*v^3*w^2*x^1)))) +
     (((27165184668*u^3*v^3*w^1*x^2 +
     (5875634292*u^3*v^3*w^0*x^3 +
     24764111009*u^2*v^4*w^3*x^0)) +
     ((53167801439*u^2*v^4*w^2*x^1 +
     37914828735*u^2*v^4*w^1*x^2) +
     (9075667969*u^2*v^4*w^0*x^3 +
     14957519342*u^1*v^5*w^3*x^0))) +
     ((34256608842*u^1*v^5*w^2*x^1 +
     (26100878354*u^1*v^5*w^1*x^2 +
     6642700214*u^1*v^5*w^0*x^3)) +
     ((3669184679*u^0*v^6*w^3*x^0 +
     8749060497*u^0*v^6*w^2*x^1) +
     (6925241801*u^0*v^6*w^1*x^2 +
     1823198431*u^0*v^6*w^0*x^3))))) := by
    unfold b p pl pd
    dsimp only [u,v,w,x]
    grind
  have positive : 0 ≤ 16777216 * b l d := by
    rw [identity]
    exact (plus (plus (plus (plus (term hu hv hw hx 482208479 6 0 3 0)
    (plus (term hu hv hw hx 993516593 6 0 2 1)
    (term hu hv hw hx 856851681 6 0 1 2)))
    (plus (plus (term hu hv hw hx 306664335 6 0 0 3)
    (term hu hv hw hx 3286099470 5 1 3 0))
    (plus (term hu hv hw hx 5689023946 5 1 2 1)
    (term hu hv hw hx 3563842482 5 1 1 2))))
    (plus (plus (term hu hv hw hx 953070582 5 1 0 3)
    (plus (term hu hv hw hx 11028429241 4 2 3 0)
    (term hu hv hw hx 19402171775 4 2 2 1)))
    (plus (plus (term hu hv hw hx 11119674167 4 2 1 2)
    (term hu hv hw hx 2263078769 4 2 0 3))
    (plus (term hu hv hw hx 21710199332 3 3 3 0)
    (term hu hv hw hx 42387315788 3 3 2 1)))))
    (plus (plus (plus (term hu hv hw hx 27165184668 3 3 1 2)
    (plus (term hu hv hw hx 5875634292 3 3 0 3)
    (term hu hv hw hx 24764111009 2 4 3 0)))
    (plus (plus (term hu hv hw hx 53167801439 2 4 2 1)
    (term hu hv hw hx 37914828735 2 4 1 2))
    (plus (term hu hv hw hx 9075667969 2 4 0 3)
    (term hu hv hw hx 14957519342 1 5 3 0))))
    (plus (plus (term hu hv hw hx 34256608842 1 5 2 1)
    (plus (term hu hv hw hx 26100878354 1 5 1 2)
    (term hu hv hw hx 6642700214 1 5 0 3)))
    (plus (plus (term hu hv hw hx 3669184679 0 6 3 0)
    (term hu hv hw hx 8749060497 0 6 2 1))
    (plus (term hu hv hw hx 6925241801 0 6 1 2)
    (term hu hv hw hx 1823198431 0 6 0 3))))))
  clear identity
  grind

theorem box3 (l d : R) (hu : 0 ≤ 8*l-6) (hv : 0 ≤ 8-8*l)
    (hw : 0 ≤ 4*d-0) (hx : 0 ≤ 2-4*d) : 0 ≤ b l d := by
  let u := 8*l-6
  let v := 8-8*l
  let w := 4*d-0
  let x := 2-4*d
  have identity : 2097152 * b l d =
     ((((1935142912*u^6*v^0*w^3*x^0 +
     (7009054720*u^6*v^0*w^2*x^1 +
     7649984512*u^6*v^0*w^1*x^2)) +
     ((2091630592*u^6*v^0*w^0*x^3 +
     9631856640*u^5*v^1*w^3*x^0) +
     (35591065600*u^5*v^1*w^2*x^1 +
     40166483968*u^5*v^1*w^1*x^2))) +
     ((11563814912*u^5*v^1*w^0*x^3 +
     (19741870336*u^4*v^2*w^3*x^0 +
     74726117120*u^4*v^2*w^2*x^1)) +
     ((87648214272*u^4*v^2*w^1*x^2 +
     26605426432*u^4*v^2*w^0*x^3) +
     (21313270016*u^3*v^3*w^3*x^0 +
     83001933824*u^3*v^3*w^2*x^1)))) +
     (((101751916032*u^3*v^3*w^1*x^2 +
     (32592934656*u^3*v^3*w^0*x^3 +
     12783402512*u^2*v^4*w^3*x^0)) +
     ((51428642448*u^2*v^4*w^2*x^1 +
     66283204576*u^2*v^4*w^1*x^2) +
     (22410288992*u^2*v^4*w^0*x^3 +
     4046022392*u^1*v^5*w^3*x^0))) +
     ((16855228528*u^1*v^5*w^2*x^1 +
     (22972440408*u^1*v^5*w^1*x^2 +
     8195319264*u^1*v^5*w^0*x^3)) +
     ((530732663*u^0*v^6*w^3*x^0 +
     2284430189*u^0*v^6*w^2*x^1) +
     (3309336549*u^0*v^6*w^1*x^2 +
     1244605167*u^0*v^6*w^0*x^3))))) := by
    unfold b p pl pd
    dsimp only [u,v,w,x]
    grind
  have positive : 0 ≤ 2097152 * b l d := by
    rw [identity]
    exact (plus (plus (plus (plus (term hu hv hw hx 1935142912 6 0 3 0)
    (plus (term hu hv hw hx 7009054720 6 0 2 1)
    (term hu hv hw hx 7649984512 6 0 1 2)))
    (plus (plus (term hu hv hw hx 2091630592 6 0 0 3)
    (term hu hv hw hx 9631856640 5 1 3 0))
    (plus (term hu hv hw hx 35591065600 5 1 2 1)
    (term hu hv hw hx 40166483968 5 1 1 2))))
    (plus (plus (term hu hv hw hx 11563814912 5 1 0 3)
    (plus (term hu hv hw hx 19741870336 4 2 3 0)
    (term hu hv hw hx 74726117120 4 2 2 1)))
    (plus (plus (term hu hv hw hx 87648214272 4 2 1 2)
    (term hu hv hw hx 26605426432 4 2 0 3))
    (plus (term hu hv hw hx 21313270016 3 3 3 0)
    (term hu hv hw hx 83001933824 3 3 2 1)))))
    (plus (plus (plus (term hu hv hw hx 101751916032 3 3 1 2)
    (plus (term hu hv hw hx 32592934656 3 3 0 3)
    (term hu hv hw hx 12783402512 2 4 3 0)))
    (plus (plus (term hu hv hw hx 51428642448 2 4 2 1)
    (term hu hv hw hx 66283204576 2 4 1 2))
    (plus (term hu hv hw hx 22410288992 2 4 0 3)
    (term hu hv hw hx 4046022392 1 5 3 0))))
    (plus (plus (term hu hv hw hx 16855228528 1 5 2 1)
    (plus (term hu hv hw hx 22972440408 1 5 1 2)
    (term hu hv hw hx 8195319264 1 5 0 3)))
    (plus (plus (term hu hv hw hx 530732663 0 6 3 0)
    (term hu hv hw hx 2284430189 0 6 2 1))
    (plus (term hu hv hw hx 3309336549 0 6 1 2)
    (term hu hv hw hx 1244605167 0 6 0 3))))))
  clear identity
  grind

theorem box4 (l d : R) (hu : 0 ≤ 8*l-6) (hv : 0 ≤ 8-8*l)
    (hw : 0 ≤ 4*d-2) (hx : 0 ≤ 4-4*d) : 0 ≤ b l d := by
  let u := 8*l-6
  let v := 8-8*l
  let w := 4*d-2
  let x := 4-4*d
  have identity : 2097152 * b l d =
     ((((653262848*u^6*v^0*w^3*x^0 +
     (2835480576*u^6*v^0*w^2*x^1 +
     4601802752*u^6*v^0*w^1*x^2)) +
     ((1935142912*u^6*v^0*w^0*x^3 +
     3459743744*u^5*v^1*w^3*x^0) +
     (13384501248*u^5*v^1*w^2*x^1 +
     22200074240*u^5*v^1*w^1*x^2))) +
     ((9631856640*u^5*v^1*w^0*x^3 +
     (7721496320*u^4*v^2*w^3*x^0 +
     25646189824*u^4*v^2*w^2*x^1)) +
     ((43725104896*u^4*v^2*w^1*x^2 +
     19741870336*u^4*v^2*w^0*x^3) +
     (9409322240*u^3*v^3*w^3*x^0 +
     25503420928*u^3*v^3*w^2*x^1)))) +
     (((44877686272*u^3*v^3*w^1*x^2 +
     (21313270016*u^3*v^3*w^0*x^3 +
     6708770464*u^2*v^4*w^3*x^0)) +
     ((13969464928*u^2*v^4*w^2*x^1 +
     25271772624*u^2*v^4*w^1*x^2) +
     (12783402512*u^2*v^4*w^0*x^3 +
     2696826576*u^1*v^5*w^3*x^0))) +
     ((4103795000*u^1*v^5*w^2*x^1 +
     (7420905824*u^1*v^5*w^1*x^2 +
     4046022392*u^1*v^5*w^0*x^3)) +
     ((482208479*u^0*v^6*w^3*x^0 +
     540407749*u^0*v^6*w^2*x^1) +
     (899965789*u^0*v^6*w^1*x^2 +
     530732663*u^0*v^6*w^0*x^3))))) := by
    unfold b p pl pd
    dsimp only [u,v,w,x]
    grind
  have positive : 0 ≤ 2097152 * b l d := by
    rw [identity]
    exact (plus (plus (plus (plus (term hu hv hw hx 653262848 6 0 3 0)
    (plus (term hu hv hw hx 2835480576 6 0 2 1)
    (term hu hv hw hx 4601802752 6 0 1 2)))
    (plus (plus (term hu hv hw hx 1935142912 6 0 0 3)
    (term hu hv hw hx 3459743744 5 1 3 0))
    (plus (term hu hv hw hx 13384501248 5 1 2 1)
    (term hu hv hw hx 22200074240 5 1 1 2))))
    (plus (plus (term hu hv hw hx 9631856640 5 1 0 3)
    (plus (term hu hv hw hx 7721496320 4 2 3 0)
    (term hu hv hw hx 25646189824 4 2 2 1)))
    (plus (plus (term hu hv hw hx 43725104896 4 2 1 2)
    (term hu hv hw hx 19741870336 4 2 0 3))
    (plus (term hu hv hw hx 9409322240 3 3 3 0)
    (term hu hv hw hx 25503420928 3 3 2 1)))))
    (plus (plus (plus (term hu hv hw hx 44877686272 3 3 1 2)
    (plus (term hu hv hw hx 21313270016 3 3 0 3)
    (term hu hv hw hx 6708770464 2 4 3 0)))
    (plus (plus (term hu hv hw hx 13969464928 2 4 2 1)
    (term hu hv hw hx 25271772624 2 4 1 2))
    (plus (term hu hv hw hx 12783402512 2 4 0 3)
    (term hu hv hw hx 2696826576 1 5 3 0))))
    (plus (plus (term hu hv hw hx 4103795000 1 5 2 1)
    (plus (term hu hv hw hx 7420905824 1 5 1 2)
    (term hu hv hw hx 4046022392 1 5 0 3)))
    (plus (plus (term hu hv hw hx 482208479 0 6 3 0)
    (term hu hv hw hx 540407749 0 6 2 1))
    (plus (term hu hv hw hx 899965789 0 6 1 2)
    (term hu hv hw hx 530732663 0 6 0 3))))))
  clear identity
  grind

theorem box5 (l d : R) (hu : 0 ≤ 8*l-8) (hv : 0 ≤ 21-8*l)
    (hw : 0 ≤ 4*d-0) (hx : 0 ≤ 4-4*d) : 0 ≤ b l d := by
  let u := 8*l-8
  let v := 21-8*l
  let w := 4*d-0
  let x := 4-4*d
  have identity : 80980417183744 * b l d =
     ((((97316770391*u^6*v^0*w^3*x^0 +
     (11691304310309*u^6*v^0*w^2*x^1 +
     17614932225093*u^6*v^0*w^1*x^2)) +
     ((20204284023*u^6*v^0*w^0*x^3 +
     2953531204704*u^5*v^1*w^3*x^0) +
     (40646067499648*u^5*v^1*w^2*x^1 +
     65583792316896*u^5*v^1*w^1*x^2))) +
     ((5059629306816*u^5*v^1*w^0*x^3 +
     (4499371570816*u^4*v^2*w^3*x^0 +
     62562092867456*u^4*v^2*w^2*x^1)) +
     ((102157198035584*u^4*v^2*w^1*x^2 +
     9984031023488*u^4*v^2*w^0*x^3) +
     (4171435612160*u^3*v^3*w^3*x^0 +
     50199715764224*u^3*v^3*w^2*x^1)))) +
     (((80551898302464*u^3*v^3*w^1*x^2 +
     (8926602921984*u^3*v^3*w^0*x^3 +
     2183117434880*u^2*v^4*w^3*x^0)) +
     ((20780705533952*u^2*v^4*w^2*x^1 +
     33524733038592*u^2*v^4*w^1*x^2) +
     (4493612412928*u^2*v^4*w^0*x^3 +
     442143604736*u^1*v^5*w^3*x^0))) +
     ((3870032265216*u^1*v^5*w^2*x^1 +
     (7005348823040*u^1*v^5*w^1*x^2 +
     1213349101568*u^1*v^5*w^0*x^3)) +
     ((41808822272*u^0*v^6*w^3*x^0 +
     237515046912*u^0*v^6*w^2*x^1) +
     (577604943872*u^0*v^6*w^1*x^2 +
     133864357888*u^0*v^6*w^0*x^3))))) := by
    unfold b p pl pd
    dsimp only [u,v,w,x]
    grind
  have positive : 0 ≤ 80980417183744 * b l d := by
    rw [identity]
    exact (plus (plus (plus (plus (term hu hv hw hx 97316770391 6 0 3 0)
    (plus (term hu hv hw hx 11691304310309 6 0 2 1)
    (term hu hv hw hx 17614932225093 6 0 1 2)))
    (plus (plus (term hu hv hw hx 20204284023 6 0 0 3)
    (term hu hv hw hx 2953531204704 5 1 3 0))
    (plus (term hu hv hw hx 40646067499648 5 1 2 1)
    (term hu hv hw hx 65583792316896 5 1 1 2))))
    (plus (plus (term hu hv hw hx 5059629306816 5 1 0 3)
    (plus (term hu hv hw hx 4499371570816 4 2 3 0)
    (term hu hv hw hx 62562092867456 4 2 2 1)))
    (plus (plus (term hu hv hw hx 102157198035584 4 2 1 2)
    (term hu hv hw hx 9984031023488 4 2 0 3))
    (plus (term hu hv hw hx 4171435612160 3 3 3 0)
    (term hu hv hw hx 50199715764224 3 3 2 1)))))
    (plus (plus (plus (term hu hv hw hx 80551898302464 3 3 1 2)
    (plus (term hu hv hw hx 8926602921984 3 3 0 3)
    (term hu hv hw hx 2183117434880 2 4 3 0)))
    (plus (plus (term hu hv hw hx 20780705533952 2 4 2 1)
    (term hu hv hw hx 33524733038592 2 4 1 2))
    (plus (term hu hv hw hx 4493612412928 2 4 0 3)
    (term hu hv hw hx 442143604736 1 5 3 0))))
    (plus (plus (term hu hv hw hx 3870032265216 1 5 2 1)
    (plus (term hu hv hw hx 7005348823040 1 5 1 2)
    (term hu hv hw hx 1213349101568 1 5 0 3)))
    (plus (plus (term hu hv hw hx 41808822272 0 6 3 0)
    (term hu hv hw hx 237515046912 0 6 2 1))
    (plus (term hu hv hw hx 577604943872 0 6 1 2)
    (term hu hv hw hx 133864357888 0 6 0 3))))))
  clear identity
  grind

theorem certificate (l d : R) (ha : 1 ≤ 4*l) (hb : 8*l ≤ 21)
    (hc : 0 ≤ d) (hd : d ≤ 1) : 0 ≤ b l d := by
  by_cases h : 8*l ≤ 6
  · by_cases m : 4*d ≤ 2
    · apply box0 <;> grind
    · by_cases v : 4*d ≤ 3
      · apply box1 <;> grind
      · apply box2 <;> grind
  · by_cases m : 8*l ≤ 8
    · by_cases v : 4*d ≤ 2
      · apply box3 <;> grind
      · apply box4 <;> grind
    · apply box5 <;> grind

#print axioms certificate
end Barrier
