import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2008-09-11 선고 2006두11576 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-09-11_2006두11576.md` (sha256 `0f09876524682c55…`).
문장 대장: `docs/pit80/ledger/2006두11576.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2006Du11576

namespace I2

/-!
## 쟁점 2006두11576-2 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s18] 원문: "표준소득률에 의한 법인세 추계과세에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: standard_rate_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "표준소득률에 의한 추계과세를 함에 있어" -/
  f1 : w.usedStandardRate = true
  /-- [s12] 원문: "영업외 수익인 외환차익·외화환산이익은 과세표준에 가산하되" -/
  f2 : w.fxGainsAdded = true

theorem holding (w : World) (hf : Findings w) : UnauthorizedAddition w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedStandardRate := true
    fxGainsAdded := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Estimate.Cases.C2006Du11576
