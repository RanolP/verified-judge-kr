import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2003-07-25 선고 2001두10721 (법인세액환급거부처분취소등)

원문: precedent-kr `세무/대법원/대법원_2003-07-25_2001두10721.md` (sha256 `73da85a6ce5be6df…`).
문장 대장: `docs/nts45/ledger/2001두10721.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2001Du10721

namespace I1

/-!
## 쟁점 2001두10721-1 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s9] 원문: "원고의 주장은 받아들일 수 없는 것임이 분명하므로"

이 판결이 스스로 세운 법리로 증명함: carryback
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 결손금 소급공제에 의한 환급을 구한다는 취지" -/
  f1 : w.subject = .lossCarryback

theorem holding (w : World) (hf : Findings w) : ¬ ClaimUnderArticle w := by
  exact not_claim_of_not_subject w (by simp [SubjectCovered, hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .lossCarryback }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2001Du10721
