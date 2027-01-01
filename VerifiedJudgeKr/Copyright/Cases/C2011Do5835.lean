import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2013-02-15 선고 2011도5835 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2013-02-15_2011도5835.md` (sha256 `858f195128079904…`).
문장 대장: `docs/copyright/ledger/2011도5835.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2011Do5835

namespace I1

/-!
## 쟁점 2011도5835-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s11] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 저작자들이 외국 법인에 양도·포괄 허락을 했는지가 다툼이다. "양도하였다거나 포괄적 이용허락을 하였다고 볼 수 없다"(볼 만한 사정은 없다)는 결론뿐이고, 인정된 약정은 다른 당사자 사이의 것이다. [s9]의 유보 추정을 쓰려면 "외부적으로 표현되지 않았다"는 사실이 필요하다. 빠진 사실: 저작자들과 외국 법인 사이의 양도·허락 약정의 내용, 유보가 외부에 표현되었는지.
-/

end I1

namespace I2

/-!
## 쟁점 2011도5835-2 — 보정용

법원의 결론: 일반 공정이용 항변 불가
[s15] 원문: "공정이용의 법리가 인정됨을 전제로 하는 한 상고이유의 주장은 이유 없다"

이 판결이 스스로 세운 법리로 증명함: no_general_fair_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 저작권법(2009. 3. 25. 법률 제9529호로 개정되기 전의 것)" -/
  f1 : w.lawBefore11110

theorem holding (w : World) (hf : Findings w) : NoGeneralFairUse w := by
  exact .oldLaw hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore11110 := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2011도5835-3 — 보정용

법원의 결론: 인용 면책 대상이 아님
[s20] 원문: "‘공표된 저작물의 인용’에 해당하는 행위라고 보기는 어렵다"

이 판결이 스스로 세운 법리로 증명함: quotation_subordinate, whole_attachment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 논문 전체를 그대로 복사하여 신청서에 첨부한 것" -/
  f1 : w.copiedWholeAsAttachment

theorem holding (w : World) (hf : Findings w) : QuotationInapplicable w := by
  exact .wholeAttachment hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedWholeAsAttachment := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2011도5835-4 — 보정용

법원의 결론: 사적 복제가 아님
[s25] 원문: "‘사적 이용을 위한 복제’에 해당하지 않는다"

이 판결이 스스로 세운 법리로 증명함: approval_copy_for_profit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "그 대표이사이던 피고인은 ‘리프리놀 - 초록입홍합 추출 오일복합물’을 개별인정형 기능성 원료로 인정받기 위하여 저자들의 동의 없이 최신의학 Vol. 45., No. 5(2002년)에 게재되어 있던 이 사건 논문 전체를 직접 복제하여 식약청에 제출한 사실" -/
  f1 : w.copiedForProductApproval
  /-- [s19] 원문: "인정받을 경우 이를 이용하여 제조한 제품의 판매에 있어 상당한 이익이 예상되는 사실" -/
  f2 : w.approvalMeansSalesProfit

theorem holding (w : World) (hf : Findings w) : PrivateCopyInapplicable w := by
  exact .forProductApproval hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedForProductApproval := True
    approvalMeansSalesProfit := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Copyright.Ledger.Cases.C2011Do5835
