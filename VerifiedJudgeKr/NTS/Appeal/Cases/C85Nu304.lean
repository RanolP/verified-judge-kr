import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1985-07-23 선고 85누304 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-07-23_85누304.md` (sha256 `bba200e31be756b8…`).
문장 대장: `docs/nts55/ledger/85누304.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C85Nu304

namespace I1

/-!
## 쟁점 85누304-1 — hold-out(사후 검증)

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s9] 원문: "본건 소는 위에서 본 전치절차를 제대로 이천하지 아니하고 한 부적법한 것이라고 할 것이니"

이 판결이 스스로 세운 법리로 증명함: two_stage
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 피고로부터 본건 양도소득세의 부과처분을 받고" -/
  f1 : w.tax = .national
  /-- [s9] 원문: "이에 대한 이의신청을 하였으나" -/
  f2 : (w.claim .objection).made = true
  /-- [s9] 원문: "심사 및 심판청구를 함이 없이 막바로 본건 행정소송을 제기한 것임이 분명하므로" -/
  f3 : (w.claim .review).made = false
  /-- [s9] 원문: "심사 및 심판청구를 함이 없이 막바로 본건 행정소송을 제기한 것임이 분명하므로" -/
  f4 : (w.claim .tribunal).made = false

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  exact unlawful_of_notExhausted w (notExhausted_of_none w hf.f1 hf.f3 hf.f4)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .objection => { made := true }
      | _ => {} }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C85Nu304
