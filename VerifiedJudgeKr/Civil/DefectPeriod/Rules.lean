import VerifiedJudgeKr.Basic

/-!
# 매도인·수급인의 담보책임 기간: 민법 제570조~제575조·제580조~제582조·제667조~제672조, 상법 제69조 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/민법/`·`data/statutes/상법/`의
`index.tsv`와 `docs/sale573/rules.json`에 있다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 인도일, 하자를 안 날, 청구한 날 등.
2. **평가적 원시 술어**(`docs/sale573/rules.json`의 `evaluative` 목록): 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시하고
   출처 판결을 `docs/sale573/rules.json`의 `doctrines`에 적는다.

## 다루는 범위

* 담보책임이 있는지(하자인지, 수량을 지정한 매매인지)는 다루지 않는다. 그 책임을 물을 권리가 기간의 도과
  (민법 제573조·제575조 제3항·제582조·제670조·제671조)나 검사·통지의 해태(상법 제69조)로 막히는지만 본다.
* 집합건물법 제9조의 하자담보, 건설산업기본법 제28조·주택법령의 하자담보책임기간은 다루지 않는다.
* 소멸시효는 담보책임의 손해배상청구권에 제척기간과 나란히 적용된다는 점과 그 기산일만 다룬다(`Prescribed`).
  시효의 중단·정지·포기·원용은 다루지 않는다.
* 법정기간을 늘린 약정의 효력과, 약정이 따로 정한 기산점은 다루지 않는다.
* 1960. 1. 1. 전에 기간이 시작된 권리(의용민법)와 1963. 1. 1. 전의 상인 사이 매매(의용상법)는 다루지 않는다.
-/

namespace VJK.Civil.DefectPeriod

/-! ## 원자 사실의 어휘 -/

/-- 어떤 일이 일어난 때를 판결문이 말한 만큼만 적는 꼴. 정확한 날 `d`를 알면 둘 다 `some d`다(`onDay d`). -/
structure Span where
  /-- 이 날 전에는 그 일이 없었다고 법원이 인정했다. -/
  notBefore : Option Date
  /-- 늦어도 이 날에는 그 일이 있었다고 법원이 인정했다. -/
  by_ : Option Date
  deriving Repr, DecidableEq

/-- 아무 말이 없다. -/
def Span.none : Span := ⟨Option.none, Option.none⟩

/-- 법원이 그 날이라고 인정했다. -/
def onDay (d : Date) : Span := ⟨some d, some d⟩

/-- 권리자가 행사하는 권리의 근거(사실: 판결문이 적은 청구원인·계약관계). -/
inductive Basis
  /-- 산 권리 전부를 취득하지 못했거나 잃은 매매·경매(민법 제570조·제571조·제576조, 경매는 제578조). -/
  | wholeRight
  /-- 권리의 일부가 타인에게 속한 매매(민법 제572조). -/
  | partialRight
  /-- 수량 부족·일부 멸실(민법 제574조). -/
  | shortage
  /-- 지상권·전세권·유치권·대항력 있는 임대차 등의 제한이 있는 매매(민법 제575조). -/
  | encumbered
  /-- 매매 목적물의 하자(민법 제580조). -/
  | saleDefect
  /-- 종류매매 목적물의 하자(민법 제581조). -/
  | kindDefect
  /-- 도급(제작물공급계약 가운데 부대체물을 만들어 공급하는 것 포함)의 하자(민법 제667조·제668조). -/
  | work
  /-- 공사감리계약에 따른 책임. -/
  | supervision
  /-- 채무불이행(불완전이행) 책임. -/
  | breach
  deriving Repr, DecidableEq

/-- 도급한 일의 목적물(사실). -/
inductive WorkKind
  /-- 토지·건물 그 밖의 공작물(민법 제671조 제1항). -/
  | structure_
  /-- 그 밖의 것(기계, 포장지, 동산의 제작 등). -/
  | other
  deriving Repr, DecidableEq

/-- 공작물의 재료(사실). -/
inductive Material
  | stone | lime | brick | metal
  /-- 철근콘크리트. -/
  | concrete
  /-- 나무, 흙 등 위와 유사하다고 할 수 없는 것. -/
  | wood
  deriving Repr, DecidableEq

/-- 담보책임기간에 관한 약정의 내용(사실: 계약 조항이 적은 것). 기간은 달수로 적는다. -/
inductive Clause
  /-- 수급인·매도인의 담보책임기간을 그 달수로 정했다. -/
  | liability (months : Nat)
  /-- 그 달수 안에 **발생한** 하자를 보수한다고 정했다. -/
  | occurrence (months : Nat)
  /-- 하자이행보증증서의 제출 조건으로 그 달수를 적었다. -/
  | bond (months : Nat)
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 권리자(매수인·도급인)가 상대방(매도인·수급인)에게 담보책임을 묻는 한 묶음의 권리에 관한 것이다. -/
structure World where
  /-- 권리의 근거. 판결문에 없으면 `none`. -/
  basis : Option Basis
  -- 매매
  /-- 계약한 때. -/
  contracted : Span
  /-- 매수인이 계약 당시 권리의 흠·부족을 몰랐다(`some true`) / 알았다(`some false`). -/
  goodFaith : Option Bool
  /-- [평가][법리] 매수인이 권리의 흠·부족·제한 또는 목적물의 하자를 안 때. 이상한 현상만 안 것으로는 모자라고
  그것이 목적물의 하자 때문임을 알아야 한다(2003다20190). 제573조의 "확실하게 된 사실"은 `certain`이 따로 본다. -/
  knew : Span
  /-- [평가][법리] 매도인이 그 부분을 취득하여 이전할 수 없음이 확실하게 된 사실을 매수인이 안 때(89다카17676). -/
  certain : Span
  /-- 목적물의 그 하자가 발견된 때(사실). 매수인에게서 물건을 넘겨받은 사람이 발견한 것도 적는다. 매수인이 그것을 하자로 안 때인지는
  말하지 않는다(그것은 `knew`). -/
  discovered : Span := ⟨Option.none, Option.none⟩
  -- 도급
  /-- 일의 목적물. -/
  workKind : Option WorkKind
  /-- 공작물의 재료. -/
  material : Option Material
  /-- [평가] 재료가 석조·석회조·연와조·금속과 유사하다(민법 제671조 제1항 단서). `material`로 정해지지 않을 때만 쓴다. -/
  similarMaterial : Prop
  /-- 목적물을 인도받은 때(매매의 목적물이면 수령한 때). 도급이면 **완성된** 목적물의 인도만 적는다. 완성 전의 반입·설치·
  일부 인도는 적지 않고, 시운전·성능검사를 약정했으면 그 검사가 끝난 뒤의 인도만 적는다. -/
  delivered : Span
  /-- 목적물의 인도를 요하는 일인지. -/
  deliveryNeeded : Option Bool
  /-- 일이 끝난 때. 시운전·성능검사를 약정했으면 그 검사가 끝난 때다. -/
  finished : Span
  /-- 설치 뒤 시운전·성능검사까지 마쳐야 일이 끝나는 것으로 약정했다. -/
  trialAgreed : Option Bool
  /-- 그 시운전·성능검사를 마쳤다(`some true`) / 마치지 못했다(`some false`). -/
  trialDone : Option Bool
  /-- 공작물이 하자로 멸실·훼손된 때(민법 제671조 제2항). 판결문 전체에 멸실·훼손에 관한 표기가 없으면 `none`. -/
  destroyed : Option Span
  -- 권리 행사
  /-- 재판 외에서 하자(흠)를 들어 보수·감액·손해배상·해제·완전물급부 가운데 하나를 처음 요구한 때. 채권양도의 통지는 넣지 않는다. -/
  demanded : Span
  /-- 처음 재판상 청구한 때(소 제기, 반소, 항변의 제출). -/
  sued : Span
  -- 약정과 상계
  /-- 담보책임기간에 관한 약정. 판결문 전체에 그런 약정의 표기가 없으면 `none`. -/
  clause : Option Clause
  /-- 상대방이 하자를 알고 고지하지 않았다. -/
  concealed : Option Bool
  /-- [평가] 밖에서 쉽게(즉시) 발견할 수 없는 하자다. -/
  hidden : Option Bool
  /-- 약정한 기간이 지난 뒤에 하자로 인한 손해가 드러났다. -/
  lossAfterClause : Option Bool
  /-- [평가] 담보책임의 손해배상채권이 상대방의 채권과 상계할 수 있는 상태에 있게 된 때. -/
  offsettable : Span
  -- 상인 사이의 매매
  /-- [평가] 매도인이 상인이다(상법 제4조·제5조). -/
  sellerMerchant : Prop
  /-- [평가] 매수인이 상인이다. -/
  buyerMerchant : Prop
  /-- [평가] 수령한 때 지체 없이 검사하고, 하자·부족을 발견한 즉시 매도인에게 통지를 발송했다. -/
  promptNotice : Prop
  /-- 매수인이 하자·부족을 발견한 때. -/
  found : Span
  /-- [평가] (즉시 발견할 수 없는 하자를) 발견한 즉시 통지를 발송했다. -/
  noticeAtOnce : Prop
  /-- 수령한 때부터 6월 안에 하자를 발견하여 지체 없이 통지했는지. `some false`는 그 안에 발견한 일이 없거나,
  발견하고도 지체 없이 통지하지 않았다고 인정한 것이다. -/
  noticedIn6 : Option Bool
  /-- 매도인이 하자·부족을 알고 있었다(악의, 상법 제69조 제2항). -/
  sellerKnew : Option Bool
  /-- 계약 조항이 다음 둘을 모두 적었다: 하자로 판명되면 어떠한 경우라도 매도인이 대체·배상한다, 일정한 기간 품질을 보증한다. -/
  absoluteWarranty : Option Bool
  /-- 매도인이 회사다(사실). -/
  sellerCompany : Option Bool := Option.none
  /-- 매수인이 회사다(사실). -/
  buyerCompany : Option Bool := Option.none

/-! ## 기간 계산

민법 제157조(초일 불산입)·제159조·제160조(역에 의한 계산). 기산점 `d`의 다음 날부터 세고, 최후의 월에서
기산일에 해당하는 날의 **전날**이 말일이다. 해당일이 없으면 그 달의 말일이다(제160조 제3항).
오전 영시부터 시작하는 때(제157조 단서)와 연령 계산은 다루지 않는다. -/

def isLeap (y : Nat) : Bool := (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

def daysInMonth (y m : Nat) : Nat :=
  if m = 2 then (if isLeap y then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30 else 31

/-- 다음 날. -/
def nextDay (d : Date) : Date :=
  let y := d / 10000
  let m := d / 100 % 100
  if d % 100 < daysInMonth y m then d + 1
  else if m = 12 then (y + 1) * 10000 + 101
  else y * 10000 + (m + 1) * 100 + 1

/-- 달을 더한다. 날은 그대로 두므로 없는 날(예: 2월 31일)이 나올 수 있다. 그때도 `e < addMonths …`는
"그 달의 말일까지"라는 뜻이 되어 제160조 제3항과 맞는다. -/
def addMonths (d : Date) (n : Nat) : Date :=
  let k := (d / 10000) * 12 + (d / 100 % 100 - 1) + n
  k / 12 * 10000 + (k % 12 + 1) * 100 + d % 100

/-- 기산점 `d`부터 `n`월의 기간이 끝난 첫 날(이 날부터는 기간이 지났다). -/
def limit (d : Date) (n : Nat) : Date := addMonths (nextDay d) n

/-- 날짜의 일련번호(그레고리력). 날수 차이를 볼 때만 쓴다. -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- `e`가 기산점 `d`부터 `n`월 안이다. -/
def Within (d e : Date) (n : Nat) : Prop := e < limit d n

/-- `e`에는 기산점 `d`부터 `n`월이 지났다. 말일이 토요일·공휴일이면 기간은 그 다음 날에 끝나는데(민법 제161조)
판결문은 말일이 공휴일이었는지를 거의 적지 않는다. 그래서 말일부터 14일이 넘게 지난 것만 도과로 본다.
말일 뒤 14일 안의 행사는 이 규칙으로 도과도 준수도 나오지 않는다. -/
def Past (d e : Date) (n : Nat) : Prop := dayNum (limit d n) + 14 ≤ dayNum e

instance (d e : Date) (n : Nat) : Decidable (Within d e n) := inferInstanceAs (Decidable (_ < _))
instance (d e : Date) (n : Nat) : Decidable (Past d e n) := inferInstanceAs (Decidable (_ ≤ _))

/-! ## 기산점

* 제573조(제574조가 준용): 선의면 사실을 안 날, 악의면 계약한 날. 제574조는 부족·멸실을 몰랐던 매수인에게만
  권리를 주므로 악의의 갈래가 없다. [법리] "사실을 안 날"은 이전할 수 없음이 확실하게 된 사실을 안 날이다.
* 제575조 제3항·제582조: 그 사실을 안 날.
* 제670조·제671조 제1항: 인도를 받은 날(인도를 요하지 않으면 일이 끝난 날). -/

/-- 기산점이 늦어도 `d`다. -/
def StartBy (w : World) (d : Date) : Prop :=
  (w.basis = some .partialRight ∧
    ((w.goodFaith = some true ∧ w.certain.by_ = some d) ∨ (w.goodFaith = some false ∧ w.contracted.by_ = some d))) ∨
  (w.basis = some .shortage ∧ w.goodFaith = some true ∧ w.certain.by_ = some d) ∨
  ((w.basis = some .encumbered ∨ w.basis = some .saleDefect ∨ w.basis = some .kindDefect) ∧ w.knew.by_ = some d) ∨
  (w.basis = some .work ∧ (w.delivered.by_ = some d ∨ (w.deliveryNeeded = some false ∧ w.finished.by_ = some d)))

/-- 기산점이 `d` 전에는 오지 않았다. 매매 목적물의 하자는 발견되기 전에 매수인이 알 수 없으므로, 그 하자가 발견된 날 전에는 제582조의
"그 사실을 안 날"이 오지 않는다. 도급에서 완성된 목적물의 인도는 일의 완성보다 이를 수 없으므로, 인도를 요하는지
모르더라도 일이 끝난 날 전에는 기산점이 오지 않는다(`StartBy`에는 이런 추론을 쓰지 않는다). -/
def StartFrom (w : World) (d : Date) : Prop :=
  (w.basis = some .partialRight ∧
    ((w.goodFaith = some true ∧ w.certain.notBefore = some d) ∨
     (w.goodFaith = some false ∧ w.contracted.notBefore = some d))) ∨
  (w.basis = some .shortage ∧ w.goodFaith = some true ∧ w.certain.notBefore = some d) ∨
  ((w.basis = some .encumbered ∨ w.basis = some .saleDefect ∨ w.basis = some .kindDefect) ∧
    w.knew.notBefore = some d) ∨
  (w.basis = some .work ∧
    (w.delivered.notBefore = some d ∨ w.finished.notBefore = some d)) ∨
  ((w.basis = some .saleDefect ∨ w.basis = some .kindDefect) ∧ w.discovered.notBefore = some d)

/-- [법리 trial_run] 시운전·성능검사를 마쳐야 일이 끝나는 기계 제작·설치 도급에서 그 검사를 마치지 못했으면
제670조의 기간은 진행하지 않는다(93다60632). -/
def NotStarted (w : World) : Prop :=
  w.basis = some .work ∧ w.workKind = some .other ∧ w.trialAgreed = some true ∧ w.trialDone = some false

/-! ## 기간의 길이 -/

/-- 제671조 제1항 단서의 재료다. [법리 concrete] 철근콘크리트 건물도 여기에 든다(79다1336, 2011다46036). -/
def Durable (w : World) : Prop :=
  (∃ m, w.material = some m ∧ m ≠ .wood) ∨ (w.material = none ∧ w.similarMaterial)

/-- 법정기간이 `n`월을 넘지 않는다(제573조~제575조, 제582조, 제670조, 제671조 제1항). -/
def AtMost (w : World) (n : Nat) : Prop :=
  ((w.basis = some .partialRight ∨ w.basis = some .shortage ∨ w.basis = some .encumbered) ∧ 12 ≤ n) ∨
  ((w.basis = some .saleDefect ∨ w.basis = some .kindDefect) ∧ 6 ≤ n) ∨
  (w.basis = some .work ∧
    ((w.workKind = some .other ∧ 12 ≤ n) ∨
     (w.workKind = some .structure_ ∧ (120 ≤ n ∨ (w.material = some .wood ∧ 60 ≤ n)))))

/-- 법정기간이 `n`월 이상이다(제573조~제575조, 제582조, 제670조). [법리 structure_special] 공작물의 수급인에게는 제670조의 1년이 아니라
제671조 제1항의 5년·10년이 적용된다(87다카2083, 96다44242). 재료를 모르는 공작물은 5년까지만 말할 수 있다. -/
def AtLeast (w : World) (n : Nat) : Prop :=
  ((w.basis = some .partialRight ∨ w.basis = some .shortage ∨ w.basis = some .encumbered) ∧ n ≤ 12) ∨
  ((w.basis = some .saleDefect ∨ w.basis = some .kindDefect) ∧ n ≤ 6) ∨
  (w.basis = some .work ∧
    (n ≤ 12 ∨ (w.workKind = some .structure_ ∧ (n ≤ 60 ∨ (Durable w ∧ n ≤ 120)))))

/-- 이 권리에는 제573조·제575조 제3항·제582조·제670조·제671조의 기간이 없다.
* 산 권리 전부를 취득하지 못했거나 잃은 때의 권리(제570조·제571조·제576조·제578조)에는 기간을 정한 조문이 없다. 제573조는 "전조의 권리",
  곧 일부가 타인에게 속한 때(제572조)만, 제575조 제3항은 같은 조의 권리만 말한다.
* 채무불이행 책임과 감리계약의 책임은 이 조문들의 권리가 아니다. 제670조 제1항은 "전3조의 규정에 의한" 수급인의 담보책임만 말하고,
  [법리 supervision_not_work] 감리계약은 도급이 아니라 위임의 성격을 갖는다(2000다40001, 2000다19342). -/
def NoPeriod (w : World) : Prop :=
  w.basis = some .wholeRight ∨ w.basis = some .breach ∨ w.basis = some .supervision

/-! ## 권리 행사와 도과

[법리] 이 기간은 재판상 또는 재판 외의 권리행사기간이고 출소기간이 아니다(84다카2344, 88다카31866, 2003다20190).
[법리] 하자의 보수를 요구했으면 그에 갈음하는 손해배상청구권의 기간도 지킨 것이다(90가합21137).
그래서 재판 외의 요구(`demanded`)와 재판상 청구(`sued`)를 똑같이 본다. -/

/-- 늦어도 `e`에는 권리를 행사했다. 재판 외의 요구와 재판상 청구를 똑같이 본다([법리 extrajudicial] 매도인의 담보책임 84다카2344·2003다20190,
[법리 extrajudicial_work] 수급인의 담보책임 88다카31866·2000다15371). [법리 repair_keeps_damages] 보수를 요구했으면 그에 갈음하는
손해배상청구권의 기간도 지킨 것이다(90가합21137). -/
def ExercisedBy (w : World) (e : Date) : Prop := w.demanded.by_ = some e ∨ w.sued.by_ = some e

/-- `e` 전에는 재판상으로도 재판 외에서도 행사하지 않았다. `e`는 두 날 가운데 이른 날이다(달력에 없는 수가
증인으로 들어오지 않도록 판결문이 적은 날로만 둔다). -/
def NotExercisedBefore (w : World) (e : Date) : Prop :=
  ∃ a b, w.demanded.notBefore = some a ∧ w.sued.notBefore = some b ∧ e ≤ a ∧ e ≤ b ∧ (e = a ∨ e = b)

/-- 제671조 제2항의 멸실·훼손이 문제되지 않는다(도급이 아니거나, 공작물이 아니거나, 판결문에 그런 표기가 없다). -/
def NoRuin (w : World) : Prop := w.basis = some .work → w.workKind = some .other ∨ w.destroyed = none

/-- 법정기간 안에 권리를 행사했다. 공작물이 멸실·훼손된 사건은 `TimelyRuin`이 본다.
약정으로 줄인 기간(`ClauseLapsed`)이나 상법 제69조(`Cut`)로 막히지 않는다는 것까지 말하지는 않는다. -/
def Timely (w : World) : Prop :=
  NoRuin w ∧ ∃ s e n, StartFrom w s ∧ 19600101 ≤ s ∧ ExercisedBy w e ∧ AtLeast w n ∧ Within s e n

/-- 제671조 제2항: 공작물이 하자로 멸실·훼손된 날부터 1년 안에 행사하지 않았다. -/
def LapsedDestroyed (w : World) : Prop :=
  w.basis = some .work ∧ w.workKind = some .structure_ ∧
  ∃ r s e, w.destroyed = some r ∧ r.by_ = some s ∧ 19600101 ≤ s ∧ NotExercisedBefore w e ∧ Past s e 12

/-- 제671조 제2항: 담보책임기간 안에 멸실·훼손되었고 그 날부터 1년 안에 행사했다. 이때 5년·10년은 다시 묻지 않는다. -/
def TimelyRuin (w : World) : Prop :=
  w.basis = some .work ∧ w.workKind = some .structure_ ∧
  ∃ r s u e d n, w.destroyed = some r ∧ r.notBefore = some s ∧ r.by_ = some u ∧ ExercisedBy w e ∧ Within s e 12 ∧
    StartFrom w d ∧ 19600101 ≤ d ∧ AtLeast w n ∧ Within d u n

/-- 법정기간만으로 도과를 말할 수 있다: 멸실·훼손이 문제되지 않고, 마치지 않은 시운전 약정이 없으며,
법정기간(`n`월)보다 긴 담보책임기간의 약정이 없다. 약정이 판결문에 없으면 `clause = none`을 전제로 적어야 한다. -/
def OnlyLegal (w : World) (n : Nat) : Prop :=
  NoRuin w ∧ (w.basis = some .work → w.trialAgreed = none ∨ w.trialDone = some true) ∧
  (w.clause = none ∨ ∃ c, w.clause = some c ∧ ∀ m, c = .liability m → m ≤ n)

/-- 법정기간이 지나도록 행사하지 않아 권리가 소멸했다. 법정기간을 늘린 약정의 효력은 다루지 않으므로 그런 약정이 있으면
끌어내지 않는다. -/
def Lapsed (w : World) : Prop :=
  (∃ s e n, StartBy w s ∧ 19600101 ≤ s ∧ NotExercisedBefore w e ∧ AtMost w n ∧ Past s e n ∧ OnlyLegal w n) ∨
    LapsedDestroyed w

/-! ## 약정 기간 -/

/-- 제672조와 [법리] 그 유추(99다19032): 상대방이 하자를 알고 고지하지 않았고, 하자가 밖에서 쉽게 발견할 수 없으며
손해가 약정 기간 뒤에 드러났으면, 기간을 줄인 약정으로 책임을 면하지 못한다. -/
def ClauseBarred (w : World) : Prop :=
  w.concealed = some true ∧ w.hidden = some true ∧ w.lossAfterClause = some true

/-- 약정한 담보책임기간이 지나 책임을 묻지 못한다. [법리 clause_occurrence] 하자의 발생기간을 정한 조항(87다카2083)과
[법리 clause_bond] 보증증서의 조건을 적은 조항(96다4442)은 권리행사기간을 줄이지 않는다.
상대방이 하자를 알고 숨기지 않았다는 인정이 있어야 한다(없으면 어느 쪽도 끌어내지 않는다). -/
def ClauseLapsed (w : World) : Prop :=
  ∃ n s e, w.clause = some (.liability n) ∧ StartBy w s ∧ NotExercisedBefore w e ∧ Past s e n ∧
    w.concealed = some false

/-! ## 상계 -/

/-- [법리] 기간이 지난 담보책임의 손해배상채권도 기간이 지나기 전에 상대방의 채권과 상계할 수 있었으면
제495조를 유추하여 상계할 수 있다(2018다255648, 88나2298). 약정기간의 도과와 상법 제69조의 실권은 보지 않는다. -/
def SetOffOk (w : World) : Prop :=
  ∃ s o n, StartFrom w s ∧ w.offsettable.by_ = some o ∧ AtLeast w n ∧ Within s o n

/-! ## 소멸시효와의 관계 -/

/-- [법리 prescription_parallel] 매도인의 하자담보책임의 손해배상청구권에는 제척기간과 따로 민법 제162조 제1항의 10년 시효가 적용되고,
특별한 사정이 없으면 목적물을 인도받은 때부터 진행한다(2011다10266, 2017다265389). 두 판결 모두 특정물의 매매라 종류매매(제581조)는 넣지
않았다. 해제권·보수청구권에는 쓰지 않는다.
수급인의 책임에도 시효가 적용되나(2011다56491) 기산점을 그 판결이 말하지 않아 옮기지 않았다.
재판 외의 요구는 제척기간을 지키지만 시효에는 최고일 뿐이어서 6월 안에 소를 내야 중단의 효력이 있다(민법 제174조).
그래서 소 제기가 10년에서 6월이 더 지난 뒤면 재판 외 요구가 있었는지 묻지 않고, 그 전이면 재판 외 요구도 없어야 한다.
승인·압류 등 다른 중단 사유와 정지는 보지 않는다. -/
def Prescribed (w : World) : Prop :=
  w.basis = some .saleDefect ∧
  ∃ s, w.delivered.by_ = some s ∧ 19600101 ≤ s ∧
    ((∃ e, w.sued.notBefore = some e ∧ Past s e 126) ∨ (∃ e, NotExercisedBefore w e ∧ Past s e 120))

/-! ## 상인 사이의 매매: 상법 제69조 -/

/-- 매도인이 상인이다. 회사는 상행위를 하지 않아도 상인으로 본다(상법 제5조 제2항). -/
def SellerTrader (w : World) : Prop := w.sellerMerchant ∨ w.sellerCompany = some true

/-- 매수인이 상인이다(상법 제5조 제2항). -/
def BuyerTrader (w : World) : Prop := w.buyerMerchant ∨ w.buyerCompany = some true

/-- 상법 제69조 제1항의 적용 대상이다: 당사자가 모두 상인인 매매에서 하자·수량부족의 담보책임을 묻는 것.
* [법리] 매수인만 상인인 매매에는 적용되지 않는다(93다7174).
* [법리] 부대체물의 제작물공급은 도급의 성격이 강해 적용되지 않는다(86다카2446). 그런 계약은 `basis = work`다.
* 상법 시행(1963. 1. 1.) 뒤의 매매여야 한다. 계약이나 수령의 날이 판결문에 없으면 끌어내지 않는다.
* [법리 breach_outside69] 불완전이행 책임에는 적용되지 않는다(2013다522). -/
def MerchantSale (w : World) : Prop :=
  SellerTrader w ∧ BuyerTrader w ∧
  (w.basis = some .saleDefect ∨ w.basis = some .kindDefect ∨ w.basis = some .shortage) ∧
  ∃ d, (w.contracted.notBefore = some d ∨ w.delivered.notBefore = some d) ∧ 19630101 ≤ d

/-- 검사·통지를 제대로 하지 않았다.
* 바로 발견할 수 있는 하자: 지체 없는 검사와 즉시 통지가 없었다.
* 수령 후 6월 안에 발견하여 통지한 일이 없다. [법리 six_months_absolute] 6월 안에 발견할 수 없었던 하자라도 같다(98다1584).
* 즉시 발견할 수 없는 하자를 6월 뒤에 발견했거나, 발견하고 즉시 통지하지 않았다. -/
def NoticeFailed (w : World) : Prop :=
  (w.hidden = some false ∧ ¬ w.promptNotice) ∨
  w.noticedIn6 = some false ∨
  (w.hidden = some true ∧ ((∃ r f, w.delivered.by_ = some r ∧ w.found.notBefore = some f ∧ Past r f 6) ∨
    (¬ w.promptNotice ∧ ¬ w.noticeAtOnce)))

/-- 상법 제69조 제1항 본문의 실권 요건을 갖췄다. 제외 사유(`Exempt69`)가 없다는 것까지 말하지는 않는다. -/
def Cut (w : World) : Prop := MerchantSale w ∧ NoticeFailed w

/-- 상법 제69조 제1항이 막지 않는 사유: 매도인의 악의(제2항), 달리 정한 약정.
[법리 art69_optional] 제69조 제1항은 임의규정이라 약정으로 달리 정할 수 있고, 어떠한 경우라도 배상한다는 조항과 품질보증 조항이 함께 있으면
검사·통지를 하지 않아도 책임을 묻기로 한 것이다(2008다3671). -/
def Exempt69 (w : World) : Prop := w.sellerKnew = some true ∨ w.absoluteWarranty = some true

/-- 검사·통지 의무를 다했다. 지체 없이 검사했어도 숨은 하자를 6월 안에 발견하지 못했으면 다한 것이 아니다(98다1584). -/
def NoticeKept (w : World) : Prop :=
  (w.hidden = some false ∧ w.promptNotice) ∨
  (w.hidden = some true ∧ w.noticedIn6 = some true ∧ w.noticeAtOnce) ∨
  (w.hidden = some true ∧ w.noticeAtOnce ∧ ∃ r f, w.delivered.notBefore = some r ∧ w.found.by_ = some f ∧ Within r f 6)

/-! ## 규칙에 관한 일반 정리 -/

/-- 매매 등 도급이 아닌 권리에는 멸실·훼손의 특칙이 없다. -/
theorem noRuin_of_basis (w : World) (h : w.basis ≠ some .work) : NoRuin w := fun hb => absurd hb h

/-- 시운전을 마치지 못했으면 법정기간의 도과가 나오지 않는다. -/
theorem not_lapsed_of_notStarted (w : World) (h : NotStarted w) : ¬ Lapsed w := by
  obtain ⟨hb, hk, ha, hd⟩ := h
  rintro (⟨s, e, n, _, _, _, _, _, _, ht, _⟩ | ⟨_, hs, _⟩)
  · rcases ht hb with h | h
    · simp [ha] at h
    · simp [hd] at h
  · simp [hk] at hs

/-- 기간 규정이 없는 권리는 기간의 도과로 소멸하지 않는다. -/
theorem not_lapsed_of_noPeriod (w : World) (h : NoPeriod w) : ¬ Lapsed w := by
  rintro (⟨s, e, n, _, _, _, hn, _, _⟩ | ⟨hb, _⟩)
  · rcases h with h | h | h <;> simp [AtMost, h] at hn
  · rcases h with h | h | h <;> simp [h] at hb

/-- 도급·채무불이행 등 매매의 하자담보가 아닌 책임에는 상법 제69조가 적용되지 않는다. -/
theorem not_cut_of_basis (w : World) (h : w.basis = some .work ∨ w.basis = some .breach) : ¬ Cut w := by
  rintro ⟨⟨_, _, hb, _⟩, _⟩
  rcases h with h | h <;> simp [h] at hb

/-- 한쪽이라도 상인이 아니면 상법 제69조가 적용되지 않는다. -/
theorem not_cut_of_not_merchant (w : World) (h : ¬ SellerTrader w ∨ ¬ BuyerTrader w) : ¬ Cut w :=
  fun c => h.elim (· c.1.1) (· c.1.2.1)

/-- 토지·건물 등 공작물의 담보책임기간은 5년보다 짧지 않다(제670조의 1년이 아니다). -/
theorem atLeast60_of_structure (w : World) (hb : w.basis = some .work) (hk : w.workKind = some .structure_) :
    AtLeast w 60 := Or.inr (Or.inr ⟨hb, Or.inr ⟨hk, Or.inl (Nat.le_refl _)⟩⟩)

/-- 제671조 제1항 단서의 공작물은 10년이다. -/
theorem atLeast120_of_durable (w : World) (hb : w.basis = some .work) (hk : w.workKind = some .structure_)
    (hd : Durable w) : AtLeast w 120 := Or.inr (Or.inr ⟨hb, Or.inr ⟨hk, Or.inr ⟨hd, Nat.le_refl _⟩⟩⟩)

/-- 행사기간을 정한 약정이 아니면 약정 기간의 도과로 책임을 면하지 못한다. -/
theorem not_clauseLapsed_of_clause (w : World) (c : Clause) (hc : w.clause = some c)
    (h : ∀ n, c ≠ .liability n) : ¬ ClauseLapsed w := by
  rintro ⟨n, _, _, hn, _⟩
  rw [hc] at hn
  exact h n (Option.some.inj hn)

/-- 하자를 알고 숨긴 상대방은 약정 기간의 도과를 내세우지 못한다. -/
theorem not_clauseLapsed_of_barred (w : World) (h : ClauseBarred w) : ¬ ClauseLapsed w := by
  rintro ⟨_, _, _, _, _, _, _, hc⟩
  simp [h.1] at hc

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  basis := none
  contracted := .none
  goodFaith := none
  knew := .none
  certain := .none
  workKind := none
  material := none
  similarMaterial := False
  delivered := .none
  deliveryNeeded := none
  finished := .none
  trialAgreed := none
  trialDone := none
  destroyed := none
  demanded := .none
  sued := .none
  clause := none
  concealed := none
  hidden := none
  lossAfterClause := none
  offsettable := .none
  sellerMerchant := False
  buyerMerchant := False
  promptNotice := False
  found := .none
  noticeAtOnce := False
  noticedIn6 := none
  sellerKnew := none
  absoluteWarranty := none

/-! ## 기간 계산의 시험 (경계와 반례) -/

/-- 2020. 1. 10.에 알았으면 6월의 말일은 7. 10.이다. -/
example : Within 20200110 20200710 6 ∧ ¬ Within 20200110 20200711 6 := by decide
/-- 월말: 2020. 8. 30.에 알았으면 기산일은 8. 31.이고, 2월에 31일이 없으므로 말일은 2021. 2. 28.이다. -/
example : Within 20200830 20210228 6 ∧ ¬ Within 20200830 20210301 6 := by decide
/-- 2020. 8. 31.에 알았으면 기산일은 9. 1.이고 말일은 2021. 2. 28.이다. -/
example : Within 20200831 20210228 6 ∧ ¬ Within 20200831 20210301 6 := by decide
/-- 윤일: 2019. 2. 28.부터 1년의 말일은 2020. 2. 29.이다(기산일 3. 1.의 전날). -/
example : Within 20190228 20200229 12 ∧ ¬ Within 20190228 20200301 12 := by decide
/-- 해를 넘김: 2019. 12. 31. 인도면 5년의 말일은 2024. 12. 31., 10년의 말일은 2029. 12. 31.이다. -/
example : Within 20191231 20241231 60 ∧ ¬ Within 20191231 20250101 60 ∧ Within 20191231 20291231 120 := by decide
/-- 말일 직후는 공휴일 연장 때문에 도과로 단정하지 않는다. -/
example : ¬ Past 20200110 20200711 6 ∧ ¬ Past 20200110 20200724 6 ∧ Past 20200110 20200725 6 := by decide

/-- 반례: 목적물을 인도받고 1년이 넘게 지나 처음 행사했다는 것만으로는 매매의 하자담보에서 도과가 나오지 않는다
(하자를 안 날이 없다). -/
example : ¬ Lapsed { World.base with
    basis := some .saleDefect, delivered := onDay 20100101, demanded := onDay 20120101, sued := onDay 20120101 } := by
  rintro (⟨s, e, n, hs, _⟩ | ⟨hb, _⟩)
  · simp [StartBy, World.base, Span.none] at hs
  · simp at hb

/-- 두 회사의 매매라는 사실에서 상인 사이의 매매가 나온다. 한쪽이 회사인지 모르면 나오지 않는다. -/
example : MerchantSale { World.base with
    basis := some .saleDefect, contracted := onDay 20020215, sellerCompany := some true, buyerCompany := some true } :=
  ⟨Or.inr rfl, Or.inr rfl, Or.inl rfl, 20020215, Or.inl rfl, by decide⟩
example : ¬ MerchantSale { World.base with
    basis := some .saleDefect, contracted := onDay 20020215, sellerCompany := some true } := by
  rintro ⟨_, h | h, _⟩
  · exact h
  · simp [World.base] at h

/-- 하자가 발견된 날만으로는 기간이 지났다고 하지 않는다(매수인이 하자로 안 날이 아니다). -/
example : ¬ Lapsed { World.base with
    basis := some .saleDefect, discovered := onDay 20100101, demanded := onDay 20120101, sued := onDay 20120101 } := by
  rintro (⟨s, e, n, hs, _⟩ | ⟨hb, _⟩)
  · simp [StartBy, World.base, Span.none] at hs
  · simp at hb

/-- 반례: 달력에 없는 수(5월 99일)를 "행사하지 않은 날"의 증인으로 쓰지 못한다. -/
example : ¬ NotExercisedBefore { World.base with
    demanded := onDay 20200601, sued := onDay 20200601 } 20200599 ∧ ¬ Past 20200110 20200601 6 := by
  refine ⟨?_, by decide⟩
  rintro ⟨a, b, ha, hb, _, _, he⟩
  simp [onDay] at ha hb
  subst ha hb
  exact absurd he (by decide)

/-- 반례: 5년이 지났어도 멸실된 날부터 1년 안에 행사했으면 도과가 아니라 준수다(목조, 제671조 제2항). -/
example : let w := { World.base with
    basis := some .work, workKind := some .structure_, material := some .wood, delivered := onDay 20100101,
    destroyed := some (onDay 20141201), demanded := onDay 20150601, sued := onDay 20150601 }
    TimelyRuin w ∧ ¬ Timely w := by
  refine ⟨⟨rfl, rfl, onDay 20141201, 20141201, 20141201, 20150601, 20100101, 60, rfl, rfl, rfl, Or.inl rfl, by decide,
    ?_, by decide, ?_, by decide⟩, ?_⟩
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩)))
  · exact atLeast60_of_structure _ rfl rfl
  · rintro ⟨h, _⟩
    simp [NoRuin] at h

/-- 반례: 소를 늦게 냈어도 재판 외의 요구에 관한 인정이 없으면 도과가 나오지 않는다. -/
example : ¬ Lapsed { World.base with
    basis := some .saleDefect, knew := onDay 20100101, sued := onDay 20120101 } := by
  rintro (⟨s, e, n, _, _, ⟨a, b, ha, _⟩, _⟩ | ⟨hb, _⟩)
  · simp [World.base, Span.none] at ha
  · simp at hb

/-- 반례: 매도인의 악의·약정에 관한 말이 없으면 `Exempt69`도 그 부정도 전제 없이 나오지 않는다. -/
example : ∃ w w' : World, w.sellerKnew = none ∧ ¬ Exempt69 w ∧ w'.absoluteWarranty = none ∧ Exempt69 w' :=
  ⟨World.base, { World.base with sellerKnew := some true }, rfl, by simp [Exempt69, World.base], rfl, Or.inl rfl⟩

end VJK.Civil.DefectPeriod
