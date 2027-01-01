import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1987-05-26 선고 86누673 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-05-26_86누673.md` (sha256 `493078dd62ca2bf6…`).
문장 대장: `docs/ntc9/ledger/86누673.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C86Nu673

namespace I1

/-!
## 쟁점 86누673-1 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s22] 원문: "이 사건 과세처분을 위법하다고 본 원심판단은 결국 정당하고"

이 판결이 스스로 세운 법리로 증명함: per_person_heirs
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이에 대한 상속세 금 25,190,200원" -/
  f1 : w.tax = some .inheritance
  /-- [s10] 원문: "위 망인의 공동재산상속인이 된 사실" -/
  f2 : w.coHeirs = true
  /-- [s10] 원문: "위 세액을 원고들의 상속분비율에 따라 구분하여 특정하지 아니한 채" -/
  f3 : .perPerson ∈ w.missing

theorem holding (w : World) (hf : Findings w) : NoCure w → Unlawful w := by
  intro h
  exact ⟨.perPerson, .heirs hf.f1 hf.f2, Or.inl hf.f3, h .perPerson⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .inheritance
    coHeirs := true
    missing := [.perPerson] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C86Nu673
