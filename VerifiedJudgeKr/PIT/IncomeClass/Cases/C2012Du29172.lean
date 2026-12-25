import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2013-05-24 선고 2012두29172 (종합소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-05-24_2012두29172.md` (sha256 `5f85907e2b51cef2…`).
문장 대장: `docs/pit20/ledger/2012두29172.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2012Du29172

namespace I2

/-!
## 쟁점 2012두29172-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "필요한 심리를 다하지 아니함으로써"

**미증명** (court_undetermined): 폐업보상금이 비과세 농가부업소득 범위 안인지는 더 심리하라며 파기환송했다. 사업소득이라는 부분만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "양돈업을 개업" -/
  f1 : w.industry = some .livestock
  /-- [s19] 원문: "폐업보상금" -/
  f2 : w.payment = some .closureCompensation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ClosureIncome w := by
  exact ⟨by simp [hf.f1], hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    industry := some .livestock
    payment := some .closureCompensation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.IncomeClass.Cases.C2012Du29172
