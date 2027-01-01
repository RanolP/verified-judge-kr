import VerifiedJudgeKr.Basic

/-!
# 납세고지의 방식과 하자: 어휘와 규칙

구 국세징수법 제9조(1975-01-01 ~ 2020-12-31), 현행 국세징수법 제6조, 개별 세법의 고지 규정.
조문 원문은 싣지 않고 참조만 한다. `[법리 이름]`은 판결이 일반 법리로 말한 것이고 `rules.json`의 `doctrines`에 출처와 근거 인용이 있다.

설계 원칙:

* `World`의 값은 원자 사실이다(무엇이 고지서에 적혔고 빠졌는가, 누구에게 언제 보냈는가). 평가적 술어 필드는
  `originalVoid` 하나다.
* `[]`·`none`·`false`는 "판결에서 옮기지 않았다"는 뜻이지 "없다"는 뜻이 아니다. 그래서 결론은 있음(`∈`, `= some`, `= true`)에서만 끌어낸다.
* 고지서의 흠이 있으면 과세처분은 위법하고(`Unlawful`), 치유된 흠은 그렇지 않다. 치유 사유가 없다는 말이 판결에 없으면
  그 유보를 가정으로 드러내 `NoCure w → Unlawful w`처럼 쓴다. 판결이 물리친 치유 사유는 `Cures`가 아니라고 정한 것이라
  가정에서 뺄 수 있다(`∀ c ∈ w.cureFacts, c = .ownKnowledge` 등).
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
  | detail       -- 세액산출의 실질적 근거·경로·경위(과세대상 물건, 익금·손금의 내역 등)
  | issueDate    -- 고지서의 작성일자
  deriving DecidableEq, Repr

/-- 고지서 밖의 서면 종류. -/
inductive DocKind where
  | preNotice         -- 과세예고통지서(지방세 과세예고문 포함)
  | auditResult       -- 세무조사결과통지서
  | predecision       -- 결정전통지서
  deriving DecidableEq, Repr

/-- 고지서의 흠을 메운다고 내세울 만한 사정. 메우는지는 `Cures`가 정한다. -/
inductive CureFact where
  | priorDoc (kind : DocKind) (has : List Item)  -- 과세처분에 앞서 보낸 서면과 거기 적힌 사항
  | heirList (amounts toEach : Bool)  -- 고지서에 붙인 상속인별 명세: 각자의 세액까지 적혔는가(거짓이면 상속지분율만), 상속인 각자에게 보냈는가
  | timelySupply   -- 불복 여부의 결정과 불복신청에 편의를 줄 수 있는 상당한 기간 안에 한 보완 통지
  | lateSupply     -- 그 처분을 다투는 소송이 계속 중일 때에야 한 보완 통지
  | ownKnowledge   -- 납세의무자가 나름대로 산출근거를 알고 있었다
  | otherIncome    -- 합산대상소득을 빼고 증액할 수 있었던 다른 소득을 더한 세액이 처분 세액을 넘는다
  | other          -- 그 밖의 사정

/-- 한 고지서에 함께 적은 가산세의 종류. -/
inductive Penalty where
  | underReport   -- 신고불성실가산세
  | underPayment  -- 납부불성실가산세
  deriving DecidableEq, Repr

/-- 상속세 통지를 1인에게 해도 되는 자(구 상속세법 시행령 제19조 제2항 각 호). -/
inductive RepRole where
  | filer           -- 상속세 신고서를 제출한 자
  | representative  -- 국세기본법 시행령 제12조의 대표자
  | headSuccessor   -- 호주상속인
  deriving DecidableEq, Repr

/-- 고지서에 적은 납부기한을 어디서 가져왔는가. -/
inductive DueOrigin where
  | taxLaw          -- 세법이 정한 납부기한(국세징수법 제11조 괄호의 예외)
  | earlierNotice   -- 당초 처분의 고지서에 적었던 납부기한
  | newlySet        -- 이번 고지에서 새로 지정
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
  combined : Option Nat           -- 한 고지서의 과세처분 수. 과세단위 판단이므로 판단 전제로만 받는다
  objectsOnNotice : Option Nat    -- 지방세: 한 고지서로 동시에 고지한 과세대상의 수
  surtaxTogether : Bool           -- 법인세와 특별부가세를 한 고지서로 고지
  penalties : List Penalty        -- 한 고지서에 적은 가산세의 종류
  aggregated : Bool               -- 자산합산대상가족의 자산소득을 주된 소득자에게 합산
  regionalDetermined : Bool := false  -- 법인세 과세표준을 지방국세청장이 조사·결정
  -- 사전 서면·첨부 명세·추완 등 흠을 메운다고 내세울 만한 사정
  cureFacts : List CureFact
  -- 송달 상대방
  servedRep : Option RepRole      -- 고지서를 받은 1인의 지위
  -- 증액경정과 당초 처분
  expiry : Option Date            -- 부과제척기간 만료일
  increaseDate : Option Date      -- 당초 처분 뒤의 증액경정처분일
  originalDate : Option Date      -- 당초 처분일
  originalSettled : Bool := false -- 당초 처분이 이미 확정되었다
  originalMissing : List Item     -- 당초 처분의 고지서에서 빠졌다고 인정된 사항
  isIncrease : Bool               -- 다투는 처분이 그 당초 처분의 증액경정처분
  -- 납부기한의 날짜 (none은 모름)
  dueWritten : Option Date := none         -- 고지서에 적힌 납부기한
  dueOrigin : Option DueOrigin := none     -- 그 날짜를 가져온 곳
  -- 원고에 대한 고지 (none은 모름)
  plaintiffNamed : Option Bool := none     -- 고지서나 그 첨부 서류의 납세의무자 표시에 원고의 성명이 있는가
  donorJoint : Bool := false               -- 원고가 수증자의 증여세에 대한 연대납부의무자로 지정된 증여자
  collectionNotice : Option Bool := none   -- 원고에게 국세징수법 제9조의 납세고지(고지서 발부)를 했는가. 연대납부의무자 지정·납부통지는 들지 않는다
  -- 감액경정의 통지
  originalWritten : List Item := []        -- 당초 처분의 고지서에 적혀 있던 사항
  reductionNotice : List Item := []        -- 감액경정결정을 납세의무자에게 알린 서면에 적힌 사항(서면의 제목은 묻지 않는다)
  reductionDecided : Option Date := none   -- 감액경정결정을 한 날
  reductionNotified : Option Date := none  -- 그 결정을 납세의무자에게 알린 날
  -- 평가적 술어
  originalVoid : Prop             -- 당초 처분의 하자가 당연무효 사유다

def World.base : World :=
  { tax := none, noticeDate := none, lawBefore := none, written := [], missing := [], coHeirs := false,
    succeeded := false, combined := none, objectsOnNotice := none, surtaxTogether := false, penalties := [],
    aggregated := false, cureFacts := [], servedRep := none, originalDate := none, expiry := none,
    increaseDate := none, originalMissing := [], isIncrease := false, originalVoid := True }

/-! ## 기재사항 -/

/-- 구 국세징수법 제9조 제1항(1975-01-01 ~ 2020-12-31), 현행 국세징수법 제6조 제1항이 공통으로 정한 사항.
지방세법 시행령 제8조(1962-01-01 시행본부터)의 고지서 기재사항도 이 목록에 든다.
지방세의 과세표준·세율은 `Required.localBase`.
고지일을 따지지 않는다(1975-01-01 전 고지분은 이 규칙의 범위 밖). -/
def coreItems : List Item := [.year, .taxKind, .amount, .basis, .dueDate, .place]

/-- 구 상속세법 시행령 제19조·제42조(계산명세서 첨부)가 적용되던 시기:
개정 시행령 1983-01-01 시행분부터 1996-12-30 법률 제5193호 전문개정(1997-01-01 시행) 전까지.
판결에 고지일이 없으면 판결이 구법으로 적은 표기로 정한다(이때 시작일은 확인하지 않는다). -/
def OldInheritance (w : World) : Prop :=
  (∃ d, w.noticeDate = some d ∧ 19830101 ≤ d ∧ d < 19970101) ∨ w.lawBefore = some 5193

/-- 지방세 산출근거를 생략할 수 있는 고지: 한 고지서에 과세대상 3건 이상(구 지방세법 시행령 제8조 제2호 단서,
대통령령 제13033호, 1990-06-29 시행), 2011-01-01부터는 2건 이상(지방세기본법 시행령, 뒤에 지방세징수법 시행령).
제13033호 부칙 제3조(종전 규정에 의하여 부과하여야 할 지방세는 종전 규정)와 고지일의 관계는 `rules_notes.md`. -/
def BasisOmissible (w : World) : Prop :=
  w.tax = some .local ∧ ∃ d n, w.noticeDate = some d ∧ w.objectsOnNotice = some n ∧ 19900629 ≤ d ∧
    (3 ≤ n ∨ (20110101 ≤ d ∧ 2 ≤ n))

/-- 고지서에 있어야 하는 사항. -/
inductive Required (w : World) : Item → Prop where
  /-- 국세는 국세징수법 제9조 제1항, 지방세는 지방세법 제25조 제1항·시행령 제8조.
  산출근거는 `BasisOmissible`이 아닐 때만 요구한다. -/
  | core (i : Item) : i ∈ coreItems → (i = .basis → ¬ BasisOmissible w) → Required w i
  /-- 소득세: 과세표준과 세율 (구 소득세법 제128조, 시행령 제183조 제1항 1975-01-01 ~ 1995-12-31; 1996-01-01부터 제177조). -/
  | incomeBase (i : Item) : w.tax = some .income → i = .base ∨ i = .rate → Required w i
  /-- 구 상속세법 제25조의2·제34조의7, 시행령 제19조 제1항·제42조 제1항: 계산명세서. [법리 gift_statement] -/
  | statement : w.tax = some .gift ∨ w.tax = some .inheritance → OldInheritance w → Required w .statement
  /-- 지방세: 과세표준액과 세율 (구 지방세법 제1조 제1항 제5호, 1962-01-01 ~ 2010-12-31). -/
  | localBase (i : Item) : w.tax = some .local → i = .base ∨ i = .rate → Required w i
  /-- [법리 per_person_heirs] 공동상속인에게는 상속인별 세액을 특정한다(국세징수법 제9조, 구 상속세법 시행령 제19조 제1항). -/
  | heirs : w.tax = some .inheritance → w.coHeirs = true → Required w .perPerson
  /-- 상속인별 각각 통지: 구 소득세법 시행령 제183조 제3항(1975-01-01 ~ 1995-12-31). 1996-01-01부터는 제149조 제2항,
  양도소득세는 제177조 제3항. [법리 per_person_income] -/
  | heirsIncome : w.tax = some .income → w.succeeded = true → w.coHeirs = true → Required w .perPerson
  /-- [법리 separate] 한 고지서로 여러 과세처분을 고지하면 처분별로 세액과 산출근거를 구분한다. -/
  | separate (n : Nat) : w.combined = some n → 2 ≤ n → Required w .separation
  /-- [법리 separate_penalties] 종류가 다른 가산세는 각각 별개의 과세처분이므로 종류별로 세액과 산출근거를 구분해 적는다. -/
  | separatePenalties (p q : Penalty) : p ∈ w.penalties → q ∈ w.penalties → p ≠ q → Required w .separation
  /-- [법리 separate_surtax] 법인세와 특별부가세는 별개의 과세처분이다. 그래서 [법리 separate]에 따라 구분해 적는다. -/
  | separateSurtax : w.tax = some .corporate → w.surtaxTogether = true → Required w .separation
  /-- 자산합산대상가족별 내용 부기: 구 소득세법 시행령 제183조 제4항(1975-01-01 ~ 1995-12-31). 1996-01-01부터는
  제149조 제3항(자산합산대상배우자). 부기가 빠지면 주된 소득자에 대한 관계에서도 합산대상가족에 대한 관계에서도
  위법하다([법리 aggregation_both]). -/
  | aggregation : w.tax = some .income → w.aggregated = true → Required w .aggregation
  /-- 법인세: 지방국세청장이 과세표준을 조사·결정했으면 그 뜻의 부기 (구 법인세법 시행령 제109조 제1항 후문).
  2017두51174 s33은 이것을 국세징수법 제9조의 필요적 기재사항으로 보기 어렵다고 했다. 여기서는 그 판결처럼 요구된다고 쳐도
  치유된다는 쪽만 쓴다. -/
  | auditorNote : w.tax = some .corporate → w.regionalDetermined = true → Required w .auditorNote
  /-- 지방세: 과세대상 재산을 특정해 적는다(2008두5773 s11, 지방세법 제25조 제1항·시행령 제8조). 과세기간별로 과세하는 국세에는
  세액산출의 실질적 근거를 적으라고 요구하는 규정이 없다([법리 totals_suffice]). -/
  | detail : w.tax = some .local → Required w .detail

/-- 구 국세징수법 제9조의 사항이 모두 적혔고, 구 상속세법이 적용되는 증여세면 계산명세서도 붙었다
(구 상속세법 시행령 제42조 제1항·제19조 제1항). -/
def Stated (w : World) : Prop :=
  (∀ i ∈ coreItems, i ∈ w.written) ∧ (w.tax = some .gift → .statement ∈ w.written)

/-- 고지서에 적은 납부기한이 법이 정한 지정 범위를 벗어났다: 고지하는 날보다 앞선 날짜다.
구 국세징수법 제11조(1975-01-01 ~ 2020-12-31): 세무서장은 국세의 납부기한(세법이 정하는 경우를 제외한다)을 납세의 고지를
하는 날부터 일정한 날 수(처음에는 15일, 상속세는 30일. 뒤에 모두 30일) 안으로 지정할 수 있다. 세법이 정한 납부기한이 아니라는
것(`dueOrigin`)을 밝혀야 한다. 그 날 수를 넘긴 날짜는 다루지 않는다. -/
def DueDateImproper (w : World) : Prop :=
  (∃ x, w.tax = some x ∧ x ≠ .local) ∧
  ∃ n d o, w.noticeDate = some n ∧ w.dueWritten = some d ∧ w.dueOrigin = some o ∧ o ≠ .taxLaw ∧
    19750101 ≤ n ∧ n < 20210101 ∧ d < n

/-- 고지서에 그 사항이 없다: 빠졌거나, [법리 past_due_date] 납부기한을 고지일 이전의 날짜로 적었다(2003두14604. 지정 범위 밖의 날짜는
납부기한을 적은 것이 아니라는 말은 이 판결 밖에서 찾지 못했다). -/
def Lacks (w : World) (i : Item) : Prop := i ∈ w.missing ∨ (i = .dueDate ∧ DueDateImproper w)

/-! ## 치유 -/

/-- [법리 prior_doc_cure] 고지서의 하자를 보완할 수 있는 서면: 법령 등에 따라 납세고지에 앞서 교부하도록 된 것에 한정된다.
판결 법리가 이름을 든 과세예고통지서(2008두5773 등)와 세무조사결과통지서(2017두51174, 2010두12347)만 넣었다.
결정전통지서는 넣지 않았다(`rules_notes.md`). -/
def Qualifies (k : DocKind) : Prop := k = .preNotice ∨ k = .auditResult

/-- 그 사정이 그 사항의 누락을 메우는가.
* 앞서 보낸 서면: 그 사항이 제대로 적혀 있으면 불복에 지장이 없었음이 명백하므로 메운다([법리 prior_doc_cure] 94누11156, 92누13981).
  적혀 있지 않으면 그 서면을 보냈어도 메우지 못한다([법리 prior_doc_must_state] 96누12634, 2005두5505).
* 상속인별 명세: 각자의 세액까지 적어 상속인들에게 보냈으면 메운다([법리 heir_list] 93누10316, 96누68, 2002두9971). 상속지분율만
  적었으면 메우지 못한다([법리 share_only] 98두19650, 2004두13837).
* 보완 통지: 상당한 기간 안이면 메울 수 있고, 항고소송이 계속 중인 단계에서는 늦다([법리 late_supply] 83누404, 84누333, 82누420, 83누393).
* 납세의무자가 나름대로 산출근거를 알았다는 것은 메우지 못한다([법리 own_knowledge] 83누629, 2001두1543, 84누116).
* 다른 소득을 더하면 세액이 넘는다는 것은 메우지 못한다([법리 other_income] 2000두6237).
* 그 밖의 사정은 메우지 못한다는 법리가 없으므로 메운다고 친다(위법 쪽 결론을 막아 두는 것이지 치유를 인정하는 것이 아니다). -/
def Cures (i : Item) : CureFact → Prop
  | .priorDoc k has => Qualifies k ∧ i ∈ has
  | .heirList amounts toEach => i = .perPerson ∧ amounts = true ∧ toEach = true
  | .timelySupply => True
  | .lateSupply => False
  | .ownKnowledge => False
  | .otherIncome => False
  | .other => True

/-- 그 사항의 누락이 치유되었다. -/
def Cured (w : World) (i : Item) : Prop := ∃ c ∈ w.cureFacts, Cures i c

/-- 어떤 사항의 누락도 메울 사정이 없다. 법리의 유보("특별한 사정이 없는 한", 2010두12347 s36)를 가정으로 드러낼 때 쓴다. -/
def NoCure (w : World) : Prop := ∀ i, ¬ Cured w i

/-! ## 위법 -/

/-- [법리 omission_unlawful] 납세고지의 기재사항을 정한 규정은 강행규정이고, 있어야 할 사항이 빠진 납세고지서에 의한 과세처분은
그 흠이 치유되지 않는 한 위법하여 취소의 대상이 된다(83누711, 2000두7957, 84누116, 2010두12347). -/
def Unlawful (w : World) : Prop := ∃ i, Required w i ∧ Lacks w i ∧ ¬ Cured w i

/-! ## 무효 -/

/-- 누락이 취소사유에 그치고 당연무효 사유가 아니라고 판결이 말한 사항.
[법리 omission_voidable] 상속인별 세액(87누545, 90누7401)과 세액의 산출근거(87누545, 82누154).
[법리 issue_date_voidable] 고지서의 작성일자(83누22). 다른 사항의 누락은 말하지 않는다. -/
def VoidableOnly (i : Item) : Prop := i = .perPerson ∨ i = .basis ∨ i = .issueDate

/-- 누락이 있고, 그 누락은 당연무효 사유가 아니다. 처분에 다른 무효 사유가 없다는 말은 아니다. -/
def OmissionNotVoid (w : World) (i : Item) : Prop := i ∈ w.missing ∧ VoidableOnly i

/-! ## 송달 상대방 -/

/-- [법리 rep_service] 구 상속세법 제25조의2, 시행령 제19조 제2항(1983-01-01 시행): 정해진 1인에게 한 통지는 상속인 모두에게 미친다.
누락된 기재를 면해 주지는 않는다. -/
def EffectiveToAll (w : World) : Prop :=
  w.tax = some .inheritance ∧ OldInheritance w ∧ ∃ r, w.servedRep = some r

/-! ## 개별 법리 -/

/-- [법리 totals_suffice] 과세기간별로 과세하는 세목은 귀속연도와 과세표준, 세액의 산출근거를 적으면 되고, 그 실질적 근거·경로·경위까지
적도록 요구할 근거는 없다(2009두22850, 96누5810, 90누8527). -/
def BasisByTotals (w : World) : Prop :=
  (w.tax = some .income ∨ w.tax = some .corporate) ∧ .year ∈ w.written ∧ .base ∈ w.written ∧ .basis ∈ w.written

/-- [법리 after_expiry] 제척기간이 지난 증액경정은 증액분만 무효이고(94누15189), 기간 안의 당초 처분으로 이미 확정된 부분은
그런 증액경정이 있었다는 이유로 다시 다툴 수 없다(2002두9971. 그 부분의 고지 하자를 포함). 법리는 "당초 처분은 유효"함을 전제로
하므로, 당초 처분의 하자가 당연무효 사유가 아니어야 한다. -/
def NotDisputable (w : World) : Prop :=
  ¬ w.originalVoid ∧ w.originalSettled = true ∧
    ∃ o e d, w.originalDate = some o ∧ w.expiry = some e ∧ w.increaseDate = some d ∧ o < e ∧ e < d

/-- [법리 absorbed] 당초 처분은 증액경정처분에 흡수되어 소멸하고 그 절차적 하자는 승계되지 않는다(2004두3625, 2007두16493).
당연무효 사유가 되는 하자는 들지 않는다(`VoidableOnly`). -/
def NotInherited (w : World) (i : Item) : Prop := w.isIncrease = true ∧ i ∈ w.originalMissing ∧ VoidableOnly i

/-- 원고에 대한 과세처분이 없다(고지가 없어 구체적 납세의무가 확정되지 않았다). -/
inductive NoDisposition (w : World) : Prop
  /-- [법리 individual_notice] 연대납세의무자라도 각자의 구체적 납세의무는 개별적으로 확정되므로 각자에게 고지해야 하고,
  납세의무자를 "갑 외 n인"이라고만 적어 누구인지 알 수 없는 사람에게는 과세처분이 없다(94누2077, 85누81, 88누11).
  상속세는 대표상속인 1인에 대한 통지의 특칙이 있어(88누7996) 뺀다. -/
  | unnamed (x : Tax) : w.tax = some x → x ≠ .inheritance → w.plaintiffNamed = some false → NoDisposition w
  /-- [법리 donor_notice] 증여자의 증여세 연대납세의무는 국세징수법 제9조의 고지서를 발부해야 구체적으로 확정된다.
  상속세법 시행령 제39조의 납부통지만으로는 증여자에 대한 과세처분이 없다(88누2120, 88누3741, 89누4871). -/
  | donor : w.tax = some .gift → w.donorJoint = true → w.collectionNotice = some false → NoDisposition w

/-- [법리 reduction_notice] 당초 처분의 고지서에 과세표준·세율·세액과 산출근거, 납부기한 등 필요한 사항을 빠짐없이 적어
고지했으면, 감액경정결정은 납세고지서가 아닌 서면으로 경정된 세액을 알려도 그 통지방법이 위법하지 않다(97누18479).
소득세에 대한 법리다. 아무 통지도 하지 않은 경우(92누5508)는 들지 않는다. 통지가 늦었는지는 말하지 않는다. -/
def ReductionNoticeOk (w : World) : Prop :=
  w.tax = some .income ∧ (∀ i ∈ [Item.base, .rate, .amount, .basis, .dueDate], i ∈ w.originalWritten) ∧
    .amount ∈ w.reductionNotice

/-- [법리 delay_directory] 납부기한이 일정하지 않은 국세의 납세고지서는 징수결정 즉시 발부하라는 국세징수법 제10조 제2호는 훈시규정이라,
결정한 뒤 늦게 알렸다는 것은 그 통지의 효력에 영향이 없다(2003두14116. 다른 판결에서는 찾지 못했다). -/
def DelayHarmless (w : World) : Prop :=
  ∃ d n, w.reductionDecided = some d ∧ w.reductionNotified = some n ∧ d ≤ n

/-! ## 시기 조건의 경계 (전날과 시행일) -/

private def localNotice (d : Date) (n : Nat) : World :=
  { World.base with tax := some .local, noticeDate := some d, objectsOnNotice := some n, missing := [.basis] }

private theorem basis_not_required (w : World) (h : BasisOmissible w) :
    ¬ Required w .basis := by
  intro hr
  cases hr with
  | core _ _ hb => exact hb rfl h
  | incomeBase _ _ hi => rcases hi with hi | hi <;> cases hi
  | localBase _ _ hi => rcases hi with hi | hi <;> cases hi

example : Required (localNotice 19900628 3) .basis :=
  .core _ (by decide) (by
    intro _ ⟨_, d, _, hd, _, h, _⟩
    cases hd
    exact absurd h (by decide))
example : ¬ Required (localNotice 19900629 3) .basis :=
  basis_not_required _ ⟨rfl, _, _, rfl, rfl, by decide, Or.inl (by decide)⟩
example : Required (localNotice 20101231 2) .basis :=
  .core _ (by decide) (by
    intro _ ⟨_, d, n, hd, hn, _, h⟩
    cases hd; cases hn
    rcases h with h | ⟨h, _⟩ <;> exact absurd h (by decide))
example : ¬ Required (localNotice 20110101 2) .basis :=
  basis_not_required _ ⟨rfl, _, _, rfl, rfl, by decide, Or.inr ⟨by decide, by decide⟩⟩

/-! ## 치유의 경계 -/

example (w : World) (h : w.cureFacts = [.priorDoc .predecision [.rate]]) : ¬ Cured w .rate := by
  simp [Cured, h, Cures, Qualifies]
example (w : World) (h : w.cureFacts = [.priorDoc .preNotice [.rate]]) : Cured w .rate ∧ ¬ Cured w .base := by
  simp [Cured, h, Cures, Qualifies]
example (w : World) (h : w.cureFacts = [.lateSupply, .ownKnowledge, .otherIncome, .heirList false true]) : NoCure w := by
  intro i; simp [Cured, h, Cures]

end VJK.NTS.Notice
