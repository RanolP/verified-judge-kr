import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2009-10-29 선고 2007두10792 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-10-29_2007두10792.md` (sha256 `b26a8793d180d652…`).
문장 대장: `docs/nts45/ledger/2007두10792.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2007Du10792

namespace I1

/-!
## 쟁점 2007두10792-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s10] 원문: "같은 취지의 원심 판단은 정당하고"

**미증명** (no_facts): 법원은 법정신고기한 내에 신고한 자가 증액경정처분에 대한 불복청구기간이 지났는지와 상관없이 법정신고기한 경과 후 2년 이내에는 감액경정청구를 할 수 있다는 법리(s9)를 말하고 같은 취지의 원심을 수긍했을 뿐이다. 판결문에는 원고가 과세표준신고서를 법정신고기한 내에 제출했다는 구절, 법정신고기한, 경정청구일, 증액경정처분일, 과세기간을 말하는 구절이 없어 Standing1 w와 OrdinaryTimely w를 끌어낼 수 없다. 청구 대상이 과세표준·세액의 감액이라는 사실(f1)만 옮겼다(그것에서 나오는 SubjectCovered w는 허용 목표라 부분 증명으로 적지 못한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고의 감액경정청구를 전부 거부한 것은 위법하다고 판단하였다" -/
  f1 : w.subject = .tax

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .tax }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2007Du10792
