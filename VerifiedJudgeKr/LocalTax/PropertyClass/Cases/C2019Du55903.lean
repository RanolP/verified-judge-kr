import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2023-08-31 선고 2019두55903 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-08-31_2019두55903.md` (sha256 `a01664a4e76e60fe…`).
문장 대장: `docs/ltx106/ledger/2019두55903.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2019Du55903

namespace I1

/-!
## 쟁점 2019두55903-1 — 검증용(사후 검증)

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s26] 원문: "쟁점 토지는 재산세 분리과세대상에 해당하지 않는다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "유아교육법에 의한 유치원을 경영하는 자" -/
  f1 : w.schoolKind = some .kindergarten
  /-- [s10] 원문: "1995. 12. 31. 이전부터" -/
  f2 : ∃ d, w.acqDate = some d ∧ d ≤ 19951231

theorem holding (w : World) (hf : Findings w) : ¬ w.otherNonprofit → ¬ SepSchoolOwned w := by
  intro ho h
  rcases h.1 with h | h
  · rw [hf.f1] at h; simp at h
  · exact ho h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolKind := some .kindergarten
    acqDate := some 19951231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2019Du55903
