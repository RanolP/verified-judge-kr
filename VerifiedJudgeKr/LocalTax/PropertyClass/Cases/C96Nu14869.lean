import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 1997-03-11 선고 96누14869 (종합토지세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-03-11_96누14869.md` (sha256 `b4d051d9c27b4252…`).
문장 대장: `docs/ltx106/ledger/96누14869.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C96Nu14869

namespace I1

/-!
## 쟁점 96누14869-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s19] 원문: "위와 같은 토지는 자동차정비업소를 공장으로 볼 것인지의 여부에 관계없이 종합합산과세대상 토지에 해당한다"

이 판결이 스스로 세운 법리로 증명함: ratio_at_tax_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "건축물의 과세시가표준액이 그 부속토지인 이 사건 토지의 과세시가표준액의 100분의 10에 미달한다는 것" -/
  f1 : w.ratioBelowPct = some 10
  /-- [s9] 원문: "1994년도 종합토지세 과세분" -/
  f2 : 19940101 ≤ w.taxDate ∧ w.taxDate ≤ 19941231
  /-- [s19] 원문: "서울특별시내의 공업단지나 공업지역이 아닌 상업지역에 위치하고 있고" -/
  f3 : w.outsideIndustrial = true

theorem holding (w : World) (hf : Findings w) : ¬ w.otherClass → GeneralAgg [.building, .repairYard, .factory] w := by
  refine fun ho => ⟨?_, ho⟩
  intro b hb
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hb
  rcases hb with rfl | rfl | rfl
  · intro h
    exact h.2.1 ⟨10, hf.f1, by
      unfold ratioThreshold
      rw [if_pos (Nat.lt_of_le_of_lt hf.f2.2 (by decide))]
      decide⟩
  · intro h
    exact absurd (Nat.le_trans h.1 hf.f2.2) (by decide)
  · intro h
    have := h.2.1
    rw [hf.f3] at this; simp at this

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ratioBelowPct := some 10
    taxDate := 19940601
    outsideIndustrial := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C96Nu14869
