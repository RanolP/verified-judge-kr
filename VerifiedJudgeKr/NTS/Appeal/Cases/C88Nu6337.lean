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

이 판결이 스스로 세운 법리로 증명함: income_notice_pair
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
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
  /-- [s10] 원문: "원고는 피고가 1984.2.7. 법인세 등의 부과처분과 아울러 한 갑종근로소득세(원고 회사의 대표이사에 대한 인정상여분)에 관한 소득금액 변동통지에 대하여는 심사청구를 하였으나" -/
  f7 : w.priorPair = some .incomeNotice
  /-- [s10] 원문: "그 심사결정(1984.3.30.)에 있어서도 위 갑종근로소득세와 그 부과처분에 대하여는 아무런 심리, 판단을 하지 아니하였고" -/
  f8 : w.reviewedNext = some false

theorem holding (w : World) (hf : Findings w) : Unlawful w ∧ ¬ Excused w := by
  have hi : IndependentPair w := Or.inr (Or.inr ⟨hf.f7, hf.f8, 19840317, hf.f4, by decide⟩)
  refine ⟨unlawful_of_notExhausted w (notExhausted_of_noTribunal w hf.f1 (Or.inr ⟨19850124, hf.f5, by decide⟩) hf.f3), ?_⟩
  intro h
  cases h with
  | general _ _ _ hn => exact hn hi
  | superseding _ _ _ hn _ => exact hn hi

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19840317
    suitFiled := some 19850124
    suitAmended := some 19850821
    priorPair := some .incomeNotice
    reviewedNext := some false }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, ⟨19850821, rfl, by decide⟩, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C88Nu6337
