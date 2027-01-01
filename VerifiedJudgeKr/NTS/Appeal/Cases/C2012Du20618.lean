import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2014-12-11 선고 2012두20618 (부가가치세등부과처분및제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-12-11_2012두20618.md` (sha256 `16f9b2229e1bb5ac…`).
문장 대장: `docs/nts55/ledger/2012두20618.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2012Du20618

namespace I1

/-!
## 쟁점 2012두20618-1 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s13] 원문: "원심의 이러한 판단에 상고이유로 주장하는 바와 같이 전심절차 완화에 관한 법리를 오해한 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: excuse, secondary_separate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이들에게 위 부가가치세와 법인세를 부과하는 이 사건 제2차 처분을 한 사실" -/
  f1 : w.tax = .national
  /-- [s11] 원문: "피고는 2010. 7. 16. 원고 회사의 과점주주인 원고 2, 3, 4를 제2차 납세의무자로 지정하고" -/
  f2 : w.dispDate = some 20100716
  /-- [s11] 원문: "원고 2, 3, 4는 이 사건 제2차 처분에 관한 전심절차를 거치지 아니한 사실" -/
  f3 : (w.claim .review).made = false
  /-- [s11] 원문: "원고 2, 3, 4는 이 사건 제2차 처분에 관한 전심절차를 거치지 아니한 사실" -/
  f4 : (w.claim .tribunal).made = false
  /-- [s11] 원문: "원고 회사는 조세심판원에 이 사건 제1차 처분의 취소를 구하는 심판청구를 제기하였으나 기각되었고" -/
  f5 : w.priorMerits = true
  /-- [s11] 원문: "원고 회사의 과점주주인 원고 2, 3, 4를 제2차 납세의무자로 지정하고 이들에게 위 부가가치세와 법인세를 부과하는 이 사건 제2차 처분" -/
  f6 : w.priorPair = some .principalAndSecondary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 제2차 처분에 대하여는 국세청장과 조세심판원으로 하여금 다시 판단할 수 있는 기회를 부여하였다고 볼 수 없을 뿐만 아니라" -/
  a1 : ¬ w.opportunity

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w ∧ ¬ Excused w := by
  refine ⟨?_, ?_⟩
  · exact unlawful_of_notExhausted w (notExhausted_of_none w hf.f1 hf.f3 hf.f4)
  · intro h
    cases h with
    | general _ ho _ _ => exact ha.a1 ho
    | superseding _ _ _ _ hp => exact hp hf.f6

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20100716
    priorMerits := true
    priorPair := some .principalAndSecondary }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2012Du20618
