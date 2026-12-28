import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1990-11-13 선고 90도1054 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_1990-11-13_90도1054.md` (sha256 `113fd650d61a8a1a…`).
문장 대장: `docs/broker33/ledger/90도1054.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C90Do1054

namespace I1

/-!
## 쟁점 90도1054-1 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s7] 원문: "사례금명목으로 금원을 교부받은 행위도 부동산 중개업법상 유죄라고 판단한 것은 옳고"

**미증명** (no_facts): 피고인이 중개업자 등인지, 목적물이 중개대상물인지를 말하는 구절이 없다. 그 두 요건이 갖추어지면 사례금 명목이어도 금지행위가 된다는 점은 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "소정의 수수료를 초과하여 사례금명목으로 금원을 교부받은 행위" -/
  f1 : w.charge = some .overFee
  /-- [s7] 원문: "금원을 교부받은 행위" -/
  f2 : w.feeActuallyReceived = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "소정의 수수료를 초과하여 사례금명목으로 금원을 교부받은 행위" -/
  a1 : ∃ f, w.feeReceived = some f ∧ OverCap w f

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.isBrokerEtc = some true → ObjectOk w → Violation w := by
  intro hb ho
  simp only [Violation, hf.f1]
  exact ⟨hb, ho, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .overFee
    feeActuallyReceived := some true
    feeReceived := some 2
    capStated := some 1 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨⟨2, rfl, Or.inl ⟨1, rfl, by decide⟩⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C90Do1054
