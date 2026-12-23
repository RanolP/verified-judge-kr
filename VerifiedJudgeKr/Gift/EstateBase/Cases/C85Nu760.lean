import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1986-03-11 선고 85누760 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-03-11_85누760.md` (sha256 `7b4d0b69a6e44ef9…`).
문장 대장: `docs/inh13/ledger/85누760.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C85Nu760

namespace I3

/-!
## 쟁점 85누760-3 — hold-out(사후 검증)

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s13] 원문: "원심의 위와 같은 판단에 수긍이 가고"

**미증명** (no_facts): 상속개시 당시 피상속인이 그 연대보증채무를 부담하고 있었다(owed)고 말하는 구절이 없다. 판결문은 '재산상속인들이 연대보증인으로 그 회사에 대하여 가지고 있는 구상권'이라고만 적었고, 피상속인이 보증인이었는지와 상속개시일을 적지 않았다. 거주자 여부도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "소외 성창금속공업주식회사의 연대보증인으로 그 회사에 대하여 가지고 있는 25,590,372원의 구상권" -/
  f1 : w.item = .guaranty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "위 회사가 부채과다로 변제능력을 상실하여 사실상 변제불능이어서 위 회사에 대한 구상권행사가 불가능한 사실을 확정한 후" -/
  a1 : w.principalInsolvent

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.item = .guaranty ∧ w.principalInsolvent := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .guaranty
    principalInsolvent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.EstateBase.Cases.C85Nu760
