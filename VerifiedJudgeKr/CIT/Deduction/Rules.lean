import VerifiedJudgeKr.Basic

/-!
# 법인세 손금 (법인세법 제19조, 구 법인세법 제9조 제3항, 손금불산입 규정): 명제 규칙

조문 원문은 싣지 않는다. 참조는 `docs/cit19/rules.json`의 `statutes`와 `docs/cit19/versions.md`에 있다.

1. **원자 사실**(`World`의 `Bool`·`Option` 필드): 법원이 인정한 사실.
2. **평가적 원시 술어**(`Prop` 필드): 조문·법리가 효과를 붙이는 성격 규정. 판례 파일의 `Assessments`에만 쓴다.
3. **규칙**: `Deductible`(손금에 든다)과 `NotDeductible`(손금에 넣지 않는다)는 근거를 하나씩 든 귀납 술어다.
   단서·예외가 '없음'은 전제로 삼지 않으므로 둘은 서로의 부정이 아니다. `[법리]`는 판례 법리다.

"손금 아님"이나 "대손 아님"처럼 결론을 되풀이하는 말은 평가적 술어로 두지 않는다. 사람 검토 전이다.
-/

namespace VJK.CIT.Deduction

/-- 한 쟁점의 세계. 값 필드의 `false`·`none`은 '판결문이 말하지 않음'이다. -/
structure World where
  -- 지출·채권의 사실
  /-- 그 금액을 실제로 지급했다(`some false`: 지급하지 않았다). -/
  paid : Option Bool := none
  /-- 지급할 채무를 부담한다. -/
  owes : Option Bool := none
  /-- 납세의무자가 누락·별도 비용의 손금 산입을 구한다. -/
  claimsExtraCost : Bool := false
  /-- 그 비용을 지출했다는 장부·증빙 기타 증거가 없다(사실심의 인정). -/
  noEvidence : Bool := false
  /-- 신고한 비용의 증빙(세금계산서)이 실물거래 없이 발행한 자료상의 것이다. -/
  shamInvoice : Bool := false
  /-- 대손금으로 처리한 채권이다. -/
  writeOff : Bool := false
  /-- 그 채권이 실제로 있었다(`some false`: 처음부터 없는 가공의 채권). -/
  claimExisted : Option Bool := none
  /-- 강제적으로 부과되는 공과금(부담금 등)이다. -/
  publicCharge : Bool := false
  /-- 구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것)이 적용된다. -/
  oldLaw : Bool := false
  -- 보증채무 이행(대위변제)
  /-- 보증인으로서 보증채무를 대신 갚아 구상채권을 얻었다. -/
  guaranteePaid : Bool := false
  /-- 대위변제 당시 주채무자에게 구상권을 행사할 수 없는 상태였다(부도, 결손처분, 무자력, 행방불명 등). -/
  principalNoRecourse : Bool := false
  /-- 다른 연대보증인에 대해서도 구상할 수 없다(부담부분 미달, 도산·무자력 등). -/
  noCosuretyClaim : Bool := false
  /-- 그 구상권은 행사할 수 있는 상태다(화의·정리계획에 따른 장래 행사 포함). -/
  recourseAvailable : Bool := false
  /-- [평가] 남이 부담할 비용을 대신 지급했다. -/
  othersBurden : Prop := False

def World.base : World := {}

/-- 가공경비가 아니다(실제로 지급한 비용이다). 손금 요건 하나만 말한다. -/
def Incurred (w : World) : Prop := w.paid = some true

/-- 손금에 넣지 않는 근거. -/
inductive NotDeductible (w : World) : Prop
  /-- 순자산을 감소시키는 손비가 없다: 지급하지도 않았고 지급채무도 없다
  (구 법 제9조 제3항, 법 제19조 제1항). -/
  | noOutlay : w.paid = some false → w.owes = some false → NotDeductible w
  /-- [법리] 누락수입에 대응하는 비용 등 별도 비용은 납세의무자가 증명한다. 증거가 없으면 넣지 않는다. -/
  | unprovedExtra : w.claimsExtraCost = true → w.noEvidence = true → NotDeductible w
  /-- [법리] 신고한 비용의 증빙이 허위이고 같은 금액의 다른 지출을 주장하면 납세의무자가 증명한다. -/
  | shamCost : w.shamInvoice = true → w.claimsExtraCost = true → w.noEvidence = true → NotDeductible w
  /-- [법리] 대손금은 법인의 채권을 전제한다. 처음부터 없는 가공의 채권은 대손금이 아니다
  (구 시행령 제12조 제2항 제8호, 제21조). -/
  | noClaim : w.writeOff = true → w.claimExisted = some false → NotDeductible w
  /-- [법리] 남이 부담할 비용을 대신 지급하면 특별한 사정이 없는 한 손비가 아니다(구상채권이 생길 뿐이다). -/
  | paidForOthers : w.paid = some true → w.othersBurden → NotDeductible w
  /-- [법리] 보증채무 이행은 구상채권을 생기게 할 뿐이다. 구상권을 행사할 수 있으면 대손이 아니다. -/
  | recourseLeft : w.guaranteePaid = true → w.recourseAvailable = true → NotDeductible w

/-- 손금에 넣는 근거. -/
inductive Deductible (w : World) : Prop
  /-- [법리] 구법의 공과금은 법률이 정한 경우가 아니면 손금이다. 손금 산입 공과금을 열거한
  구 시행령 제25조 제1항은 위임 범위를 벗어나 무효다(구 법 제9조 제3항, 제16조 제5호). -/
  | publicCharge : w.oldLaw = true → w.publicCharge = true → w.paid = some true → Deductible w
  /-- [법리] 대위변제 당시 주채무자와 다른 연대보증인에게 구상할 수 없으면 구상채권은 대손금이다.
  1999년 이후 법 제34조 제3항 제1호(채무보증 구상채권의 대손 배제)는 이 규칙에 담지 않은 별도의 예외다. -/
  | guaranteeLoss : w.guaranteePaid = true → w.principalNoRecourse = true → w.noCosuretyClaim = true →
      Deductible w

end VJK.CIT.Deduction
