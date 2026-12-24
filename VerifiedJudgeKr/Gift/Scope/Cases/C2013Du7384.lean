import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2016-02-18 선고 2013두7384 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-02-18_2013두7384.md` (sha256 `871b33b4c50ac2c2…`).
문장 대장: `docs/gift2/ledger/2013두7384.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2013Du7384

namespace I1

/-!
## 쟁점 2013두7384-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s25] 원문: "증여세를 부과한 이 사건 처분이 적법하다고 판단한 것은"

이 판결이 스스로 세운 법리로 증명함: money_return_political
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "구 조세특례제한법 제76조 제3항을 적용하여" -/
  f1 : w.grounds = [.politicalMoney]
  /-- [s22] 원문: "합계 32억 1,000만 원의 이 사건 금전을 정치자금으로 기부받은 사실" -/
  f2 : w.isMoney

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "정치자금법 제32조 제1호를 위반하여 정치자금으로 기부받은" -/
  a1 : w.illegalPoliticalMoney

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Charged w ∧ ¬ ReturnReliefPossible w := by
  exact ⟨⟨.politicalMoney, by simp [hf.f1], ha.a1⟩, fun h => h.1 hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.politicalMoney], illegalPoliticalMoney := True, isMoney := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C2013Du7384
