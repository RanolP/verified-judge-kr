import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1996-05-08 선고 96도221 (특정범죄가중처벌등에관한법률위반(뇌물)(변경된 죄명 뇌물공여)·뇌물공여)

원문: precedent-kr `형사/대법원/대법원_1996-05-08_96도221.md` (sha256 `23b9e57d33261b17…`).
문장 대장: `docs/confisc48/ledger/96도221.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C96Do221

namespace I1

/-!
## 쟁점 96도221-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s25] 원문: "특정되지 않아 이를 몰수할 수 없었으므로 그 가액을 추징할 수 없는 것임에도"

이 판결이 스스로 세운 법리로 증명함: offered_specified
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "위 형법 조항에 의하여 위 피고인으로부터 위 각 금품의 가액을" -/
  f1 : w.basis = .bribe134
  /-- [s21] 원문: "승용차대금 명목으로 금 14,000,000원을 뇌물로 제공하기로 약속하였고" -/
  f2 : w.link = some .bribeOffered
  /-- [s25] 원문: "뇌물로 약속된 위 승용차대금 명목의 금품은 특정되지 않아" -/
  f3 : w.specified = some false

theorem holding (w : World) (hf : Findings w) : ¬ Confiscable w ∧ ¬ Collectible w := by
  have h : ¬ ObjectOk w := by simp [ObjectOk, hf.f1, hf.f2, hf.f3]
  exact ⟨not_confiscable_of_object w h, not_collectible_of_object w h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    link := some .bribeOffered
    specified := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C96Do221
