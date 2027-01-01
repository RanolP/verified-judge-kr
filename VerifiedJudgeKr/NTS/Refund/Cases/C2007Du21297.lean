import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2009-07-23 선고 2007두21297 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-07-23_2007두21297.md` (sha256 `4af316d9727da583…`).
문장 대장: `docs/nts45/ledger/2007두21297.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2007Du21297

namespace I1

/-!
## 쟁점 2007두21297-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s11] 원문: "결손금액증액경정청구 거부처분이 항고소송의 대상이 된다고 본 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "원고의 경정청구를 거부한 피고의 판시 처분" -/
  f1 : w.refused = some true
  /-- [s11] 원문: "결손금액증액경정청구 거부처분" -/
  f2 : w.subject = .loss

theorem holding (w : World) (hf : Findings w) : Standing1 w ∧ OrdinaryTimely w → RefusalReviewable w := by
  intro h
  exact ⟨hf.f1, by simp [SubjectCovered, hf.f2], h.1, h.2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    refused := some true
    subject := .loss }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2007Du21297
