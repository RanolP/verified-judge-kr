import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2009-12-24 선고 2007두5004 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-12-24_2007두5004.md` (sha256 `fe2500257011eb1e…`).
문장 대장: `docs/nts81/ledger/2007두5004.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2007Du5004

namespace I3

/-!
## 쟁점 2007두5004-3 — 보정용

법원의 결론: 주장된 사유로는 위법하지 않다
[s49] 원문: "원심판결에는 상고이유의 주장과 같이 중복조사의 금지에 관한 법리를 오해한 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s47] 원문: "직접·간접의 자료를 수집하는 행위에는 이르지 아니한 채" -/
  f1 : w.priorCollected = some false
  /-- [s47] 원문: "세무조사의 사전통지만 한 채" -/
  f2 : w.priorCollected = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s47] 원문: "이 사건 부과처분은 실지조사에 의하지 않고 대구청 세무조사에서 얻은 과세자료를 기초로 한 것" -/
  a1 : w.reassessedByFieldAudit = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ReauditDefect w ∧ ¬ ReassessDefect w := by
  refine ⟨not_reaudit_of_not_prior w (fun h => ?_), fun h => ?_⟩
  · have h1 := h.1
    rw [hf.f1] at h1
    exact absurd h1 (by decide)
  · rw [ReassessDefect, ha.a1] at h
    exact absurd h (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorCollected := some false
    reassessedByFieldAudit := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS81.Cases.C2007Du5004
