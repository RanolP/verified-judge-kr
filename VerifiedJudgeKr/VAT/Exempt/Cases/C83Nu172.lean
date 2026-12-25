import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1985-11-12 선고 83누172 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-12_83누172.md` (sha256 `55dc9fcb7c593c79…`).
문장 대장: `docs/vat26/ledger/83누172.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C83Nu172

namespace I1

/-!
## 쟁점 83누172-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s14] 원문: "부가가치세 면제대상이 된다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: publishing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고 개인이 그 대동보를 편집, 인쇄, 제책하여 이를 문중에 판매한 사실" -/
  f1 : w.activity = .bookPublishing

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have h : BookExempt w := hf.f1
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .bookPublishing }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C83Nu172
