import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2002-07-23 선고 2000두9854 (종합토지세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-07-23_2000두9854.md` (sha256 `36f0c347f1c944df…`).
문장 대장: `docs/ltx106/ledger/2000두9854.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2000Du9854

namespace I1

/-!
## 쟁점 2000두9854-1 — 보정용

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s10] 원문: "6월 이상 공사가 중단된 데 정당한 사유가 있는 경우에 해당한다고 볼 수 없다고 판단한 것은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "6월 이상 공사가 중단된" -/
  f1 : w.haltedMonths = some 6

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이를 완공된 건축물로 볼 수는 없고" -/
  a1 : ¬ w.completed
  /-- [s10] 원문: "정당한 사유가 있는 경우에 해당한다고 볼 수 없다" -/
  a2 : ¬ w.haltJustified

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ AggBuilding w := by
  intro ⟨h, _, _⟩
  rcases h with hc | ⟨_, hn⟩
  · exact ha.a1 hc
  · exact hn ⟨⟨6, hf.f1, by omega⟩, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    haltedMonths := some 6 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2000Du9854
