import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1984-03-27 선고 83누145 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-03-27_83누145.md` (sha256 `0c9a11013e0917a1…`).
문장 대장: `docs/inh13/ledger/83누145.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C83Nu145

namespace I2

/-!
## 쟁점 83누145-2 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s18] 원문: "상속재산의 가액에서 공제될 현존하거나 확정될 수 있는 채무로 볼 수 없다 할 것이니 이런 취지에서 한 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "퇴직금을 지급할 대상" -/
  f1 : w.item = .debt
  /-- [s13] 원문: "소외 망 양천석(1980.9.22 사망)" -/
  f3 : w.death = some 19800922

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "본건 상속개시 당시는 위 망인의 업체에의 근속기간이 1년 미만으로 퇴직금을 지급할 대상이 아님이 분명하므로" -/
  a1 : w.owed = false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Deductible w := by
  apply not_deductible_of_not_resident_rule
  simp [ResidentDeduction, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .debt
    owed := false
    death := some 19800922 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.EstateBase.Cases.C83Nu145
