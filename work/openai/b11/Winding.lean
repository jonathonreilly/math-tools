import Init

/- Independent check of the bracket signs of paper 371, Appendix A.3.
   The computation evaluates the two columns at the actual arguments.
   It never forms the polynomial coefficients or their convolution. -/
namespace Winding

abbrev G := Int × Int
abbrev Column := G × G
def add (x y : G) : G := (x.1+y.1,x.2+y.2)
def sub (x y : G) : G := (x.1-y.1,x.2-y.2)
def mul (x y : G) : G := (x.1*y.1-x.2*y.2,x.1*y.2+x.2*y.1)
def plus (x y : Column) : Column := (add x.1 y.1,add x.2 y.2)
def initial : Column := ((0,0),(1,0))
def indices : List Int := [7,6,5,4,3,2,1,0]
def H : Int := 100000000

-- u and v are the real and imaginary parts of 100 X. The sign h
-- conjugates coefficients only, leaving X unchanged.
def step (l h u v : Int) (z : Column) (n : Int) : Column :=
  let t := (1000000*u-3125000+50000000*l+H*n,1000000*v-h*33477607)
  let w := add z.1 z.2
  (sub (mul (sub t (H*(l+5),0)) z.1) (mul (0,h*270506819) w),mul t w)

def col (l h u v : Int) := indices.foldl (step l h u v) initial
def det (z w : Column) := sub (mul z.1 w.2) (mul w.1 z.2)
def imProduct (a b : G) := a.2*b.1-a.1*b.2

-- At X = i q/100 the determinant is 2i P(X).
def axis (l q : Int) : G :=
  let d := det (col l 1 0 q) (col l (-1) 0 q)
  (d.2,-d.1)

-- At real X use P(X) and P(-X) to obtain signs at negative w.
def realValue (l u : Int) :=
  let z := col l 1 u 0
  imProduct z.1 z.2
def negative (l q : Int) : G :=
  let p := realValue l q
  let m := realValue l (-q)
  (p+m,p-m)

-- Differentiate at zero. The bottom coordinate is t*(x+y).
def jetStep (l : Int) (s : Column × Column) (n : Int) : Column × Column :=
  let z := s.1
  let f := step l 1 0 0
  (f z n,plus (f s.2 n) (mul (H,0) z.1,mul (H,0) (add z.1 z.2)))
def origin (l : Int) : G :=
  let s := indices.foldl (jetStep l) (initial,((0,0),(0,0)))
  let z := s.1
  let d := s.2
  (imProduct z.1 z.2,imProduct d.1 z.2 + imProduct z.1 d.2)

def quadrant (n : Nat) (p : G) : Bool :=
  match n % 4 with
  | 0 => decide (0 < p.1 ∧ 0 < p.2)
  | 1 => decide (p.1 < 0 ∧ 0 < p.2)
  | 2 => decide (p.1 < 0 ∧ p.2 < 0)
  | _ => decide (0 < p.1 ∧ p.2 < 0)

def sweep (l : Int) (n : Nat) (qs : List Int) : Bool :=
  quadrant n (origin l) &&
    qs.zipIdx.all (fun e => quadrant (n+1+e.2) (axis l e.1))
def below (l : Int) := quadrant 0 (negative l 50) && quadrant 2 (negative l 200)

set_option maxRecDepth 4096
set_option maxHeartbeats 3000000
theorem degree0 :
    (sweep 0 1 [45,90,145,220,315,450,635,920,1780,3100,7500] && below 0) = true := by
  decide +kernel
#print axioms degree0

theorem degree1 :
    (sweep 1 0 [30,68,116,173,250,350,485,680,1005,1880,3210,7500] && below 1) = true := by
  decide +kernel
#print axioms degree1

theorem degree2 :
    sweep 2 2 [51,78,94,121,165,218,278,369,490,720,1080,1930,3340,7500] = true := by
  decide +kernel
#print axioms degree2

theorem degree3 :
    sweep 3 2 [57,95,122,157,205,265,333,431,559,784,1148,2020,3521,7500] = true := by
  decide +kernel
#print axioms degree3
end Winding
