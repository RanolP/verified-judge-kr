import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 2010-05-27 선고 2007두26711 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-05-27_2007두26711.md` (sha256 `7005f2ccb9ab79de…`).
문장 대장: `docs/gift48/ledger/2007두26711.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C2007Du26711

namespace I1

/-!
## 쟁점 2007두26711-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s14] 원문: "이 사건 증여세 등 부과처분이 위법"

이 판결이 스스로 세운 법리로 증명함: contributed_income_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "토익시험 등을 시행·관리하면서 얻은 소득의 일부와 출연재산에서 나온 소득(임대료와 이자수입) 전부를 공익목적사업에 사용" -/
  f1 : ∃ q, w.incomes = [⟨false, q⟩, ⟨true, 100⟩] ∧ q < 100
  /-- [s13] 원문: "미달한다는 이유로 이 사건 법률 조항에 근거하여" -/
  f2 : w.charge = some .incomeShort

theorem holding (w : World) (hf : Findings w) : ¬ ChargeStands w := by
  intro hc
  unfold ChargeStands at hc
  rw [hf.f2] at hc
  revert hc
  obtain ⟨q, hq, _⟩ := hf.f1
  apply not_incomeShortfall_of_all
  intro u hu hc
  rw [hq] at hu
  simp at hu
  rcases hu with rfl | rfl
  · cases hc
  · rfl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    incomes := [⟨false, 10⟩, ⟨true, 100⟩]
    charge := some .incomeShort }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C2007Du26711
