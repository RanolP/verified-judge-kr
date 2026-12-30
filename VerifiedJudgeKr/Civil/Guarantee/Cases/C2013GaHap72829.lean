import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 서울중앙지방법원 2017-01-26 선고 2013가합72829 (대여금)

원문: precedent-kr `민사/하급심/서울중앙지방법원_2017-01-26_2013가합72829.md` (sha256 `e4dfa8a5b0a25bf2…`).
문장 대장: `docs/guar428/ledger/2013가합72829.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2013GaHap72829

namespace I1

/-!
## 쟁점 2013가합72829-1 — hold-out(사후 검증)

법원의 결론: 보증인 보호를 위한 특별법이 적용되지 않는다
[s56] 원문: "위 법이 적용되지 아니한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s56] 원문: "이 사건 연대보증계약은 위 법의 시행일 전인 2006. 9. 26. 체결되었으므로" -/
  f1 : w.madeOn = 20060926

theorem holding (w : World) (hf : Findings w) : w.renewed = false → ¬ SpecialRegime w := by
  exact not_special_of_before w (by rw [hf.f1]; decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 20060926 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2013GaHap72829
