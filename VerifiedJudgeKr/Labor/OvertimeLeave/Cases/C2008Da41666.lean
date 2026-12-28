import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2008-10-09 선고 2008다41666 (임금)

원문: precedent-kr `민사/대법원/대법원_2008-10-09_2008다41666.md` (sha256 `90fca2cdcda33db5…`).
문장 대장: `docs/overt56/ledger/2008다41666.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2008Da41666

namespace I1

/-!
## 쟁점 2008다41666-1 — 보정용

법원의 결론: 그 기간은 결근으로 본다
[s9] 원문: "위 취업규칙의 규정에 따라 정직 및 직위해제 기간을 출근일수에 산입하지 아니한 것이 부당하지 아니하다고 판단한 것은 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: suspension_rule
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "정직 및 직위해제 기간을 소정 근로일수에 포함시키되 출근일수에서 제외하도록 규정한 피고 공사의 취업규칙 제22조 제7항" -/
  f1 : w.absence = some .suspensionByRule

theorem holding (w : World) (hf : Findings w) : Counted w .absent := by
  exact .suspension hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absence := some .suspensionByRule }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2008Da41666
