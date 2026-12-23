import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2004-07-09 선고 2003두1059 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-07-09_2003두1059.md` (sha256 `34ffad90d23f6ed0…`).
문장 대장: `docs/cit52/ledger/2003두1059.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2003Du1059

namespace I2

/-!
## 쟁점 2003두1059-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s42] 원문: "위와 같은 원심의 사실인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 고가매입 부분에 관하여 경제적 합리성이 없다(부당하다)고 말하는 법원의 구절이 없다. 부당행위계산부인을 말하는 s24는 과세관청이 본 내용이라 전제로 쓰지 않았다. 특수관계(주주 28%·20%)와 고가매입 유형 해당만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 법인세법(1994. 12. 22. 법률 제4804호로 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 4804
  /-- [m8] 원문: "구 법인세법시행령(1994. 12. 31. 대통령령 제14468호로 개정되기 전의 것) 제46조" -/
  f2 : w.decreeBefore = some 14468
  /-- [s16] 원문: "원고 회사는 원고 주주들로부터 골프장에 편입된 토지들을 매수하는 매매계약을 체결하여" -/
  f3 : w.form = .purchase
  /-- [s16] 원문: "1992. 5. 25.경 원고 회사는 원고 주주들로부터 골프장에 편입된 토지들을 매수하는 매매계약을 체결하여" -/
  f4 : w.actDate = 19920525
  /-- [s16] 원문: "① 원고 박성철로부터 총 28필지 합계 607,027㎡의 토지를 121억 4,048만 원에, ② 원고 김상윤으로부터 총 9필지 합계 74,696㎡의 토지를 14억 9,220만 원에, ③ 원고 박종업으로부터 2필지 합계 9,004㎡의 토지를 1억 8,008만 원에 각 매수하였다" -/
  f5 : w.price = 13812760000
  /-- [s16] 원문: "골프장에 편입된 토지들을 매수하는 매매계약" -/
  f6 : w.asset = .other
  /-- [s41] 원문: "그 감정가격 55억 82,044,900원을 채택하여" -/
  f7 : w.appraisals = [5582044900]
  /-- [s10] 원문: "원고 박성철은 원고 회사 발행주식 총수의 28%를 소유한 최대주주이며" -/
  f8 : ∃ h : Holding, h.permille = some 280 ∧ Tie.shareholder h ∈ w.tiesFromTaxpayer
  /-- [s10] 원문: "원고 김상윤과 박종업은 원고 회사 발행주식 총수의 20%씩을 각 소유하고 있는 주주들이다" -/
  f9 : ∃ h : Holding, h.permille = some 200 ∧ Tie.shareholder h ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s41] 원문: "이 사건 토지의 정상시가와 매매대금과의 차액(이하 '이 사건 고가매입액'이라 한다)만큼 고가로 이 사건 토지를 매입한 것이라고 판단하였다" -/
  a1 : Above w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ TypeMet w := by
  obtain ⟨h, hp, hm⟩ := hf.f8
  refine ⟨Or.inl ⟨.shareholder h, hm, ?_⟩, ?_⟩
  · simp [TieQualifies, NotSmall, hp]
  · simp only [TypeMet, hf.f3]
    exact Or.inl ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4804
    decreeBefore := some 14468
    form := .purchase
    actDate := 19920525
    price := 13812760000
    appraisals := [5582044900]
    tiesFromTaxpayer := [.shareholder { permille := some 280 }, .shareholder { permille := some 200 }, .shareholder { permille := some 200 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, ⟨{ permille := some 280 }, rfl, by simp [model]⟩, ⟨{ permille := some 200 }, rfl, by simp [model]⟩⟩, ⟨5582044900, .appraisal 5582044900 ?_ ?_ rfl, by simp [model], Or.inl ?_⟩⟩
  · intro c hc
    simp [ComparableOk, model, World.base] at hc
  · simp [AppraisalAllowed, model, World.base]
  · simp [ThresholdOff, decreeLacks, model]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2003Du1059
