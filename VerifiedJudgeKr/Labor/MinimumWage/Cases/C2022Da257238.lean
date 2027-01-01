import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2025-07-18 선고 2022다257238 (임금등[격일제 근무 형태에서 최저임금액 이상의 임금을 지급해야 하는 소정근로시간이 1일 8시간에 제한되는지 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2025-07-18_2022다257238.md` (sha256 `814bb44f941a1990…`).
문장 대장: `docs/minwage6/ledger/2022다257238.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2022Da257238

namespace I1

/-!
## 쟁점 2022다257238-1 — 검증용(사후 검증)

법원의 결론: 그 시간은 최저임금액 이상을 지급해야 하는 시간이 아니다
[s19] 원문: "1일 8시간 부분만이 소정근로시간이라고 판단하고"

이 판결이 스스로 세운 법리로 증명함: beyond_not_payable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "2003년 임금협정 제4조에서 정한 근로시간 중 1일 8시간 부분만이" -/
  f1 : w.hourKind = some .beyondStatutory

theorem holding (w : World) (hf : Findings w) : ¬ w.special → HourNotPayable w := by
  exact fun hs => Or.inl ⟨Or.inl hf.f1, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    hourKind := some .beyondStatutory }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2022Da257238
