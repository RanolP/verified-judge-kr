import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2000-01-14 선고 99두9346 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-01-14_99두9346.md` (sha256 `eff7ebd59bd51a67…`).
문장 대장: `docs/nts39/ledger/99두9346.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C99Du9346

namespace I1

/-!
## 쟁점 99두9346-1 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s10] 원문: "원고는 그 법이 규정한 법인의 경영을 사실상 지배하는 자에 해당한다는 취지로 판시한 원심의 인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: control_individual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(1998. 12. 28. 법률 제5579호로 개정되기 전의 것) 제39조 제1항 제2호 (가)목, (나)목" -/
  f1 : w.lawBefore = some 5579
  /-- [s10] 원문: "원고가 소외 삼미전자공업 주식회사(1996. 10. 12. 로비전자 주식회사로 상호변경함, 아래에서는 소외 회사라고만 쓴다)의 발행주식총수의 70%를 소유하고 있으면서" -/
  f2 : w.role = .shareholder
  /-- [s10] 원문: "발행주식총수의 70%를 소유하고 있으면서" -/
  f3 : ({ rel := .self, bp := 7000 } : Holder) ∈ w.holders

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그가 법인의 경영에 관여하여 이를 사실상 지배하였으므로" -/
  a1 : w.controlsMgmt

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Obligor39 w := by
  refine .control1994 (by simp [Y1994, hf.f1]) ⟨Or.inl hf.f2, ?_⟩ ha.a1
  exact majority_of_self w _ hf.f3 rfl rfl (Or.inl ⟨by simp [Thr51, hf.f1], by simp⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5579
    role := .shareholder
    holders := [{ rel := .self, bp := 7000 }]
    controlsMgmt := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C99Du9346
