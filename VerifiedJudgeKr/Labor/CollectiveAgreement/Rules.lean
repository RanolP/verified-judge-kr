import VerifiedJudgeKr.Basic

/-!
# 단체협약·쟁의 절차: 노동조합 및 노동관계조정법 제29조의2~제29조의4, 제31조~제33조, 제35조, 제41조, 제45조, 제46조

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/노동조합및노동관계조정법/`의 `index.tsv`와
`docs/cba32/rules.json`에 있다. 버전을 확인한 방법과 확인하지 못한 버전은 `docs/cba32/versions.md`에 적는다.

세 가지를 구분한다.

1. **원자 사실**(`World`의 `Option` 필드): 판결문의 인정사실 문장이 직접 말하는 것. 판결문이 말하지 않으면 `none`이다.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `rules.json`의 `evaluative`): 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`에만 쓴다. 그 평가가 바로 다툰 점이면 전제로 받지 않고 미증명으로 둔다(순환).
3. **규칙**(`def`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시하고 출처 판결을 `rules.json`의 `doctrines`에 적는다.

**말하지 않은 사실에서 부정 결론이 나오지 않게**, 긍정 결론과 부정 결론을 따로 정의한다(`FormMet`/`FormDefect`,
`InForce`/`Lapsed` 등). 어느 쪽도 `some …` 사실이나 명시된 평가가 있어야 서고, `none`에서는 둘 다 서지 않는다.
따라서 판례 파일의 목표는 `¬ FormMet w` 같은 부정이 아니라 `FormDefect w`다.

## 다루지 않는 것

부당노동행위 구제기간(노동조합법 제82조), 통상임금, 쟁의행위의 목적·수단의 정당성, 필수유지업무, 지역적 구속력(제36조),
단체협약 문언의 해석. 구 노동쟁의조정법의 냉각기간은 조문을 보지 못해 일수를 옮기지 않고 법원이 인정한 준수 여부만 받는다.
-/

namespace VJK.Labor.CollectiveAgreement

/-! ## 원자 사실의 어휘 -/

/-- 한쪽 당사자가 협약서에 한 표시. -/
inductive Sign
  /-- 서명과 날인을 모두 했다. -/
  | signSeal
  /-- 기명날인(이름을 인쇄·기재하고 도장을 찍음). -/
  | nameSeal
  /-- 서명하고 무인(손도장)을 찍었다. -/
  | signThumb
  /-- 서명만 했다. -/
  | signOnly
  /-- 날인만 했다. -/
  | sealOnly
  /-- 서명도 날인도 없다고 법원이 인정했다. -/
  | missing
  deriving Repr, DecidableEq

/-- 협약서에 서명·날인한 사람의 지위. -/
inductive Signer
  /-- 그 당사자의 대표자(노동조합의 대표자, 사용자 본인이나 그 대표자). -/
  | representative
  /-- 대표자로부터 협약 체결 권한을 위임받은 사람. -/
  | delegated
  /-- 대표자가 아니고 위임받지도 않았다고 법원이 인정한 사람. -/
  | unauthorized
  deriving Repr, DecidableEq

/-- 유효기간이 지난 뒤에 관한 단체협약의 별도 약정. -/
inductive Ext
  /-- 그런 약정이 없다고 법원이 인정했다. -/
  | noClause
  /-- 새 협약이 체결될 때까지(갱신 교섭이 진행 중인 동안) 종전 협약의 효력이 이어진다는 약정(불확정기한부 자동연장). -/
  | openEnded
  /-- 정해진 날까지 효력이 이어진다는 약정. -/
  | fixedUntil (d : Date)
  deriving Repr, DecidableEq

/-- 문제 된 단체협약 조항의 종류. -/
inductive Clause
  | wage | hours | severance
  /-- 해고사유·해고절차 등 근로관계 종료에 관한 조항. -/
  | dismissal
  /-- 재계약·계약 갱신의 요건과 절차에 관한 조항. -/
  | contractRenewal
  /-- 그 밖의 개별적인 노동조건. -/
  | otherIndividual
  /-- 노동조합 전임자에 관한 조항. -/
  | unionOfficer
  /-- 노동조합 사무실 등 편의제공에 관한 조항. -/
  | unionFacility
  deriving Repr, DecidableEq

/-- 단체협약이 실효된 뒤 그 조항에 관하여 생긴 일. 한 판결에서 하나만 고른다. -/
inductive After
  /-- 그 점에 관하여 새 단체협약·취업규칙이 없고 개별 근로자의 동의도 없었다고 법원이 인정했다. -/
  | unchanged
  /-- 새 단체협약·취업규칙이나 개별 근로자의 동의로 바뀌었다. -/
  | replaced
  /-- 노사가 그 조항에 따른 합의의 효력을 일정한 조건·기한까지만 두기로 했고 그 조건·기한이 이미 찼다. -/
  | expiredByTerms
  deriving Repr, DecidableEq

/-- 쟁의행위가 예정된(실시된) 단위, 또는 찬반투표에 부친 조합원의 범위. -/
inductive Unit'
  /-- 그 노동조합 전체. -/
  | whole
  /-- 지역별·산업별·업종별 노동조합의 한 지부·분회·지회. -/
  | branch
  /-- 교섭창구 단일화 절차에 참여한 모든 노동조합(교섭대표노동조합이 결정된 경우). -/
  | joint
  deriving Repr, DecidableEq

/-- 직장폐쇄 중 근로자가 들어가거나 머문 곳. -/
inductive Place
  /-- 생산시설·업무시설 등 사업장. -/
  | workplace
  /-- 노동조합 사무실. -/
  | unionOffice
  deriving Repr, DecidableEq

/-- 교섭대표노동조합과 다른 노동조합 사이에 차이를 둔 일. -/
inductive Treatment
  /-- 교섭대표노동조합이 잠정합의안에 대한 자기 찬반투표에 다른 노동조합 조합원을 참여시키지 않았거나 그 찬반의사를 셈하지 않았다. -/
  | ratificationVote
  /-- 노동조합 사무실. -/
  | office
  /-- 근로시간 면제·전임. -/
  | timeOff
  /-- 돈이나 물품의 지급. -/
  | money
  /-- 교섭 과정의 정보제공·의견수렴. -/
  | information
  | other
  deriving Repr, DecidableEq

/-- 다른 노동조합에 사무실을 주지 않은 까닭으로 사용자 쪽이 든 사정. -/
inductive OfficeExcuse
  /-- 공간 등 물리적 한계. -/
  | space
  /-- 비용 부담. -/
  | cost
  /-- 회의실 등 회사 시설을 일시적으로 쓸 기회를 주었다. -/
  | temporaryUse
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. `Option` 필드는 원자 사실(말하지 않으면 `none`), `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  -- 단체협약의 방식
  /-- 단체협약(그 합의)을 체결한 날. 갱신된 협약이면 갱신된 날. -/
  concludedOn : Option Date
  /-- 서면으로 작성했는지. -/
  written : Option Bool
  /-- 노동조합 쪽의 서명·날인. -/
  unionSign : Option Sign
  /-- 사용자 쪽의 서명·날인. -/
  employerSign : Option Sign
  /-- 노동조합 쪽에 서명·날인한 사람의 지위. -/
  unionSigner : Option Signer
  /-- 사용자 쪽에 서명·날인한 사람의 지위. -/
  employerSigner : Option Signer
  -- 유효기간
  /-- 임금에 관한 협약인지(1997. 3. 13. 전에만 상한이 달랐다). -/
  wageAgreement : Option Bool
  /-- 유효기간이 시작한 날. 갱신이면 갱신된 유효기간이 시작한 날. -/
  termStart : Option Date
  /-- 노사가 정한 유효기간의 마지막 날. 법정 상한을 넘더라도 정한 대로 적는다. -/
  agreedEnd : Option Date
  /-- 유효기간을 정하지 않았다고 법원이 인정했다. -/
  termUnset : Option Bool
  /-- 문제 된 날(`atDate`)에 본래의 유효기간이 이미 지났는지. 법원이 날짜 계산 없이 직접 인정한 경우에만 쓴다. -/
  termExpired : Option Bool
  /-- 효력이 있는지를 묻는 날. -/
  atDate : Option Date
  /-- 유효기간이 지난 뒤에 관한 별도 약정. -/
  ext : Option Ext
  /-- 유효기간 만료를 전후하여 새 협약을 위한 단체교섭을 계속했는지. -/
  bargaining : Option Bool
  /-- 문제 된 날까지 새 단체협약이 체결되었는지. -/
  newAgreement : Option Bool
  /-- 당사자 일방의 해지 통고가 상대방에게 간 날. -/
  noticeOn : Option Date
  /-- 문제 된 날까지 해지 통고가 없었으면 `some false`. -/
  noticeGiven : Option Bool
  -- 실효 뒤
  /-- 단체협약이 실효되었다는 것이 다툼 없이 전제된 사실이다. 실효 여부가 쟁점이면 쓰지 않는다. -/
  lapseUndisputed : Option Bool
  /-- 문제 된 조항의 종류. -/
  clause : Option Clause
  /-- 실효된 뒤 그 조항에 관하여 생긴 일. -/
  after : Option After
  -- 일반적 구속력
  /-- 그 사업(장)에 상시 사용되는 동종의 근로자 수. -/
  sameKindTotal : Option Nat
  /-- 그 가운데 그 단체협약의 적용을 받는(본래의 적용대상인) 근로자 수. -/
  covered : Option Nat
  /-- 적용받는 근로자가 반수 이상인지. 수가 없고 법원이 다툼 없는 사실로 직접 인정한 경우에만 쓴다. -/
  halfFound : Option Bool
  /-- 그 근로자가 단체협약이 적용을 예정한 사람(조합원 자격이 있는 사람)인지. -/
  eligible : Option Bool
  /-- 단체협약의 적용범위가 특정되지 않았거나 협약 조항이 모든 직종에 공통으로 적용된다. -/
  scopeAll : Option Bool
  -- 찬반투표와 조정
  /-- 쟁의행위를 시작한 날. -/
  strikeOn : Option Date
  /-- 쟁의행위가 예정된 단위. -/
  strikeUnit : Option Unit'
  /-- 쟁의행위 전에 조합원의 직접·비밀·무기명 찬반투표를 했는지. -/
  voteHeld : Option Bool
  /-- 투표에 부친 조합원의 범위. -/
  voteUnit : Option Unit'
  /-- 그 단위의 조합원 수(투표자 수가 아니다). -/
  members : Option Nat
  /-- 찬성한 조합원 수. -/
  yes : Option Nat
  /-- 조합원 과반수가 찬성했는지. 수가 없고 법원이 직접 인정한 경우에 쓴다. -/
  majorityFound : Option Bool
  /-- 노동위원회에 조정을 신청한 날. -/
  mediationOn : Option Date
  /-- 공익사업인지(조정기간 15일). -/
  publicService : Option Bool
  /-- 쟁의행위를 시작할 때 조정절차가 끝나 있었는지(조정 종료·조정기간 경과). `some false`는 신청하지 않았거나 끝나기 전에 시작한 것. -/
  mediationClosed : Option Bool
  /-- 1997. 3. 13. 전: 쟁의발생신고를 하고 냉각기간을 지켰는지. -/
  coolingMet : Option Bool
  /-- 노동쟁의가 중재에 회부된 날. -/
  arbitrationOn : Option Date
  /-- [평가][법리] 투표절차를 따를 수 없는 객관적인 사정이 있다. -/
  unavoidable : Prop
  /-- [평가][법리] 조정절차(냉각기간)를 거치지 않아 사회·경제적 안정이나 사업운영에 예기치 않은 혼란·손해를 끼치는 등
  부당한 결과를 초래할 우려가 있다. -/
  undueHarm : Prop
  -- 직장폐쇄
  /-- 노동조합이 쟁의행위를 개시한 날. -/
  actionStart : Option Date
  /-- 직장폐쇄를 한 날. -/
  lockoutOn : Option Date
  /-- 직장폐쇄가 쟁의행위 개시 뒤에 있었는지(날짜가 없거나 같은 날일 때 법원이 인정한 순서). -/
  lockoutAfterStrike : Option Bool
  /-- 근로자들이 쟁의행위를 중단했다. -/
  strikeStopped : Option Bool
  /-- 근로자들(노동조합)이 업무에 복귀하겠다는 의사를 표시했다. -/
  returnDeclared : Option Bool
  /-- 그 뒤에도 사용자가 직장폐쇄를 계속했다. -/
  lockoutKept : Option Bool
  /-- 청구한 임금이 직장폐쇄 기간(복귀 의사 뒤를 문제 삼으면 그 뒤의 기간)의 것이다. -/
  lockoutWage : Option Bool
  /-- 사용자가 퇴거를 요구했다. -/
  evictionAsked : Option Bool
  /-- 근로자가 응하지 않고 계속 머물렀다. -/
  stayed : Option Bool
  /-- 들어가거나 머문 곳. -/
  place : Option Place
  /-- 점거가 적법한 쟁의행위로 시작되었거나 평소 출입이 허용된 곳에 들어간 것인지. -/
  entryLawful : Option Bool
  /-- [평가][법리] 문제 된 기간의 직장폐쇄가 교섭태도·경과, 쟁의행위의 태양, 받는 타격의 정도 등에 비추어
  쟁의행위에 대한 방어수단으로 상당하다. -/
  defensive : Prop
  /-- [평가][법리] 복귀 의사가 진정하다. -/
  genuineReturn : Prop
  /-- [평가][법리] 노동조합의 조직력 약화 등을 노린 공격적 직장폐쇄다. -/
  aggressive : Prop
  /-- [평가][법리] 노조사무실 출입을 허용하면 생산시설 점거 등의 우려가 있어 출입제한이 합리적이다. -/
  occupationRisk : Prop
  -- 교섭창구 단일화
  /-- 그 사업(장)의 노동조합 수(조직형태를 가리지 않는다). -/
  unions : Option Nat
  /-- 사용자가 확정한 교섭요구 노동조합 공고(수정공고가 있으면 수정공고)의 기간이 끝난 날. -/
  noticeEndOn : Option Date
  /-- 그 공고에 노동조합이 이의를 신청했는지(수정공고가 있으면 수정공고 뒤의 시정 요청을 했는지). -/
  objected : Option Bool
  /-- 시정 요청에 대한 노동위원회의 결정이 당사자에게 송달된 날. -/
  decisionServedOn : Option Date
  /-- 사용자가 단일화 절차를 거치지 않기로(개별교섭에) 동의한 날. -/
  consentOn : Option Date
  /-- 노동조합이 사용자와 단체교섭을 하고 있던 기간의 시작. -/
  talksFrom : Option Date
  /-- 그 단체교섭이 끝나지 않고 이어진 마지막으로 확인된 날. -/
  talksThrough : Option Date
  /-- 단일화 절차에서 교섭대표노동조합으로 정해지는 절차를 거쳤는지. -/
  repChosen : Option Bool
  -- 공정대표의무
  /-- 그 노동조합이 단일화 절차에 참여했는지. -/
  participated : Option Bool
  /-- 차이를 둔 일의 종류. -/
  treatment : Option Treatment
  /-- 그 일에서 교섭대표노동조합과 다르게 대했는지. -/
  differed : Option Bool
  /-- 교섭대표노동조합에 상시로 쓰는 사무실을 주었는지. -/
  officeToRep : Option Bool
  /-- 다른 노동조합에 상시로 쓰는 사무실을 주었는지. -/
  officeToOther : Option Bool
  /-- 주지 않은 까닭으로 든 사정. -/
  officeExcuse : Option OfficeExcuse
  /-- 차별 행위가 있은 날(단체협약의 내용이 문제이면 협약 체결일). -/
  discrimOn : Option Date
  /-- 노동위원회에 시정을 요청한 날. -/
  remedyOn : Option Date
  /-- [평가] 다르게 대한 데에 합리적인 이유가 있다(증명책임은 사용자·교섭대표노동조합에 있다). -/
  justified : Prop

/-! ## 날짜 계산 -/

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). 일수 차이를 구하는 데만 쓴다. -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- `n`개월 뒤의 같은 날(민법 제160조). 그 달에 그 날이 없으면 달력에 없는 수가 되지만, 앞뒤 날짜와의 대소 비교는
말일로 볼 때와 같다(예: 20210231은 20210228보다 크고 20210301보다 작다). -/
def addMonths (d : Date) (n : Nat) : Date :=
  let t := (d / 10000) * 12 + (d / 100 % 100 - 1) + n
  (t / 12) * 10000 + (t % 12 + 1) * 100 + d % 100

/-! ## 제31조 제1항: 단체협약의 방식 (1997. 3. 13. 전 구 노동조합법에도 같은 방식 요건이 있었다) -/

/-- 그 서명·날인이 방식을 갖췄다.
* 서명날인: 1997. 3. 13. 법률 제5310호의 문언.
* 기명날인·서명무인: [법리] 진정성과 명확성이 담보되면 서명날인을 갈음한다(2001다79457, 94마605).
* 서명만 또는 날인만: 2007. 7. 1. 시행 법률 제8158호부터의 문언("서명 또는 날인"). 그 전의 것은 어느 쪽으로도 정하지 않는다. -/
def SignOk (w : World) (s : Sign) : Prop :=
  s = .signSeal ∨ s = .nameSeal ∨ s = .signThumb ∨
  ((s = .signOnly ∨ s = .sealOnly) ∧ ∃ c, w.concludedOn = some c ∧ 20070701 ≤ c)

/-- 서명·날인한 사람이 협약 체결 권한이 있다(제29조 제1항·제3항). -/
def SignerOk (s : Signer) : Prop := s = .representative ∨ s = .delegated

/-- 단체협약의 방식과 체결권한 요건을 갖췄다. 협약의 내용이 유효하다는 뜻은 아니다.
합의가 노사협의회에서 이루어졌다는 사정은 요건이 아니다(2016다205908). -/
def FormMet (w : World) : Prop :=
  w.written = some true ∧
  (∃ s, w.unionSign = some s ∧ SignOk w s) ∧ (∃ s, w.employerSign = some s ∧ SignOk w s) ∧
  (∃ s, w.unionSigner = some s ∧ SignerOk s) ∧ (∃ s, w.employerSigner = some s ∧ SignerOk s)

/-- 단체협약의 방식이나 체결권한에 흠이 있다(서면이 아님, 한쪽의 서명·날인이 없음, 권한 없는 사람이 서명·날인함). -/
def FormDefect (w : World) : Prop :=
  w.written = some false ∨ w.unionSign = some .missing ∨ w.employerSign = some .missing ∨
  w.unionSigner = some .unauthorized ∨ w.employerSigner = some .unauthorized

theorem form_exclusive (w : World) : ¬ (FormMet w ∧ FormDefect w) := by
  rintro ⟨⟨hw, ⟨s, hs, so⟩, ⟨t, ht, to⟩, ⟨a, ha, ao⟩, ⟨b, hb, bo⟩⟩, h⟩
  rcases h with h | h | h | h | h
  · simp [hw] at h
  · rw [hs] at h; cases h; simp [SignOk] at so
  · rw [ht] at h; cases h; simp [SignOk] at to
  · rw [ha] at h; cases h; simp [SignerOk] at ao
  · rw [hb] at h; cases h; simp [SignerOk] at bo

/-! ## 제32조: 유효기간의 상한과 만료 뒤의 효력 -/

/-- 유효기간의 상한(개월). 체결일로 버전을 정한다.
* 2021. 7. 6. 시행 법률 제17864호: 3년. 부칙 제2조에 따라 그 전에 체결한 협약은 종전 규정에 따른다.
* 1997. 3. 13. 법률 제5310호: 2년.
* 1987. 11. 28.부터 그 전까지(구 노동조합법 제35조): 임금 1년, 그 밖에는 2년. 조문은 보지 못했고 92다27102가 인용한 내용이다.
* 그 전에 체결한 협약은 버전을 확인하지 못해 정하지 않는다. -/
def capMonths (w : World) (c : Date) : Option Nat :=
  if 20210706 ≤ c then some 36
  else if 19970313 ≤ c then some 24
  else if 19871128 ≤ c then
    match w.wageAgreement with
    | some true => some 12
    | some false => some 24
    | none => none
  else none

/-- 법정 상한이 `x` 바로 앞에서 끝난다(`x`는 시작일에 상한 개월을 더한 날). -/
def CapEnd (w : World) (x : Date) : Prop :=
  ∃ s c m, w.termStart = some s ∧ w.concludedOn = some c ∧ capMonths w c = some m ∧ x = addMonths s m

/-- 문제 된 날에 본래의 유효기간이 지났다. 정한 기간이 상한을 넘으면 상한에서 끝난다(제2항).
상한의 끝 날(시작일의 응당일)은 첫날을 세는지에 따라 달라져 지났다고도 안 지났다고도 하지 않는다. -/
def TermOver (w : World) (t : Date) : Prop :=
  (∃ e, w.agreedEnd = some e ∧ e < t) ∨ (∃ x, CapEnd w x ∧ x < t) ∨ w.termExpired = some true

/-- 문제 된 날이 본래의 유효기간 안이다. -/
def InTerm (w : World) : Prop :=
  ∃ t, w.atDate = some t ∧
    (w.termExpired = some false ∨
     (∃ x, CapEnd w x ∧ t < x ∧ ((∃ e, w.agreedEnd = some e ∧ t ≤ e) ∨ w.termUnset = some true)))

/-- 해지 통고 뒤 효력이 없어지기까지의 기간(개월). 1998. 5. 1. 시행 법률 제5511호부터 6월(제3항 단서).
그 전의 통고(부칙 제2조로 종전 규정에 따른다)는 조문을 보지 못해 정하지 않는다. -/
def noticeMonths (n : Date) : Option Nat := if 19980501 ≤ n then some 6 else none

/-- 해지 통고로 `t`에 이미 실효되었다. 통고한 날의 6월 뒤 응당일부터 효력이 없다(2012다71138: 2010. 2. 1. 통고 → 2010. 8. 1. 실효). -/
def NoticeDone (w : World) (t : Date) : Prop :=
  ∃ n m, w.noticeOn = some n ∧ noticeMonths n = some m ∧ addMonths n m ≤ t

/-- 해지 통고가 없었거나, 통고한 때부터 6월이 지나지 않았다. -/
def NoticePending (w : World) (t : Date) : Prop :=
  w.noticeGiven = some false ∨ ∃ n m, w.noticeOn = some n ∧ noticeMonths n = some m ∧ t < addMonths n m

/-- 효력만료일부터 3월이 지났다(제3항 본문). -/
def ThreeMonthsOver (w : World) (t : Date) : Prop :=
  (∃ e, w.agreedEnd = some e ∧ addMonths e 3 < t) ∨ (∃ x, CapEnd w x ∧ addMonths x 3 < t)

/-- 효력만료일부터 3월 안이다. 정한 만료일이 상한 안일 때만 그날부터 센다. -/
def ThreeMonthsLeft (w : World) (t : Date) : Prop :=
  ∃ e x, w.agreedEnd = some e ∧ CapEnd w x ∧ e < x ∧ t ≤ addMonths e 3

/-- 문제 된 날에 단체협약이 효력이 있다.
* 본래의 유효기간 안이다. 그 안에 새 협약으로 바뀌지 않았어야 한다.
* 제3항 본문: 별도 약정이 없고 교섭을 계속했으나 새 협약이 없으면 만료일부터 3월까지.
* 제3항 단서: 새 협약이 체결될 때까지 이어진다는 약정이 있으면 해지로 실효될 때까지.
  [법리] 이때 3월(91누8364, 92다27102)이나 상한 2년(2012다71138)으로 제한되지 않는다.
* 정해진 날까지의 연장 약정: [법리] 3월로 제한되지 않는다(91누8364). -/
def InForce (w : World) : Prop :=
  w.newAgreement = some false ∧
  (InTerm w ∨ ∃ t, w.atDate = some t ∧ TermOver w t ∧
    ((w.ext = some .noClause ∧ w.bargaining = some true ∧ ThreeMonthsLeft w t) ∨
     (w.ext = some .openEnded ∧ NoticePending w t) ∨
     (∃ u, w.ext = some (.fixedUntil u) ∧ t ≤ u)))

/-- 문제 된 날에 단체협약이 실효되어 있다. 별도 약정의 유무를 판결문이 말하지 않으면 서지 않는다. -/
def Lapsed (w : World) : Prop :=
  ∃ t, w.atDate = some t ∧ TermOver w t ∧
    ((w.ext = some .noClause ∧ (w.bargaining = some false ∨ ThreeMonthsOver w t)) ∨
     (w.ext = some .openEnded ∧ (NoticeDone w t ∨ w.newAgreement = some true)) ∨
     (∃ u, w.ext = some (.fixedUntil u) ∧ u < t))

/-- [법리] 해지권을 배제하는 노사 합의는 제32조 제3항 단서(강행규정)에 어긋나 효력이 없다(2013두3160).
그래서 `Lapsed`·`InForce`에는 해지권을 제한한 약정이 조건으로 들어 있지 않다. -/
theorem lapsed_of_notice (w : World) (t n : Date) (ht : w.atDate = some t) (ho : TermOver w t)
    (he : w.ext = some .openEnded) (hn : w.noticeOn = some n) (hd : 19980501 ≤ n) (h6 : addMonths n 6 ≤ t) :
    Lapsed w :=
  ⟨t, ht, ho, Or.inr (Or.inl ⟨he, Or.inl ⟨n, 6, hn, by simp [noticeMonths, hd], h6⟩⟩)⟩

/-! ## 제33조와 실효 뒤의 근로조건 -/

/-- 개별적인 노동조건에 관한 조항이다. -/
def Individual (c : Clause) : Prop :=
  c = .wage ∨ c = .hours ∨ c = .severance ∨ c = .dismissal ∨ c = .contractRenewal ∨ c = .otherIndividual

/-- 단체협약이 실효된 뒤다. -/
def AfterLapse (w : World) : Prop := Lapsed w ∨ w.lapseUndisputed = some true

/-- [법리] 단체협약이 실효되어도 개별적인 노동조건에 관한 부분은 근로계약의 내용으로 남아, 이를 바꾸는 새 단체협약·취업규칙이나
개별 동의가 없는 한 사용자와 근로자를 규율한다. -/
def Persists (w : World) : Prop :=
  AfterLapse w ∧ (∃ c, w.clause = some c ∧ Individual c) ∧ w.after = some .unchanged

/-- [법리] 실효 뒤에는 그 조항이 더는 규율하지 않는다: 전임자 등 집단적 노사관계 조항이거나, 새 규범·동의로 바뀌었거나,
노사가 정한 조건·기한이 찼다. -/
def NotPersists (w : World) : Prop :=
  AfterLapse w ∧
  (w.clause = some .unionOfficer ∨ w.clause = some .unionFacility ∨ w.after = some .replaced ∨ w.after = some .expiredByTerms)

theorem persist_exclusive (w : World) : ¬ (Persists w ∧ NotPersists w) := by
  rintro ⟨⟨_, ⟨c, hc, hi⟩, ha⟩, ⟨_, h⟩⟩
  rcases h with h | h | h | h
  · rw [hc] at h; cases h; simp [Individual] at hi
  · rw [hc] at h; cases h; simp [Individual] at hi
  · simp [ha] at h
  · simp [ha] at h

/-! ## 제35조: 일반적 구속력 (1997. 3. 13. 전에는 구 노동조합법 제37조) -/

/-- 상시 사용되는 동종의 근로자 반수 이상이 그 단체협약의 적용을 받는다. 정확히 반이면 충족한다. -/
def HalfMet (w : World) : Prop :=
  w.halfFound = some true ∨ ∃ n c, w.sameKindTotal = some n ∧ w.covered = some c ∧ n ≤ 2 * c

/-- 반수에 이르지 못한다. -/
def HalfFail (w : World) : Prop :=
  w.halfFound = some false ∨ ∃ n c, w.sameKindTotal = some n ∧ w.covered = some c ∧ 2 * c < n

/-- [법리] 그 근로자가 동종의 근로자다: 단체협약의 적용이 예상되는 사람이다.
적용범위가 특정되지 않았거나 조항이 모든 직종에 공통이면 사업장의 모든 근로자가 동종이다(92누13189). -/
def SameKind (w : World) : Prop :=
  w.eligible = some true ∨ w.scopeAll = some true

/-- 단체협약이 그 비조합원에게도 적용된다. -/
def Extended (w : World) : Prop := HalfMet w ∧ SameKind w

/-- 단체협약이 그 비조합원에게 확장 적용되지 않는다: 반수 미달이거나, 단체협약상 조합원 자격이 없어 적용이 예정되지 않은 사람이다. -/
def NotExtended (w : World) : Prop := HalfFail w ∨ w.eligible = some false

/-! ## 제41조 제1항: 찬반투표 -/

/-- 투표에 부친 조합원의 범위가 쟁의행위의 단위와 맞는다.
[법리] 지역별·산업별·업종별 노동조합의 지부·지회만의 쟁의행위는 그 지부·지회 조합원의 과반수 찬성이면 된다. -/
def VoteUnitOk (w : World) : Prop := ∃ u, w.strikeUnit = some u ∧ w.voteUnit = some u

/-- 조합원(투표자가 아니라 조합원 전체) 과반수가 찬성했다. 정확히 반이면 과반수가 아니다. -/
def MajorityYes (w : World) : Prop :=
  w.majorityFound = some true ∨ ∃ n y, w.members = some n ∧ w.yes = some y ∧ n < 2 * y

/-- 조합원 과반수가 찬성하지 않았다. -/
def MajorityNo (w : World) : Prop :=
  w.majorityFound = some false ∨ ∃ n y, w.members = some n ∧ w.yes = some y ∧ 2 * y ≤ n

/-- 찬반투표 절차를 거쳤다. -/
def VoteOk (w : World) : Prop := w.voteHeld = some true ∧ VoteUnitOk w ∧ MajorityYes w

/-- 찬반투표 절차를 거치지 않았다(투표를 안 했거나 과반수 찬성이 없거나, 노동조합 전체의 쟁의행위를 일부 지부의 투표로 정했거나,
2011. 7. 1. 이후 교섭대표노동조합의 쟁의행위를 참여한 노동조합 전체 조합원의 투표로 정하지 않았다). -/
def VoteDefect (w : World) : Prop :=
  w.voteHeld = some false ∨ MajorityNo w ∨ (w.strikeUnit = some .whole ∧ w.voteUnit = some .branch) ∨
  (w.strikeUnit = some .joint ∧ (w.voteUnit = some .whole ∨ w.voteUnit = some .branch) ∧
    ∃ s, w.strikeOn = some s ∧ 20110701 ≤ s)

/-! ## 제45조 제2항, 제54조, 제63조: 조정의 전치 -/

/-- 조정기간(일). 신청이 있은 날부터 일반사업 10일, 공익사업 15일(제54조 제1항). -/
def mediationDays (pub : Bool) : Nat := if pub then 15 else 10

/-- 쟁의행위 전에 조정절차를 거쳤다.
* 1997. 3. 13.부터: 조정이 끝났거나, 조정기간 안에 끝나지 않고 기간이 지났다(제2항 단서).
  [법리] 노동위원회가 조정결정을 하지 않고 끝난 경우도 거친 것이다(2000도2871, 2004도746).
* 그 전(구 노동쟁의조정법): 신고와 냉각기간. -/
def MediationDone (w : World) : Prop :=
  ∃ s, w.strikeOn = some s ∧
    ((19970313 ≤ s ∧ (w.mediationClosed = some true ∨
        ∃ a p, w.mediationOn = some a ∧ w.publicService = some p ∧ dayNum a + mediationDays p < dayNum s)) ∨
     (s < 19970313 ∧ w.coolingMet = some true))

/-- 쟁의행위 전에 조정절차(1997. 3. 13. 전에는 냉각기간)를 거치지 않았다. -/
def MediationMissing (w : World) : Prop :=
  ∃ s, w.strikeOn = some s ∧
    ((19970313 ≤ s ∧ w.mediationClosed = some false) ∨ (s < 19970313 ∧ w.coolingMet = some false))

/-- 쟁의행위가 찬반투표와 조정(냉각기간)의 절차에서 정당성을 잃지 않는다. 목적·수단의 정당성은 말하지 않는다.
[법리] 조정절차를 거치지 않은 것만으로는 정당성을 잃지 않고, 부당한 결과를 초래할 우려가 있는지를 본다.
투표를 조정절차가 끝나기 전에 했다는 사정도 흠이 아니다(2019두40345). -/
def ProcedureOk (w : World) : Prop :=
  VoteOk w ∧ (MediationDone w ∨ (MediationMissing w ∧ ¬ w.undueHarm))

/-- 쟁의행위가 절차의 흠으로 정당성을 잃는다.
[법리] 찬반투표를 거치지 않은 쟁의행위는 그 절차를 따를 수 없는 객관적인 사정이 없는 한 정당성을 잃는다(99도4837). -/
def ProcedureBad (w : World) : Prop :=
  (VoteDefect w ∧ ¬ w.unavoidable) ∨ (MediationMissing w ∧ w.undueHarm)

/-- 중재에 회부된 날부터 15일간의 쟁의행위 금지(제63조)에 어긋난다. 첫날을 세지 않으면 하루 뒤까지이나, 확실한 날까지만 정한다. -/
def ArbitrationBan (w : World) : Prop :=
  ∃ r s, w.arbitrationOn = some r ∧ w.strikeOn = some s ∧ r ≤ s ∧ dayNum s < dayNum r + 15

/-! ## 제46조: 직장폐쇄 -/

/-- 노동조합이 쟁의행위를 개시한 이후의 직장폐쇄다(제1항). 같은 날이면 순서를 법원이 인정해야 한다. -/
def StrikeFirst (w : World) : Prop :=
  w.lockoutAfterStrike = some true ∨ ∃ s l, w.actionStart = some s ∧ w.lockoutOn = some l ∧ s < l

/-- 쟁의행위 개시 전의 (선제적) 직장폐쇄다. -/
def Preemptive (w : World) : Prop :=
  w.lockoutAfterStrike = some false ∨ ∃ s l, w.actionStart = some s ∧ w.lockoutOn = some l ∧ l < s

/-- [법리] 개시는 정당했으나, 근로자가 쟁의행위를 중단하고 진정으로 복귀 의사를 표시한 뒤에도 계속되어 공격적 직장폐쇄로 변질되었다. -/
def Turned (w : World) : Prop :=
  w.strikeStopped = some true ∧ w.returnDeclared = some true ∧ w.lockoutKept = some true ∧ w.genuineReturn ∧ w.aggressive

/-- 문제 된 기간의 직장폐쇄가 정당하다. -/
def LockoutLawful (w : World) : Prop := StrikeFirst w ∧ w.defensive

/-- 문제 된 기간의 직장폐쇄가 정당하지 않다. -/
def LockoutUnlawful (w : World) : Prop := Preemptive w ∨ ¬ w.defensive ∨ Turned w

/-- [법리] 정당한 직장폐쇄이면 그 기간의 임금 지급의무를 면한다. -/
def WageExempt (w : World) : Prop := w.lockoutWage = some true ∧ LockoutLawful w

/-- [법리] 정당하지 않은 직장폐쇄이면 원칙적으로 그 기간의 임금 지급의무를 면하지 못한다. -/
def WageDue (w : World) : Prop := w.lockoutWage = some true ∧ LockoutUnlawful w

/-- [법리] 정당한 직장폐쇄 뒤 퇴거 요구를 받고도 사업장에 머물면 퇴거불응이 된다. -/
def MustLeave (w : World) : Prop :=
  LockoutLawful w ∧ w.evictionAsked = some true ∧ w.stayed = some true ∧ w.place = some .workplace

/-- [법리] 직장폐쇄가 정당하지 않으면, 적법하게 점거하던(평소 출입이 허용된) 근로자가 퇴거에 응하지 않거나 들어가도 죄가 되지 않는다. -/
def MayStay (w : World) : Prop := LockoutUnlawful w ∧ w.entryLawful = some true

/-- [법리] 직장폐쇄가 정당해도, 생산시설 점거 우려 등 제한할 합리적 이유가 없으면 노조사무실 출입은 허용해야 한다. -/
def OfficeOpen (w : World) : Prop := LockoutLawful w ∧ w.place = some .unionOffice ∧ ¬ w.occupationRisk

/-! ## 제29조의2: 교섭창구 단일화 (2011. 7. 1. 시행, 법률 제9930호) -/

/-- [법리] 교섭대표 자율결정기간(개별교섭 동의 기한)의 기산일: 이의가 없으면 공고기간이 끝난 날, 노동위원회의 결정이 있으면
그 결정이 송달된 날(시행령 제14조의5·제14조의6 제1항). -/
def BaseDay (w : World) (b : Date) : Prop :=
  w.decisionServedOn = some b ∨ (w.objected = some false ∧ w.noticeEndOn = some b)

/-- 사용자의 개별교섭 동의가 기한(기산일부터 14일이 되는 날) 안에 있어 단일화 절차 없이 교섭한다(제1항 단서). -/
def IndividualTalks (w : World) : Prop :=
  (∃ n, w.unions = some n ∧ 2 ≤ n) ∧ ∃ b c, BaseDay w b ∧ w.consentOn = some c ∧ dayNum c ≤ dayNum b + 14

/-- 개별교섭 동의가 기한을 넘겼다. -/
def ConsentLate (w : World) : Prop :=
  ∃ b c, BaseDay w b ∧ w.consentOn = some c ∧ dayNum b + 14 < dayNum c

/-- [법리] 부칙 제4조: 단일화 규정의 시행일(2010. 1. 1.이 아니라 2011. 7. 1.) 당시 단체교섭 중이던 노동조합은
교섭당사자의 지위를 유지해 단일화 절차 없이 교섭을 계속할 수 있다(2012마858).
2009. 12. 31. 이미 노동조합이 둘 이상이던 사업(장)은 부칙 제6조로 2012. 7. 1.부터 적용한다. 그곳에서 2012. 7. 1.을 기준으로 삼는지는
판결을 보지 못해 옮기지 않았다. -/
def TalksKept (w : World) : Prop :=
  ∃ a b, w.talksFrom = some a ∧ w.talksThrough = some b ∧ a ≤ 20110701 ∧ 20110701 ≤ b

/-- 교섭대표노동조합의 지위를 얻었다. 노동조합이 둘 이상이고 결정 절차를 거쳤다. -/
def RepStatus (w : World) : Prop := (∃ n, w.unions = some n ∧ 2 ≤ n) ∧ w.repChosen = some true

/-- [법리] 노동조합이 하나뿐이면 단일화 절차를 형식적으로 거쳤어도 교섭대표노동조합의 지위를 얻지 못한다(2016두36956). -/
def NoRepStatus (w : World) : Prop := w.unions = some 1 ∨ w.repChosen = some false

/-! ## 제29조의4: 공정대표의무

제29조의3 제2항(교섭단위 분리)의 "분리할 필요"는 근로조건의 차이·고용형태·교섭 관행을 종합한 평가이고 그것이 곧 결론이라
규칙으로 옮기지 않았다. 그 쟁점은 미증명으로 둔다. -/

/-- [법리] 교섭대표노동조합에 상시 사무실을 주면서 다른 노동조합에는 물리적 한계·비용 부담을 이유로, 또는 일시적 시설 이용 기회만
주고, 사무실을 주지 않은 것에는 합리적 이유가 없다(2017다218642). -/
def OfficeDenied (w : World) : Prop :=
  w.officeToRep = some true ∧ w.officeToOther = some false ∧ ∃ e, w.officeExcuse = some e

/-- 단일화 절차에 참여한 다른 노동조합(조합원)을 합리적 이유 없이 차별했다. -/
def FairBreach (w : World) : Prop :=
  w.participated = some true ∧ ((w.differed = some true ∧ ¬ w.justified) ∨ OfficeDenied w)

/-- 문제 된 그 일이 공정대표의무 위반이 아니다. 다르게 대하지 않았거나, 합리적 이유가 있거나,
[법리] 잠정합의안에 대한 교섭대표노동조합의 찬반투표에 참여시키지 않은 것뿐이다(2017다263192). -/
def FairKept (w : World) : Prop :=
  w.differed = some false ∨ (w.differed = some true ∧ w.justified) ∨ w.treatment = some .ratificationVote

/-- 시정 요청이 차별 행위가 있은 날부터 3개월 이내다(제29조의4 제2항). -/
def RemedyTimely (w : World) : Prop :=
  ∃ a r, w.discrimOn = some a ∧ w.remedyOn = some r ∧ a ≤ r ∧ r ≤ addMonths a 3

/-- 시정 요청이 3개월을 넘겼다. -/
def RemedyLate (w : World) : Prop :=
  ∃ a r, w.discrimOn = some a ∧ w.remedyOn = some r ∧ addMonths a 3 < r

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  concludedOn := none
  written := none
  unionSign := none
  employerSign := none
  unionSigner := none
  employerSigner := none
  wageAgreement := none
  termStart := none
  agreedEnd := none
  termUnset := none
  termExpired := none
  atDate := none
  ext := none
  bargaining := none
  newAgreement := none
  noticeOn := none
  noticeGiven := none
  lapseUndisputed := none
  clause := none
  after := none
  sameKindTotal := none
  covered := none
  halfFound := none
  eligible := none
  scopeAll := none
  strikeOn := none
  strikeUnit := none
  voteHeld := none
  voteUnit := none
  members := none
  yes := none
  majorityFound := none
  mediationOn := none
  publicService := none
  mediationClosed := none
  coolingMet := none
  arbitrationOn := none
  unavoidable := False
  undueHarm := False
  actionStart := none
  lockoutOn := none
  lockoutAfterStrike := none
  strikeStopped := none
  returnDeclared := none
  lockoutKept := none
  lockoutWage := none
  evictionAsked := none
  stayed := none
  place := none
  entryLawful := none
  defensive := False
  genuineReturn := False
  aggressive := False
  occupationRisk := False
  unions := none
  noticeEndOn := none
  objected := none
  decisionServedOn := none
  consentOn := none
  talksFrom := none
  talksThrough := none
  repChosen := none
  participated := none
  treatment := none
  differed := none
  officeToRep := none
  officeToOther := none
  officeExcuse := none
  discrimOn := none
  remedyOn := none
  justified := False

/-! ## 시험: 날짜 경계와 반례 -/

section Tests

/-- 서명만 있는 협약: 2007. 6. 30.에는 서지 않고 2007. 7. 1.부터 방식을 갖춘다. -/
example : SignOk { World.base with concludedOn := some 20070701 } .signOnly := by simp [SignOk]
example : ¬ SignOk { World.base with concludedOn := some 20070630 } .signOnly := by simp [SignOk]

/-- 상한: 2021. 7. 5.까지 체결하면 2년, 7. 6.부터 3년. -/
example : capMonths World.base 20210705 = some 24 := by decide
example : capMonths World.base 20210706 = some 36 := by decide
/-- 1997. 3. 12. 체결한 임금협약은 1년, 임금인지 모르면 정하지 않는다. -/
example : capMonths { World.base with wageAgreement := some true } 19970312 = some 12 := by decide
example : capMonths World.base 19970312 = none := by decide

/-- 월말: 11. 30.의 3개월 뒤는 2월 말일로 끝난다. -/
example : 20210228 ≤ addMonths 20201130 3 ∧ addMonths 20201130 3 < 20210301 := by decide

/-- 해지 통고 2010. 2. 1.: 2010. 7. 31.에는 효력이 있고 8. 1.에는 실효되어 있다(2012다71138의 날짜와 같다). -/
def noticeWorld (t : Date) : World :=
  { World.base with termExpired := some true, ext := some .openEnded, newAgreement := some false,
                    noticeOn := some 20100201, atDate := some t }
example : InForce (noticeWorld 20100731) :=
  ⟨rfl, Or.inr ⟨_, rfl, Or.inr (Or.inr rfl), Or.inr (Or.inl ⟨rfl, Or.inr ⟨_, 6, rfl, by decide, by decide⟩⟩)⟩⟩
example : Lapsed (noticeWorld 20100801) :=
  ⟨_, rfl, Or.inr (Or.inr rfl), Or.inr (Or.inl ⟨rfl, Or.inl ⟨_, 6, rfl, by decide, by decide⟩⟩)⟩

/-- 반수: 100명 중 50명이면 충족, 49명이면 미달. -/
example : HalfMet { World.base with sameKindTotal := some 100, covered := some 50 } := Or.inr ⟨100, 50, rfl, rfl, by decide⟩
example : HalfFail { World.base with sameKindTotal := some 100, covered := some 49 } := Or.inr ⟨100, 49, rfl, rfl, by decide⟩
/-- 찬반투표의 과반수: 102명 중 53명 찬성은 과반수, 51명은 아니다. -/
example : MajorityYes { World.base with members := some 102, yes := some 53 } := Or.inr ⟨102, 53, rfl, rfl, by decide⟩
example : MajorityNo { World.base with members := some 102, yes := some 51 } := Or.inr ⟨102, 51, rfl, rfl, by decide⟩

/-- 조정기간: 일반사업에서 3. 1. 신청이면 3. 11.까지이고 3. 12.부터 조정을 거친 것이 된다. -/
example : dayNum 20200301 + mediationDays false < dayNum 20200312 := by decide
example : ¬ dayNum 20200301 + mediationDays false < dayNum 20200311 := by decide

/-- 개별교섭 동의 기한: 2012. 2. 7. 송달이면 2. 21.까지. -/
example : dayNum 20120221 ≤ dayNum 20120207 + 14 := by decide
example : ¬ dayNum 20120222 ≤ dayNum 20120207 + 14 := by decide

/-- 반례: 아무것도 말하지 않은 판결에서는 부정 결론이 하나도 나오지 않는다. -/
example : ¬ FormDefect World.base := by simp [FormDefect, World.base]
example : ¬ Lapsed World.base := by simp [Lapsed, World.base]
example : ¬ NotPersists World.base := by simp [NotPersists, World.base]
example : ¬ NotExtended World.base := by simp [NotExtended, HalfFail, World.base]
example : ¬ ProcedureBad World.base := by
  simp [ProcedureBad, VoteDefect, MajorityNo, MediationMissing, World.base]
example : ¬ ArbitrationBan World.base := by simp [ArbitrationBan, World.base]
example : ¬ NoRepStatus World.base := by simp [NoRepStatus, World.base]
example : ¬ ConsentLate World.base := by simp [ConsentLate, World.base]
example : ¬ FairBreach World.base := by simp [FairBreach, World.base]
example : ¬ RemedyLate World.base := by simp [RemedyLate, World.base]

end Tests

end VJK.Labor.CollectiveAgreement
