import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2001-11-13 선고 2000두536 (물납신청거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-13_2000두536.md` (sha256 `1793ce74762cfa3f…`).
문장 대장: `docs/nts55/ledger/2000두536.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2000Du536

namespace I1

/-!
## 쟁점 2000두536-1 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s8] 원문: "이 사건 소를 각하한 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 처분에 대한 심사청구기간인 통지를 받은 날로부터 60일" -/
  f1 : w.tax = .national
  /-- [s8] 원문: "제기한 이 사건 심사청구" -/
  f2 : (w.claim .review).made = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "통지를 받은 날로부터 60일이 경과한 후 제기한 이 사건 심사청구가 기간을 준수하지 못하여" -/
  a1 : ClaimLate w .review

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w := by
  exact unlawful_of_notExhausted w (notExhausted_of_late w .review hf.f1 hf.f2 ha.a1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispNotice := some 19960101
    claim := fun s => match s with
      | .review => { made := true, filed := some 19960601 }
      | _ => {} }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨⟨19960101, 19960601, rfl, .disp _ rfl (Or.inl rfl), not_claimWithin_of_gap _ _ _ (by decide)⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2000Du536
