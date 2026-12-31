import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2001-11-27 선고 99두10131 (법인세등및부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-27_99두10131.md` (sha256 `a60ff69222d2cf96…`).
문장 대장: `docs/cit52/ledger/99두10131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C99Du10131

namespace I2

/-!
## 쟁점 99두10131-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s19] 원문: "원고의 위 영업권 양도에 따른 행위계산이 시행령 제46조 제2항 제4호 또는 제9호 소정의 부당행위계산에 해당하지 아니한다고 판단한 결론은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 15970
  /-- [s18] 원문: "위 영업권을 에이텔에 양도함으로써" -/
  f3 : w.form = .transfer
  /-- [s16] 원문: "에이텔의 발행주식 112만 주 중 51%를 원고가, 49%를 텔스트라가 인수하여" -/
  f4 : ∃ r d, Tie.investee r 510 d ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "위와 같은 거래행위가 건전한 사회통념이나 상관행에 비추어 경제적 합리성이 결여된 비정상적인 것이라고 할 수 없고" -/
  a1 : ¬ ¬ w.rational
  /-- [s18] 원문: "납입을 면한 이익을 원고의 출자자 등에게 분여한 것으로 볼 수도 없어" -/
  a2 : ¬ w.benefitConferred

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  have _ := hf.f3
  intro d
  exact ha.a1 d.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .transfer
    tiesFromTaxpayer := [.investee none 510]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨none, false, by simp [model]⟩⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C99Du10131
