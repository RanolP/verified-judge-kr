import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 1997-02-11 선고 96누3272 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-02-11_96누3272.md` (sha256 `299d105b97de5b1f…`).
문장 대장: `docs/gift2/ledger/96누3272.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C96Nu3272

namespace I2

/-!
## 쟁점 96누3272-2 — hold-out(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s14] 원문: "이 사건 증여사실을 인정한 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: deposit_presumption
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "증여하였음을 과세원인으로 하는 이 사건 부과처분" -/
  f1 : w.grounds = [.civil]
  /-- [s13] 원문: "소외 2의 예금이 인출되어 원고들 명의의 정기예금으로 예치되거나 기명식수익증권의 매입에 사용된" -/
  f2 : w.othersMoneyDeposited

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "특별한 사정에 대한 입증이 없음" -/
  a1 : ¬ w.presumptionRebutted

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Charged w := by
  refine ⟨.civil, by simp [hf.f1], ?_⟩
  exact Or.inr (Or.inl ⟨hf.f2, ha.a1⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.civil], othersMoneyDeposited := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.ScopeLedger.Cases.C96Nu3272
