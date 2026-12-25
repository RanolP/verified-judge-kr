import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1987-11-10 선고 87누554 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-11-10_87누554.md` (sha256 `c917a56840034a6f…`).
문장 대장: `docs/nts14/ledger/87누554.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C87Nu554

namespace I1

/-!
## 쟁점 87누554-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s12] 원문: "실질과세의 원칙에 위배되는 위법한 처분"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고와 소외 최관용 공동명의로" -/
  f1 : .holder ∈ w.titled
  /-- [s11] 원문: "1985.1.17 소외 김종남에게" -/
  f2 : .behind ∈ w.disposed
  /-- [s11] 원문: "1985.1.17" -/
  f4 : w.date = some 19850117
  /-- [s12] 원문: "원고에 대하여 양도소득세 등을 부과한 피고의 이 사건 과세처분" -/
  f5 : w.taxed = some .holder

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이를 소외 김종남에게 양도하여 양도소득을 얻은 사람은" -/
  a1 : .behind ∈ w.received

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : TitledNonSellerNotTransferor w := by
  exact ⟨hf.f1, hf.f2, ha.a1, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    disposed := [.behind],
    received := [.behind],
    date := some 19850117,
    taxed := some .holder }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C87Nu554
