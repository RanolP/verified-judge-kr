import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1986-07-22 선고 85누928 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-07-22_85누928.md` (sha256 `117ff126e5daef57…`).
문장 대장: `docs/inh13/ledger/85누928.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C85Nu928

namespace I1

/-!
## 쟁점 85누928-1 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s11] 원문: "피상속인의 진정한 채무로 인정할 수 없다고 한 판단은 정당하고"

**미증명** (circular): 결론 문장(s11 "피상속인의 진정한 채무로 인정할 수 없다고 한 판단은 정당하고")을 그대로 전제(owed = false)로 받아야만 증명된다. 친분관계, 증서가 없던 점, 사망 직전의 어음 발행 등(s9, s10)에서 허위채무라고 본 것은 증거를 종합한 판단이라 규칙으로 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고의 피상속인 소외 망 허철(1983.1.5 사망)의 채무내용" -/
  f1 : w.item = .debt
  /-- [s9] 원문: "소외 망 허철(1983.1.5 사망)" -/
  f3 : w.death = some 19830105

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "피상속인의 진정한 채무로 인정할 수 없다고 한 판단은 정당하고" -/
  a1 : w.owed = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .debt
    owed := false
    death := some 19830105 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C85Nu928
