import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2006-05-25 선고 2004두11718 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-05-25_2004두11718.md` (sha256 `3643b1048dcf23c0…`).
문장 대장: `docs/nts81/ledger/2004두11718.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2004Du11718

namespace I1

/-!
## 쟁점 2004두11718-1 — 보정용

법원의 결론: 주장된 사유로는 위법하지 않다
[s10] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 조사목적과 조사의 대상이 부가가치세액의 탈루 여부에 한정되어 있었고" -/
  f1 : ∀ x ∈ w.priorScope, x.1 = .vat
  /-- [s9] 원문: "이 사건 종합소득세의 증액경정처분 등이 이루어진 사실" -/
  f2 : w.dispTax = .income

theorem holding (w : World) (hf : Findings w) : ¬ ReauditDefect w := by
  refine not_reaudit_of_scope w ?_
  rintro (⟨p, h1, _⟩ | ⟨h, _⟩)
  · have h2 := hf.f1 _ h1
    simp [hf.f2] at h2
  · simp [hf.f2] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorScope := [(.vat, 1)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2004Du11718
