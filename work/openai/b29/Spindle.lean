import Init

/- Interval endpoints are integers. Check the seven placements without using
   any of the rounded vertex coordinates from the paper. Before rotation the
   common denominator is 12*100000. After rotation it is 37 times that. -/
namespace Spindle

abbrev Box := Int × Int
def unitScale : Int := 100000
def whole : Int := 12 * unitScale
def rad3 : Box := (173205,173206)
def rad11 : Box := (331662,331663)
def rad33 : Box := (574456,574457)
def bracket (r : Box) (n : Int) : Bool :=
  decide (0 < r.1 ∧ r.1^2 < n*unitScale^2 ∧ n*unitScale^2 < r.2^2 ∧ r.1 < r.2)
theorem roots :
    bracket rad3 3 && bracket rad11 11 && bracket rad33 33 := by decide +kernel

def pt (z : Int) : Box := (z,z)
def plus (a b : Box) : Box := (a.1 + b.1,a.2 + b.2)
def neg (a : Box) : Box := (-a.2,-a.1)
def times (n : Nat) (a : Box) : Box := ((n:Int)*a.1,(n:Int)*a.2)
def sq (a : Box) : Box :=
  let lo := if a.1 ≤ 0 ∧ 0 ≤ a.2 then 0 else min (a.1^2) (a.2^2)
  (lo, max (a.1^2) (a.2^2))
def five := pt (5 * unitScale)
def six := pt (6 * unitScale)

def inside (p : Box × Box) : Bool :=
  let a := plus p.1 (pt (-290 * (whole / 250)))
  let b := plus p.2 (pt (149 * (whole / 250)))
  let x := sq (plus (times 35 a) (neg (times 12 b)))
  let y := sq (plus (times 12 a) (times 35 b))
  let l := plus x y
  let h := sq (plus (times 3 x) (neg y))
  let n := (37 * whole)^2
  let gap := sq (plus l (pt (-n)))
  decide (0 < l.1 ∧ l.2 < 4*n ∧
    4*n^3*y.2*h.2 < l.1^3*(4*n-l.2)*gap.1)

def pts : List (Box × Box) :=
  [(pt 0,pt 0), (times 6 rad3,six), (times 6 rad3,neg six),
   (times 12 rad3,pt 0),
   (plus (times 5 rad3) (neg rad11),plus rad33 five),
   (plus (times 5 rad3) rad11,plus rad33 (neg five)),
   (times 10 rad3,times 2 rad33)]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 900000 in
theorem sevenBoxes : pts.all inside = true := by decide +kernel
#print axioms roots
#print axioms sevenBoxes
end Spindle
