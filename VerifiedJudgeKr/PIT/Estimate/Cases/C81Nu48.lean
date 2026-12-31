import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1984-04-10 선고 81누48 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-10_81누48.md` (sha256 `c5aa76cb184079b1…`).
문장 대장: `docs/pit80/ledger/81누48.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C81Nu48

namespace I2

/-!
## 쟁점 81누48-2 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s12] 원문: "원심이 소론 소득표준율표상의 높은 율에 따라 소득금액을 추계하여서 한 피고의 과세처분이 위법하다고 본 조치는 결과적으로 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "소득표준율표상의 높은율(기본율의 150%)을 적용하여 그 소득금액을 추계하고 과세하였는바" -/
  f1 : w.highRateUsed = true
  /-- [s12] 원문: "소득금액을 계산할 수 있는 장부와 증빙서류를 기장 비치하지 아니하여 소득세를 추계받는 경우였다는 이유만으로" -/
  f2 : w.highRateOnlyForNoBooks = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "볼만한 아무런 입증을 발견할 수 없으므로" -/
  a1 : w.noOtherSupport

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : HighRateUnsupported w := by
  exact ⟨hf.f1, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    highRateUsed := true
    highRateOnlyForNoBooks := true
    noOtherSupport := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Estimate.Cases.C81Nu48
