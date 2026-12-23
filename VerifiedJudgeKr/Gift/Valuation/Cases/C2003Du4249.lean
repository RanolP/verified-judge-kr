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

**미증명** (rule_gap): 쟁점은 법 제41조·시행령 제31조 제5항의 증여의제이익('증가된 주식 1주당 가액') 산정방법이다. 과세관청은 채무면제액을 총발행주식수로 나누어 소유주식수를 곱했는데, 이는 시가 평가도 보충적 평가도 아니어서 World의 method(market·supplementary)로 옮길 수 없고, 거래 전후의 주식가액을 비교해야 한다는 법리와 전후 모두 부수이면 증가액이 없다는 법리가 규칙에 없다. 또 대법원은 거래 전후 1주당 가액을 스스로 인정하지 않고 파기환송했다(부수라는 것은 원고들의 주장으로만 소개됨).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세및증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제41조, 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s7] 원문: "원고들에게 증여세를 부과한 처분" -/
  f2 : w.cause = .gift
  /-- [s7] 원문: "소외 3이 1998. 12. 31.경 소외 1 회사에 대한 채권 34억 원과 소외 2 회사에 대한 채권 28억 5,000만 원을 포기하여 그 상당액의 채무를 면제한 사실" -/
  f3 : w.baseDate = 19981231
  /-- [s7] 원문: "비상장법인이자 결손금이 있는 법인인 소외 1 회사와 소외 2 회사" -/
  f4 : w.asset = .unlistedShare

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 19981231
    asset := .unlistedShare }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2003Du4249
