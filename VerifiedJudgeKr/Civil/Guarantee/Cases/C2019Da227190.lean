import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2023-05-18 선고 2019다227190 (채무부존재확인)

원문: precedent-kr `민사/대법원/대법원_2023-05-18_2019다227190.md` (sha256 `8ac7cf3818634ef2…`).
문장 대장: `docs/guar428/ledger/2019다227190.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2019Da227190

namespace I1

/-!
## 쟁점 2019다227190-1 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에도 미친다
[s36] 원문: "주채무자의 변제 등으로 소멸하고 남은 주채무를 한도로 한 금액을 변제할 의무가 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "담보권을 실행하여 747,619,820원(이하 ‘주채무자의 변제 등 금액’이라 한다)을 회수하였다" -/
  f1 : w.cut = .satisfied

theorem holding (w : World) (hf : Findings w) : CutReaches w := by
  exact ⟨by rw [hf.f1]; decide, not_planException w (by rw [hf.f1]; decide) (by rw [hf.f1]; decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cut := .satisfied }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2019Da227190
