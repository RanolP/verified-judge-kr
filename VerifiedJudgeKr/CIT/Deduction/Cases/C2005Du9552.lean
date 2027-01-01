import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2007-11-29 선고 2005두9552 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-11-29_2005두9552.md` (sha256 `a1c9217fbd071c2c…`).
문장 대장: `docs/cit19/ledger/2005두9552.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2005Du9552

namespace I1

/-!
## 쟁점 2005두9552-1 — 보정용

법원의 결론: 손금에 산입한다
[s10] 원문: "이러한 원심 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: rationalization
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 합리화기준이 정한 시기에 앞서 인수예정액을 초과하여 채무를 인수하고도 손금산입하지 못한 실제인수액" -/
  f1 : w.assumedEarlyExcess = true

theorem holding (w : World) (hf : Findings w) : Deductible w := by
  exact .rationalization hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assumedEarlyExcess := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2005두9552-3 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s20] 원문: "그와 같이 재평가된 무상주는 구 법인세법 제18조의3 제2항 제1호에서 정한 ‘다른 법인의 주식’에 해당한다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: revalued_share
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "재평가적립금을 자본전입하면서 무상으로 교부한 엘지칼텍스 주식회사의 주식 67,489주를 보유하고 있던 원고가 1995. 1. 1. 자산재평가법에 의하여 이를 57억 9천만 원으로 재평가한 사실" -/
  f1 : w.bonusShareRevalued = true
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제18조의3 제2항 제1호" -/
  f2 : w.oldLaw = true

theorem holding (w : World) (hf : Findings w) : OtherCorpShare w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bonusShareRevalued := true
    oldLaw := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Deduction.Cases.C2005Du9552
