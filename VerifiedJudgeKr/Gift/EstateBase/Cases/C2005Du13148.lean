import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2007-06-15 선고 2005두13148 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-06-15_2005두13148.md` (sha256 `e840dbdad1eb929e…`).
문장 대장: `docs/inh13/ledger/2005두13148.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2005Du13148

namespace I3

/-!
## 쟁점 2005두13148-3 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s38] 원문: "이 사건 처분은 그 산정방법에 잘못이 있으나 정당한 상속세과세가액의 범위내에서 이루어진 것으로서 적법하다고 판단한 것은 정당하고"

**미증명** (rule_gap): 법원은 미상환할부금채무가 상속 당시 확정된 채무로서 상속재산가액에서 차감되어야 한다고 보았고(공제 긍정), 그러면서도 피고가 이미 그 채무를 시설물 가액에서 공제하여 0으로 평가했고 다시 산정해도 처분이 정당한 과세가액 범위 안이라는 이유로 처분을 적법하다고 했다. lawful에 허용된 목표(¬ Deductible w 등)는 인정사실과 맞지 않고(인정사실로는 오히려 ResidentDeduction w가 나온다), '공제 대상이지만 처분이 정당한 세액 범위 안이어서 적법하다'는 결론을 말하는 규칙·목표가 없다. 재산 평가액과 현가 계산도 규칙 밖이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "망인이 장기할부구매 중인 이 사건 시설물에 대한 미상환할부금채무" -/
  f1 : w.item = .debt
  /-- [s17] 원문: "1997. 3. 9. 사망한 사실" -/
  f3 : w.death = some 19970309

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "미상환할부금채무는 상속 당시 확정된 채무라 할 것인데" -/
  a1 : w.owed = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .debt
    owed := true
    death := some 19970309 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.EstateBase.Cases.C2005Du13148
