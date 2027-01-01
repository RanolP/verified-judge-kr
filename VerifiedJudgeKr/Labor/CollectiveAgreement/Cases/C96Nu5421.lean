import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1997-04-25 선고 96누5421 (부당해고구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-04-25_96누5421.md` (sha256 `48dd553cbca02bb8…`).
문장 대장: `docs/cba32/ledger/96누5421.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C96Nu5421

namespace I1

/-!
## 쟁점 96누5421-1 — 검증용(사후 검증)

법원의 결론: 단체협약의 방식이나 체결권한 요건을 갖추지 못했다
[s21] 원문: "위 사고처리규정은 단체협약으로 보기는 어렵고 이를 취업규칙으로 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: work_rule
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "노사 쌍방의 서명날인도 되어 있지 아니한 사실" -/
  f1 : w.unionSign = some .missing
  /-- [s21] 원문: "노사 쌍방의 서명날인도 되어 있지 아니한 사실" -/
  f2 : w.employerSign = some .missing
  /-- [s20] 원문: "사고처리규정을 제정·시행한 이후" -/
  f3 : w.madeByEmployer = some true
  /-- [s21] 원문: "위 사고처리규정은 조합원 이외의 직원의 근로관계도 직접 규율하는 것으로 규정되어 있고" -/
  f4 : w.coversNonMembers = some true
  /-- [s22] 원문: "사고발생 직원에 대한 징계의 절차와 징계기준 등에 관하여 규정하면서" -/
  f5 : w.clause = some .discipline

theorem holding (w : World) (hf : Findings w) : WorkRule w ∧ FormDefect w := by
  exact ⟨⟨hf.f3, hf.f4, _, hf.f5⟩, Or.inr (Or.inl hf.f1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unionSign := some .missing
    employerSign := some .missing
    madeByEmployer := some true
    coversNonMembers := some true
    clause := some .discipline }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C96Nu5421
