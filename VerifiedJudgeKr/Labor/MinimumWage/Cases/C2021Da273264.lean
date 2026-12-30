import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2023-09-21 선고 2021다273264 (임금)

원문: precedent-kr `민사/대법원/대법원_2023-09-21_2021다273264.md` (sha256 `f3fd63d435d407d4…`).
문장 대장: `docs/minwage6/ledger/2021다273264.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2021Da273264

namespace I1

/-!
## 쟁점 2021다273264-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 비교대상 임금에 산입되지 않는다
[s23] 원문: "원고가 받은 이 사건 급여액에서 최저임금 산입 제외 임금을 제외한 금액을 기준으로 산정한 비교대상 임금과 최저임금액을 비교하여 판단하여야 한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "원심이 인정한 바와 같이 원고가 포괄임금으로 받은 이 사건 급여액에 연장근로수당, 야간근로수당" -/
  f1 : w.item = some ⟨.overtime, none, none⟩
  /-- [s9] 원문: "피고가 운영하는 이 사건 호텔에서 근무하였다" -/
  f2 : w.taxi = some false
  /-- [s9] 원문: "2018. 5. 20.까지" -/
  f3 : w.workTo = some 20180520

theorem holding (w : World) (hf : Findings w) : ItemExcluded w := by
  exact ⟨_, hf.f1, Or.inr (Or.inl ⟨Or.inl hf.f2, .old, Or.inl ⟨_, hf.f3, by decide⟩, rfl⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some ⟨.overtime, none, none⟩
    taxi := some false
    workTo := some 20180520 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2021Da273264
