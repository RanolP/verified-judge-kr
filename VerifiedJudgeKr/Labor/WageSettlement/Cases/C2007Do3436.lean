import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2007-06-29 선고 2007도3436 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2007-06-29_2007도3436.md` (sha256 `5213c1607cb586d4…`).
문장 대장: `docs/wage36/ledger/2007도3436.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2007Do3436

namespace I1

/-!
## 쟁점 2007도3436-1 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s9] 원문: "소추요건에 흠결이 있다고 할 수 없다"

**미증명** (no_facts): 판결문은 법정기간 내 미지급(NonPayment)만 말한다. 근로자성, 피고인의 사용자 지위, 퇴직 사실, 지급의무에 관한 구절이 없어 Offense w를 끌어낼 수 없다. 반의사불벌(¬ Barred w)도 끌어낼 수 없다. s9는 '고소가 없었다거나 처벌을 원하는 의사가 없었다고 하더라도' 소추요건 흠결이 아니라고만 하고, 피해자가 처벌불원 의사를 표시하지 않았다고 인정하는 구절(noPunishWish = false, wishToUpper = false)이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2007. 4. 11. 법률 제8372호로 전문 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [s8] 원문: "근로자에 대한 임금을 법정기간 내에 지급하지 아니한 이상" -/
  f2 : w.paidWithin14 = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NonPayment w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paidWithin14 := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2007Do3436
