import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1983-02-08 선고 81누244 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-02-08_81누244.md` (sha256 `5d51387c83d18ac9…`).
문장 대장: `docs/pit80/ledger/81누244.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C81Nu244

namespace I1

/-!
## 쟁점 81누244-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s17] 원문: "합리성과 타당성을 결여한 추계과세처분으로서 위법하다 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "차등율 50%를 가산한 높은 율인 46.5%에 따라 계산한 금액에서" -/
  f1 : w.highRateUsed = true
  /-- [s15] 원문: "3년간 계속하여 추계결정을 받는 법인으로서 소득금액실사 기피자에 해당한다 하여" -/
  f2 : w.highRateOnlyForNoBooks = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "그밖에 이를 인정할 만한 자료가 없으므로" -/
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

end I1

end VJK.PIT.Estimate.Cases.C81Nu244
