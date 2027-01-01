import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1987-06-09 선고 86누667 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-06-09_86누667.md` (sha256 `96d07a2dedd1cd53…`).
문장 대장: `docs/nts55/ledger/86누667.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C86Nu667

namespace I1

/-!
## 쟁점 86누667-1 — hold-out(사후 검증)

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s8] 원문: "위 각 과세처분에 관한 소는 부적법하다고 판단하고 있는 바, 기록에 비추어 검토하여 보면 원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍되고"

이 판결이 스스로 세운 법리로 증명함: income_notice_pair
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1984.4.2. 원고에게 갑종근로소득세 금 12,334,920원과 방위세 금 2,365,760원, 배당소득세 금 3,814,220원과 방위세 금 693,490원의 각 부과처분을 한 사실" -/
  f1 : w.tax = .national
  /-- [s8] 원문: "같은 해 6.4. 심사청구를 하였으나 위 갑종근로소득세 등 부과처분에 대하여는 일체 언급함이 없이 오직 위 상여 및 배당간주결정에 대하여서만 불복을 주장하였으며" -/
  f2 : (w.claim .review).made = false
  /-- [s8] 원문: "그 후의 심판청구에 있어서도 사정은 전혀 동일한 사실" -/
  f3 : (w.claim .tribunal).made = false
  /-- [s8] 원문: "1984.4.2. 원고에게 갑종근로소득세 금 12,334,920원과 방위세 금 2,365,760원, 배당소득세 금 3,814,220원과 방위세 금 693,490원의 각 부과처분을 한 사실" -/
  f4 : w.dispDate = some 19840402
  /-- [s9] 원문: "이 사건 과세처분의 통지를 받은 날인 1984.4.2" -/
  f5 : w.dispNotice = some 19840402
  /-- [s8] 원문: "위 소득금액변동통지만 받은 상태에서 위 변동통지 내지는 상여 및 배당간주결정을 독립된 행정처분으로 보고 이에 대하여 피고에게 이의신청을 하고" -/
  f6 : w.priorPair = some .incomeNotice
  /-- [s8] 원문: "국세청장도 이에 관해서만 당부를 판단하였고, 그 후의 심판청구에 있어서도 사정은 전혀 동일한 사실" -/
  f7 : w.reviewedNext = some false

theorem holding (w : World) (hf : Findings w) : Unlawful w ∧ ¬ Excused w := by
  have hi : IndependentPair w := Or.inr (Or.inr ⟨hf.f6, hf.f7, 19840402, hf.f4, by decide⟩)
  refine ⟨unlawful_of_notExhausted w (notExhausted_of_none w hf.f1 hf.f2 hf.f3), ?_⟩
  intro h
  cases h with
  | general _ _ _ hn => exact hn hi
  | superseding _ _ _ hn _ => exact hn hi

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19840402
    dispNotice := some 19840402
    priorPair := some .incomeNotice
    reviewedNext := some false }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C86Nu667
