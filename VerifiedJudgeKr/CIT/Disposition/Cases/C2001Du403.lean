import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2003-09-05 선고 2001두403 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-09-05_2001두403.md` (sha256 `ca292be388f9460a…`).
문장 대장: `docs/cit67/ledger/2001두403.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2001Du403

namespace I1

/-!
## 쟁점 2001두403-1 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s11] 원문: "원심의 사실인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: form_instruction, rule_not_statement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "작성요령 제4호 단서에 따라 기타 사외유출로 처분한 이상" -/
  f1 : w.filedKind = some .otherOutflow
  /-- [s14] 원문: "법인세 신고시 위 소득금액조정합계표 작성요령 등에 의거한 서류 등을 첨부하는 것" -/
  f2 : w.reliance = some .formInstruction

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "사외에 유출되지 아니한 이 사건 카드 수수료 등" -/
  a1 : w.keptInside

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ RetainedIncomeDeductible w ∧ ¬ OfficialViewPossible w := by
  exact ⟨fun h => h.2 ha.a1, by simp [OfficialViewPossible, hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filedKind := some .otherOutflow
    reliance := some .formInstruction
    keptInside := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C2001Du403
