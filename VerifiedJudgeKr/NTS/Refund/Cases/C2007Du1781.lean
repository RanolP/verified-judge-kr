import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2009-07-09 선고 2007두1781 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-07-09_2007두1781.md` (sha256 `b8d9f9ed0a1ac956…`).
문장 대장: `docs/nts45/ledger/2007두1781.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2007Du1781

namespace I1

/-!
## 쟁점 2007두1781-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s10] 원문: "결손금액증액경정청구 거부처분이 항고소송의 대상이 된다고 본 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: loss_refusal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고가 이를 거부한 것은 위법하다고 판단하였는바" -/
  f1 : w.refused = some true
  /-- [s10] 원문: "결손금액증액경정청구 거부처분이 항고소송의 대상이 된다고 본 원심의 판단은 정당하고" -/
  f2 : w.subject = .loss

theorem holding (w : World) (hf : Findings w) : Standing1 w ∧ OrdinaryTimely w → RefusalReviewable w := by
  intro h
  exact ⟨hf.f1, by simp [SubjectCovered, hf.f2], h.1, h.2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    refused := some true
    subject := .loss }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두1781-2 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s16] 원문: "피고가 이를 거부한 것은 위법하다고 판단하였는바, 앞서 본 각 법리와 기록에 비추어 살펴보면 원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 쟁점은 당초 손금으로 계상하지 않은 자사주처분손실준비금을 경정청구로 신고조정해 손금에 산입할 수 있는지, 당해 사업연도에 처분가능이익이 없어 적립하지 못한 경우에도 그런지(법인세법 제61조 제1항, 구 조세특례제한법 제104조의3의 해석)다. 이는 신고한 결손금액이 정당한 금액에 미달하는지의 본안 문제라 규칙에 없다. 또 판결문에는 기한 내 신고, 법정신고기한, 경정청구일을 말하는 구절이 없어 적법 요건도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "결손금액증액경정청구 거부처분이 항고소송의 대상이 된다고 본 원심의 판단은 정당하고" -/
  f1 : w.subject = .loss

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .loss }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Refund.Cases.C2007Du1781
