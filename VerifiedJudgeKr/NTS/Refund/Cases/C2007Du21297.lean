import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2009-07-23 선고 2007두21297 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-07-23_2007두21297.md` (sha256 `4af316d9727da583…`).
문장 대장: `docs/nts45/ledger/2007두21297.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2007Du21297

namespace I1

/-!
## 쟁점 2007두21297-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s11] 원문: "결손금액증액경정청구 거부처분이 항고소송의 대상이 된다고 본 원심의 판단은 정당하고"

**미증명** (rule_gap): 법원이 판단한 것은 결손금액 증액 경정청구에 대한 거부가 항고소송의 대상인 처분이라는 점(처분성)이다. 규칙은 경정청구의 적법 요건(청구권자·대상·기간·사유)만 담고 있고 거부의 처분성을 말하는 명제가 없다. 청구 대상이 결손금액의 증액이라는 사실(f1)만 옮겼다(이 사실에서 SubjectCovered w는 나오지만 법원이 그것을 쟁점으로 판단한 것은 아니다). 기한 내 신고 여부, 법정신고기한, 청구일을 적은 사실 구절은 없다(s10의 '법정신고기한 내에 과세표준신고서를 제출'은 조문 설명이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "결손금액증액경정청구 거부처분" -/
  f1 : w.subject = .loss

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .loss }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2007Du21297
