import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2009-03-12 선고 2006두7904 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-03-12_2006두7904.md` (sha256 `eb256e309d044958…`).
문장 대장: `docs/pit127/ledger/2006두7904.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2006Du7904

namespace I2

/-!
## 쟁점 2006두7904-2 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s15] 원문: "이 사건 채권증서는 내국법인이 발행한 외화표시채권에 해당하지 않는다고 봄이 타당하다"

**미증명** (rule_gap): 쟁점은 역외회사 명의의 채권증서를 내국법인이 발행한 것으로 볼 수 있는지(가장행위·실질귀속의 종합 판단)다. 그 판단을 전제로 받으면 결론과 같아지므로 규칙을 만들지 않았다.
-/

end I2

namespace I3

/-!
## 쟁점 2006두7904-3 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s23] 원문: "원천징수의무자라고 판단한 것은 구 법인세법 제98조 제1항(제59조 제1항)에 정한 ‘외국법인의 국내원천 이자소득의 원천징수의무자’에 관한 법리를 오해"

이 판결이 스스로 세운 법리로 증명함: own_obligation_foreign
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "내국법인인 신한은행이 위 보증서에 따른 채무의 이행으로서 외국법인인 체이스 맨하탄에게 이 사건 이자를 실제 지급한" -/
  f1 : w.paidBy = some .guarantor

theorem holding (w : World) (hf : Findings w) : ¬ PayerOfIncome98 w := by
  rintro ⟨h, _⟩
  rw [hf.f1] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paidBy := some .guarantor }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Withholding.Cases.C2006Du7904
