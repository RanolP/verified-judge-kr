import VerifiedJudgeKr.Basic

/-!
# 대손금·대손충당금 (법인세법 제19조의2·제34조, 구 법 제14조; 시행령 제19조의2·제61조, 구 영 제21조·제62조)

조문 원문은 싣지 않는다. 참조는 `data/statutes/법인세법/` 아래 index.tsv와 `docs/cit34/rules.json`,
버전표는 `docs/cit34/versions.md`, 설계 판단은 `docs/cit34/rules_notes.md`.

* 대손금을 인정하지 않는 쪽의 목표는 `¬ LossDeductible`, 인정하는 쪽은 본문 요건(`GroundMet`, `LossBody`)이다.
  본문 목표는 제외 채권이 아니라는 것까지 말하지 않는다("없다"를 전제로 받지 않는다).
* 판결이 적지 않은 사항은 증명에 쓰지 않는다. 기본값은 모델(무모순) 확인에만 쓴다.
-/

namespace VJK.CIT.BadDebt

/-- 문제된 대손 사유의 유형. -/
inductive Ground
  /-- 청구권 소멸형: 소멸시효 완성, 정리(회생)·화의 인가에 따른 회수불능 확정, 경매취소 압류채권 등. -/
  | extinct
  /-- 채무자의 파산·강제집행·형의 집행·사업의 폐지·사망·실종·행방불명·국세결손처분 등으로 회수할 수 없음. -/
  | insolvency
  /-- 부도발생일부터 6월 이상 지난 수표·어음상 채권. -/
  | dishonor
  /-- 국세결손처분을 받은 채무자에 대한 채권(영 제62조 제1항 제10호, 대통령령 제15970호부터). 저당권 설정분은 제외. -/
  | taxDeficit
  /-- 판결문이 유형을 말하지 않는다. -/
  | unspecified
  deriving Repr, DecidableEq

/-- 채권의 종류(대손충당금 설정대상). -/
inductive Claim
  | trade | loan | noteOrDue | tortDamages | other
  deriving Repr, DecidableEq

structure World where
  /-- 문제된 사업연도(개시일이 속하는 해). 판결문이 "○○ 사업연도"라고만 적을 때 쓴다. -/
  fiscalYear : Option Nat
  /-- [평가] 영 제62조 제1항 제10호(영 제19조의2 제1항 제10호)가 시행 중인 사업연도다. 사업연도를 알 수 없을 때만 쓴다. -/
  taxDeficitInForce : Prop
  /-- 다투는 사업연도 종료일. -/
  periodEnd : Option Date
  ground : Ground
  claim : Claim
  /-- 그 채권은 처음부터 없는 것을 허위로 계상한 것이다(사실). -/
  fictitious : Bool
  /-- 그 사업연도 결산에서 대손금으로 계상했다. -/
  booked : Bool
  /-- 부도발생일부터 6월 이상 지났다. -/
  dishonorSixMonths : Bool
  /-- 채무자 재산에 저당권을 설정하고 있다. -/
  mortgage : Bool
  /-- 채무보증으로 인하여 발생한 구상채권이다. -/
  guarantee : Bool
  guaranteeDate : Option Date
  /-- 특수관계가 소멸한 날. -/
  relationEnded : Option Date
  /-- 특수관계를 따질 기준일(대손사유 발생일 또는 채권 처분일). -/
  eventDate : Option Date
  /-- 그 가지급금을 지급한 날. -/
  advanceDate : Option Date
  /-- 피합병법인이 채권을 가지고 있었고 합병으로 승계했다. -/
  succeededByMerger : Bool
  /-- 합병(분할)한 날. -/
  mergerDate : Option Date
  /-- 피합병법인이 그 채권에 대손충당금을 설정했다. -/
  predecessorReserved : Bool
  /-- 당해 법인이 대손충당금을 손금으로 계상했다. -/
  reserveBooked : Bool
  /-- 채권을 대손처리(장부에서 제각)했다. -/
  writtenOff : Bool
  /-- 영 제61조 제2항의 금융기관이다. -/
  financial : Bool
  /-- 과세관청이 결산 때 쓴 적립방법(과 그 대상 채권)에 묶어 한도를 계산했다. -/
  officeBoundToBookingMethod : Bool
  -- 평가적 원시 술어
  /-- [평가] 그 사업연도에 회수할 수 없다는 것이 객관적으로 확정되었다. -/
  confirmedUncollectible : Prop
  /-- [평가] 청구권이 법적으로 소멸하는 사유가 생겼다. -/
  extinguished : Prop
  /-- [평가] 그 채무보증이 시행령이 예외로 열거한 유형이다. -/
  listedGuarantee : Prop
  /-- [평가] 채무자가 특수관계 있는 자다. -/
  related : Prop
  /-- [평가] 그 자금 제공(회수 지연 포함)이 법인의 업무와 관련 있다. -/
  businessRelated : Prop
  /-- [평가] 채권 회수를 늦춘 데 정당한 사유가 있다. -/
  delayJustified : Prop
  /-- [평가][법리] 대손사유 발생(처분) 당시가 아닌 때를 기준으로 특수관계를 볼 특별한 사정이 있다(2014두2256 s29의 유보). -/
  relationTimeException : Prop
  /-- [평가] 합병 당시 이미 회수불능이 객관적으로 확정되어 있었다. -/
  confirmedBeforeMerger : Prop

/-- 1999. 1. 1. 이후 최초로 채무보증한 분의 구상채권은 대손금으로 손금에 산입하지 않는다
(법 제34조 제3항 제1호·제19조의2 제2항 제1호, 법률 제5581호 부칙 제6조 제3항).
[법리 listed_guarantee] 예외는 시행령이 열거한 유형에 한한다(2013두17534. 구 영 제61조 제4항이 "다음 각호의 채무보증을 말한다"고 정한다). -/
def GuaranteeExcluded (w : World) : Prop :=
  w.guarantee = true ∧ ¬ w.listedGuarantee ∧ ∃ d, w.guaranteeDate = some d ∧ 19990101 ≤ d

/-- 특수관계가 기준일에도 있다. [법리 relation_time] 대손사유 발생(처분) 전에 특수관계가 소멸했으면 제외 규정을 적용하지 않는다
(2012두6247, 2014두2256). 뒤의 판결이 "특별한 사정이 없는 한"이라고 유보하므로 다른 때를 기준으로 볼 사정은 `relationTimeException`으로 남긴다. -/
def RelatedAtEvent (w : World) : Prop :=
  w.related ∧ (w.relationTimeException ∨ ¬ ∃ r e, w.relationEnded = some r ∧ w.eventDate = some e ∧ r < e)

/-- 특수관계자에게 업무와 관련 없이 지급한 가지급금(법 제28조 제1항 제4호 나목, 제34조 제3항 제2호·제19조의2 제2항 제2호).
대손금·대손충당금의 제외는 1999. 1. 1. 이후 지급분부터다(법률 제5581호 부칙 제6조 제3항).
[법리] 정당한 사유 없이 회수를 늦춘 채권도 가지급한 것과 같다(2007두23309). -/
def AdvanceExcluded (w : World) : Prop :=
  RelatedAtEvent w ∧ ¬ w.businessRelated ∧ ¬ w.delayJustified ∧ ∃ d, w.advanceDate = some d ∧ 19990101 ≤ d

/-- 합병등기일이 속하는 사업연도까지 계상하지 않은 회수불능채권은 피합병법인의 손금이다(영 제62조 제4항, 제19조의2
제4항). 합병법인의 손금이 아니다. 청구권 소멸형이 아닌 사유(파산 등·부도)에만 적용하고, 2007. 2. 28. 이후 합병분부터다
(대통령령 제19891호 부칙 제12조 제2항). -/
def MergerExcluded (w : World) : Prop :=
  w.succeededByMerger = true ∧ w.confirmedBeforeMerger ∧ (w.ground = .insolvency ∨ w.ground = .dishonor ∨ w.ground = .taxDeficit) ∧
  ∃ d, w.mergerDate = some d ∧ 20070228 ≤ d

/-- 국세결손처분 대손사유가 삭제되기 전의 사업연도임이 분명하다. 대통령령 제24357호(2013. 2. 15.)가 지웠고 부칙 제2조로
2013. 1. 1. 이후 개시 사업연도부터 적용한다. 사업연도는 1년을 넘지 않으므로 종료일이 2013. 1. 1. 전이면 분명하다. -/
def TaxDeficitBeforeRepeal (w : World) : Prop :=
  (∃ y, w.fiscalYear = some y ∧ y ≤ 2012) ∨ (∃ d, w.periodEnd = some d ∧ d < 20130101)

/-- 삭제 뒤의 사업연도임이 분명하다(종료일이 2013. 12. 31. 이후면 개시일은 2013. 1. 1. 이후다). -/
def TaxDeficitRepealed (w : World) : Prop :=
  (∃ y, w.fiscalYear = some y ∧ 2013 ≤ y) ∨ (∃ d, w.periodEnd = some d ∧ 20131231 ≤ d)

/-- 대손 사유: 법 제34조 제2항·영 제62조 제1항(뒤에 제19조의2 제1항). 부도발생일부터 6월 이상 지난 수표·어음상 채권(제9호)과
국세결손처분을 받은 채무자에 대한 채권(제10호)은 회수불능을 따로 묻지 않는다. 저당권 설정분의 제외는 `LossDeductible`에 둔다. -/
def GroundMet (w : World) : Prop :=
  match w.ground with
  | .extinct => w.extinguished
  | .insolvency => w.confirmedUncollectible
  | .dishonor => w.dishonorSixMonths = true
  | .taxDeficit => TaxDeficitBeforeRepeal w ∨ (¬ TaxDeficitRepealed w ∧ w.taxDeficitInForce)
  | .unspecified => w.confirmedUncollectible

/-- 귀속 사업연도. 청구권 소멸형이 아니면 손금으로 계상한 사업연도의 손금이다(영 제62조 제3항, 제19조의2 제3항).
[법리 booking] 1998년 이전에도 같다(2001두489, 2002두7227). -/
def TimingOk (w : World) : Prop := w.ground = .extinct ∨ w.booked = true

/-- 대손금의 본문 요건. -/
def LossBody (w : World) : Prop := GroundMet w ∧ TimingOk w

/-- 그 법인의 그 사업연도 손금에 산입되는 대손금. 대손금은 법인이 가진 채권 가운데 회수할 수 없는 것이므로(구 영 제21조, 법 제34조 제2항,
제19조의2 제1항) [법리 fictitious_claim] 처음부터 없는 채권을 허위로 계상한 것은 들지 않는다(2003두6870). -/
def LossDeductible (w : World) : Prop :=
  w.fictitious = false ∧ ¬ GuaranteeExcluded w ∧ ¬ AdvanceExcluded w ∧ ¬ MergerExcluded w ∧
  ¬ ((w.ground = .dishonor ∨ w.ground = .taxDeficit) ∧ w.mortgage = true) ∧ LossBody w

/-- 익금산입 쟁점에서 대손금 공제만 부정한다. 익금의 귀속·확정 자체는 말하지 않는다. -/
def NoLossOffset (w : World) : Prop := ¬ LossDeductible w

def World.base : World :=
  { fiscalYear := none, taxDeficitInForce := False, periodEnd := none, ground := .unspecified, claim := .other, fictitious := false, booked := false,
    dishonorSixMonths := false, mortgage := false, guarantee := false, guaranteeDate := none,
    relationEnded := none, eventDate := none, advanceDate := none, succeededByMerger := false, mergerDate := none, predecessorReserved := false,
    reserveBooked := false, writtenOff := false, financial := false, officeBoundToBookingMethod := false,
    confirmedUncollectible := False, extinguished := False, listedGuarantee := False, related := True,
    businessRelated := False, delayJustified := False, confirmedBeforeMerger := False, relationTimeException := False }

end VJK.CIT.BadDebt
