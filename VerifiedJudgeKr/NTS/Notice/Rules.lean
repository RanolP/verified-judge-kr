import VerifiedJudgeKr.Basic

/-!
# 납세고지의 방식과 하자: 어휘와 규칙

구 국세징수법 제9조(1975-01-01 ~ 2020-12-31), 현행 국세징수법 제6조, 개별 세법의 고지 규정.
조문 원문은 싣지 않고 참조만 한다. `[법리]`는 판결이 일반 법리로 말한 것이고 `rules.json`의 `doctrines`에 출처가 있다.

설계 원칙:

* `World`의 값은 모두 원자 사실이다(무엇이 고지서에 적혔고 빠졌는가, 누구에게 언제 보냈는가). 평가적 술어 필드는 없다.
* `[]`·`none`·`false`는 "판결에서 옮기지 않았다"는 뜻이지 "없다"는 뜻이 아니다. 그래서 결론은 있음(`∈`, `= some`, `= true`)에서만 끌어낸다.
* 치유(`PriorCured`)는 본문 요건(`Defective`)과 따로 둔다. 치유가 다투어지지 않은 위법 판결은 `Defective`까지만 증명한다.
-/

namespace VJK.NTS.Notice

/-- 세목. `local`은 지방세. -/
inductive Tax where
  | corporate | income | inheritance | gift | agricultural | local | commodity
  deriving DecidableEq, Repr

/-- 납세고지서(첨부 서류 포함)에 적거나 붙이는 사항. -/
inductive Item where
  | year         -- 과세연도·과세기간
  | taxKind      -- 세목
  | amount       -- 세액
  | basis        -- 세액의 산출근거
  | base         -- 과세표준
  | rate         -- 세율
  | dueDate      -- 납부기한
  | place        -- 납부장소
  | statement    -- 과세표준과 세액의 계산명세(서)
  | perPerson    -- 상속인별로 나눈 세액
  | separation   -- 과세처분(세목·과세단위·가산세 종류)별 구분
  | aggregation  -- 자산합산대상가족별 자산소득의 내용·연대 세액 부기
  | auditorNote  -- 지방국세청장이 조사·결정했다는 뜻의 부기
  deriving DecidableEq, Repr

/-- 고지서 밖의 서면 종류. -/
inductive DocKind where
  | preNotice         -- 과세예고통지서(지방세 과세예고문 포함)
  | auditResult       -- 세무조사결과통지서
  | predecision       -- 결정전통지서
  deriving DecidableEq, Repr

/-- 과세처분에 앞서 납세의무자에게 보낸 서면과, 거기에 적힌 사항. -/
structure Doc where
  kind : DocKind
  has : List Item

/-- 상속세 통지를 1인에게 해도 되는 자(구 상속세법 시행령 제19조 제2항 각 호). -/
inductive RepRole where
  | filer           -- 상속세 신고서를 제출한 자
  | representative  -- 국세기본법 시행령 제12조의 대표자
  | headSuccessor   -- 호주상속인
  deriving DecidableEq, Repr

structure World where
  -- 세목과 시점
  tax : Option Tax
  noticeDate : Option Date
  lawBefore : Option Nat          -- 판결이 "법률 제N호로 (전문) 개정되기 전의 것"이라 한 N (구 상속세법)
  -- 고지서
  written : List Item             -- 고지서·첨부서류에 적혀 있다고 인정된 사항
  missing : List Item             -- 빠졌다고 인정된 사항
  -- 요건을 일으키는 사실
  coHeirs : Bool                  -- 상속인이 2인 이상(공동상속)
  succeeded : Bool                -- 피상속인의 소득세를 상속인에게 부과
  combined : Option Nat           -- 한 고지서에 함께 고지한 과세처분(세목·과세단위·가산세 종류)의 수
  aggregated : Bool               -- 자산합산대상가족의 자산소득을 주된 소득자에게 합산
  -- 첨부·사전 서면·추완
  heirListAttached : Bool         -- 상속인별 고지세액 명세서가 첨부됨
  priorDocs : List Doc            -- 과세처분에 앞서 보낸 서면
  priorLacks : List Item          -- 사전에 보낸 서면에도 적혀 있지 않다고 인정된 사항
  -- 보완 통지의 기한("상당한 기간")을 정하는 규칙은 없다. 사실만 옮긴다.
  suppliedDuringSuit : Bool       -- 빠진 사항을 소송 계속 중에야 보완 통지
  -- 송달 상대방
  servedRep : Option RepRole      -- 고지서를 받은 1인의 지위
  -- 증액경정과 당초 처분
  expiry : Option Date            -- 부과제척기간 만료일
  increaseDate : Option Date      -- 당초 처분 뒤의 증액경정처분일
  originalDate : Option Date      -- 당초 처분일
  defectInOriginal : Bool         -- 당초 처분의 고지에 하자가 있음
  isIncrease : Bool               -- 다투는 처분이 그 당초 처분의 증액경정처분

def World.base : World :=
  { tax := none, noticeDate := none, lawBefore := none, written := [], missing := [], coHeirs := false,
    succeeded := false, combined := none, aggregated := false, heirListAttached := false, priorDocs := [],
    priorLacks := [], suppliedDuringSuit := false, servedRep := none, originalDate := none, expiry := none, increaseDate := none,
    defectInOriginal := false, isIncrease := false }

/-! ## 기재사항 -/

/-- 구 국세징수법 제9조 제1항(1975-01-01 ~ 2020-12-31), 현행 국세징수법 제6조 제1항이 공통으로 정한 사항.
지방세법 시행령 제8조(1982-01-01 시행본)의 고지서 기재사항도 이 목록에 든다.
지방세의 과세표준·세율 기재는 시행 시기를 확인하지 못해 규칙에 넣지 않았다.
고지일을 따지지 않는다(1975-01-01 전 고지분은 이 규칙의 범위 밖). -/
def coreItems : List Item := [.year, .taxKind, .amount, .basis, .dueDate, .place]

/-- 구 상속세법 시행령 제19조·제42조(계산명세서 첨부)가 적용되던 시기:
개정 시행령 1983-01-01 시행분부터 1996-12-30 법률 제5193호 전문개정(1997-01-01 시행) 전까지.
판결에 고지일이 없으면 판결이 구법으로 적은 표기로 정한다(이때 시작일은 확인하지 않는다). -/
def OldInheritance (w : World) : Prop :=
  (∃ d, w.noticeDate = some d ∧ 19830101 ≤ d ∧ d < 19970101) ∨ w.lawBefore = some 5193

/-- 고지서에 있어야 하는 사항. -/
inductive Required (w : World) : Item → Prop where
  /-- 국세는 국세징수법 제9조 제1항, 지방세는 지방세법 제25조 제1항·시행령 제8조. -/
  | core (i : Item) : i ∈ coreItems → Required w i
  /-- 소득세: 과세표준과 세율 (구 소득세법 제128조, 시행령 제183조 제1항 1994-01-01 시행본; 시행령 제177조 제1항). -/
  | incomeBase (i : Item) : w.tax = some .income → i = .base ∨ i = .rate → Required w i
  /-- 구 상속세법 제25조의2·제34조의7, 시행령 제19조 제1항·제42조 제1항: 계산명세서. [법리] gift_statement -/
  | statement : w.tax = some .gift ∨ w.tax = some .inheritance → OldInheritance w → Required w .statement
  /-- [법리] per_person_heirs: 공동상속인에게는 상속인별 세액을 특정한다. -/
  | heirs : w.tax = some .inheritance → w.coHeirs = true → Required w .perPerson
  /-- 구 소득세법 시행령 제183조 제3항(1994-01-01 시행본): 상속인별 각각 통지. [법리] per_person_heirs -/
  | heirsIncome : w.tax = some .income → w.succeeded = true → w.coHeirs = true → Required w .perPerson
  /-- [법리] separate: 한 고지서로 여러 과세처분을 고지하면 처분별로 세액과 산출근거를 구분한다. -/
  | separate (n : Nat) : w.combined = some n → 2 ≤ n → Required w .separation
  /-- 구 소득세법 시행령 제183조 제4항(1994-01-01 시행본): 자산합산대상가족별 내용 부기. [법리] aggregation_both -/
  | aggregation : w.tax = some .income → w.aggregated = true → Required w .aggregation

/-- 있어야 하는 사항이 빠진 고지. 치유가 없으면 그 과세처분은 위법(취소사유)이다. -/
def Defective (w : World) : Prop := ∃ i, Required w i ∧ i ∈ w.missing

/-- 구 국세징수법 제9조의 사항이 모두 적혔고, 구 상속세법이 적용되는 증여세면 계산명세서도 붙었다. -/
def Stated (w : World) : Prop :=
  (∀ i ∈ coreItems, i ∈ w.written) ∧ (w.tax = some .gift → .statement ∈ w.written)

/-! ## 치유 -/

/-- [법리] prior_doc_cure: 고지서의 하자를 보완할 수 있는 서면.
판결 법리가 이름을 든 과세예고통지서(2008두5773 등)와 세무조사결과통지서(2017두51174)만 넣었다.
결정전통지서는 넣지 않았다(`rules_notes.md`). -/
def Qualifies (k : DocKind) : Prop := k = .preNotice ∨ k = .auditResult

/-- [법리] prior_doc_cure: 앞서 보낸 서면에 그 사항이 적혀 있으면 그 누락은 치유된다. -/
def PriorCured (w : World) (i : Item) : Prop := ∃ d ∈ w.priorDocs, Qualifies d.kind ∧ i ∈ d.has

/-- 빠진 사항이 있고 그 전부가 치유되었다. -/
def AllCured (w : World) : Prop := w.missing ≠ [] ∧ ∀ i ∈ w.missing, PriorCured w i

/-- [법리] prior_doc_cure: 앞서 보낸 서면에도 없는 사항은 그 서면으로 치유되지 않는다. -/
def NotInPrior (w : World) (i : Item) : Prop := i ∈ w.priorLacks

/-! ## 무효 -/

/-- 고지의 하자로 내세우는 것. -/
inductive Ground where
  | omitted (i : Item)  -- 기재·첨부 누락
  | notServed           -- 납세의무자에게 고지가 없음
  | unidentified        -- 납세의무자를 식별할 수 없음

/-- [법리] omission_voidable: 당연무효가 되는 것은 고지 자체의 흠이고, 기재 누락은 취소사유에 그친다. -/
def Grave (g : Ground) : Prop := g = .notServed ∨ g = .unidentified

/-- 누락이 있고, 그 누락은 당연무효 사유가 아니다. 처분에 다른 무효 사유가 없다는 말은 아니다. -/
def OmissionNotVoid (w : World) (i : Item) : Prop := i ∈ w.missing ∧ ¬ Grave (.omitted i)

/-! ## 송달 상대방 -/

/-- 구 상속세법 제25조의2, 시행령 제19조 제2항(1983-01-01 시행): 정해진 1인에게 한 통지는 상속인 모두에게 미친다.
누락된 기재를 면해 주지는 않는다. -/
def EffectiveToAll (w : World) : Prop :=
  w.tax = some .inheritance ∧ OldInheritance w ∧ ∃ r, w.servedRep = some r

/-! ## 개별 법리 -/

/-- [법리] totals_suffice: 과세기간별로 과세하는 세목은 귀속연도와 총과세표준을 적으면 산출근거의 내역까지 적지 않아도 된다. -/
def BasisByTotals (w : World) : Prop :=
  (w.tax = some .income ∨ w.tax = some .corporate) ∧ .year ∈ w.written ∧ .base ∈ w.written

/-- [법리] heir_list: 상속인별 세액은 첨부한 고지세액 명세서로 특정해도 부과고지의 효력이 있다. -/
def PerPersonSpecified (w : World) : Prop :=
  w.tax = some .inheritance ∧ w.coHeirs = true ∧ w.heirListAttached = true

/-- [법리] after_expiry: 제척기간이 지난 증액경정은 증액분만 무효이고, 기간 안의 당초 처분으로 확정된 부분은
다시 다툴 수 없다(그 부분의 고지 하자를 포함). -/
def NotDisputable (w : World) : Prop :=
  ∃ o e d, w.originalDate = some o ∧ w.expiry = some e ∧ w.increaseDate = some d ∧ o < e ∧ e < d

/-- [법리] absorbed: 당초 처분은 증액경정처분에 흡수되어 소멸하고 그 절차적 하자는 승계되지 않는다. -/
def NotInherited (w : World) : Prop := w.isIncrease = true ∧ w.defectInOriginal = true

end VJK.NTS.Notice
