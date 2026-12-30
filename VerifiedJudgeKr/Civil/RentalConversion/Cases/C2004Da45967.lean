import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2005-07-28 선고 2004다45967 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2005-07-28_2004다45967.md` (sha256 `44feb89217702ebd…`).
문장 대장: `docs/rent21/ledger/2004다45967.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2004Da45967

namespace I1

/-!
## 쟁점 2004다45967-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s30] 원문: "임대차계약을 갱신할 의사가 있었는지 여부에 대하여 제대로 심리하지 아니한 채"

**미증명** (court_undetermined): 갱신 의사를 더 심리하라고 파기환송해 갱신거절의 당부를 확정하지 않았다. 일방적 임대조건 변경에 응하지 않은 것만으로는 표준임대차계약상 의무 위반이 아니라는 판단은 했으나, 임대차 갱신거절 사유는 규칙이 다루지 않는다. 분양전환 자격이나 매각의 효력에 관한 결론도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RentalConversion.Cases.C2004Da45967
