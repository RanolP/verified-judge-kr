import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2003-11-28 선고 2003두4249 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-11-28_2003두4249.md` (sha256 `42d5a341a7c52dd4…`).
문장 대장: `docs/inh60/ledger/2003두4249.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2003Du4249

namespace I1

/-!
## 쟁점 2003두4249-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s9] 원문: "이와 달리 판단한 원심판결에는 시행령 제31조 제5항 소정의 증여의제가액 산정방법에 관한 법리를 오해한 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: compare_before_after
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세및증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제41조, 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s7] 원문: "원고들에게 증여세를 부과한 처분" -/
  f2 : w.cause = .gift
  /-- [s7] 원문: "소외 3이 1998. 12. 31.경 소외 1 회사에 대한 채권 34억 원과 소외 2 회사에 대한 채권 28억 5,000만 원을 포기하여 그 상당액의 채무를 면제한 사실" -/
  f3 : w.baseDate = 19981231
  /-- [s7] 원문: "비상장법인이자 결손금이 있는 법인인 소외 1 회사와 소외 2 회사" -/
  f4 : w.asset = .unlistedShare
  /-- [s7] 원문: "채무면제액을 총발행주식으로 나눈 다음 원고들의 소유주식수를 곱하는 방법으로 의제되는 이익을 산정하여" -/
  f5 : w.forgivenPerShare = true

theorem holding (w : World) (hf : Findings w) : ForgivenessMisvalued w := by
  exact ⟨by simp [NewLaw, hf.f1], hf.f2, by rw [hf.f3]; decide, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 19981231
    asset := .unlistedShare
    forgivenPerShare := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2003Du4249
