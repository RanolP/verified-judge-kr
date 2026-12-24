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

def World.base : World := {}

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

/-- 손금에 넣는 근거. -/
inductive Deductible (w : World) : Prop
  /-- [법리] 구법의 공과금은 법률이 정한 경우가 아니면 손금이다. 손금 산입 공과금을 열거한
  구 시행령 제25조 제1항은 위임 범위를 벗어나 무효다(구 법 제9조 제3항, 제16조 제5호). -/
  | publicCharge : w.oldLaw = true → w.publicCharge = true → w.paid = some true → Deductible w

end VJK.CIT.Deduction
