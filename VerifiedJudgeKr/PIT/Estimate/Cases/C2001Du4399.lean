import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2003-03-11 선고 2001두4399 (소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-03-11_2001두4399.md` (sha256 `e5538f3a633a11e7…`).
문장 대장: `docs/pit80/ledger/2001두4399.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2001Du4399

namespace I1

/-!
## 쟁점 2001두4399-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s12] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: omitted_expense, written_review
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "서면조사결정된 1995년도 과세표준 및 세액에서 누락된 사실" -/
  f1 : w.writtenReview = true
  /-- [s11] 원문: "그 신고를 하지 아니함으로써 그 금액이" -/
  f2 : w.omittedNeverReported = true
  /-- [s11] 원문: "신고누락된 소득금액이 있음을 밝혀 그 금액을 가산하여 과세표준과 세액을 경정한 이 사건 처분은 실지조사의 방법에 의한 것" -/
  f3 : w.revenueByAudit = true
  /-- [s11] 원문: "원고가 제출하는 장부 등은 어느 것이나 믿기 어렵거나 이를 인정하기에 부족하다" -/
  f4 : w.extraExpenseUnproven = true

theorem holding (w : World) (hf : Findings w) : ActualAfterReview w := by
  exact ⟨hf.f1, hf.f2, hf.f3, Or.inr hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    writtenReview := true
    omittedNeverReported := true
    revenueByAudit := true
    extraExpenseUnproven := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C2001Du4399
