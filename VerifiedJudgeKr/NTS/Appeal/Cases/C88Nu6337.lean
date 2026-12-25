import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1990-02-27 선고 88누6337 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-27_88누6337.md` (sha256 `993622228e96ea2d…`).
문장 대장: `docs/nts55/ledger/88누6337.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C88Nu6337

namespace I1

/-!
## 쟁점 88누6337-1 — hold-out(사후 검증)

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s13] 원문: "원고의 이 부분 소가 부적법하다고 한 원심의 판단은 정당하다고 할 것이고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 갑종근로소득세와 그 방위세의 부과처분의 취소를 구하는 소" -/
  f1 : w.tax = .national
  /-- [s10] 원문: "이에 대하여는 국세기본법 소정의 전심절차를 거쳤다고 인정할 증거가 없으며" -/
  f2 : (w.claim .review).made = false
  /-- [s10] 원문: "심판청구도 위의 소득금액 변동통지만을 대상으로 하였다는 것이고" -/
  f3 : (w.claim .tribunal).made = false
  /-- [s10] 원문: "피고는 1984.3.17.자로 원고에게 위와 같은 조세의 부과처분을 한 사실은 인정이 되나" -/
  f4 : w.dispDate = some 19840317
  /-- [s11] 원문: "원고는 1985.1.24. 이 사건 소를 제기함에 있어서도" -/
  f5 : w.suitFiled = some 19850124
  /-- [s11] 원문: "원심의 소송진행중에 비로소 갑종근로소득세와 그 방위세의 부과처분의 취소를 구하는 것으로 소를 변경한 것임을 알 수 있는 바(1985.8.21.자" -/
  f6 : ∃ d, w.suitAmended = some d ∧ toDays 19850821 ≤ toDays d

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이것만 가지고서 위 과세처분에 대하여 적법한 전심절차가 있었다거나 이 사건 갑종근로소득세 등의 취소를 구하는 부분의 소가 적법함에 돌아가게 된다고 할 수는 없다" -/
  a1 : ¬ Excused w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w ∧ ¬ Excused w := by
  refine ⟨?_, ?_⟩
  · exact unlawful_of_notExhausted w (notExhausted_of_none w hf.f1 hf.f2 hf.f3)
  · exact ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19840317
    suitFiled := some 19850124
    suitAmended := some 19850821 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨19850821, rfl, by decide⟩⟩, ⟨fun h => by
    cases h with
    | general hp _ _ => exact absurd hp (by decide)
    | superseding hs _ _ => exact absurd hs (by decide)⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C88Nu6337
