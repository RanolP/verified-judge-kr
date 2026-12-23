import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2003-10-10 선고 2002두9667 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-10-10_2002두9667.md` (sha256 `93d2f7f8aba434ed…`).
문장 대장: `docs/inh60/ledger/2002두9667.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2002Du9667

namespace I1

/-!
## 쟁점 2002두9667-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s8] 원문: "이와 다른 전제에서 이 사건 규정을 무효로 본 원심에는 비상장주식의 평가에 관한 법리를 오해한 위법이 있고"

**미증명** (rule_gap): 쟁점은 순손익가치를 '해당 사업연도 종료일 현재의 발행주식총수'로 나누어 계산하도록 한 시행령 제56조 제2항이 유효한지다. 규칙은 법 제63조와 시행령 제54조·제56조의 산식을 옮기지 않고 suppApplied(판단 전제)로만 받는다. 대법원은 그 규정이 무효가 아니라고만 하고 사건을 환송했으며, 보충적 평가방법을 법령대로 적용했다는 판단 구절이 없다. '시가를 산정하기 어렵다'는 것도 피고들이 그렇게 보았다는 구절뿐이고 법원의 판단 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세및증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s6] 원문: "증여세를 부과하면서 1997. 7. 8. 증여분에 대하여는" -/
  f2 : w.cause = .gift
  /-- [s6] 원문: "1997. 7. 8. 증여분에 대하여는" -/
  f3 : w.baseDate = 19970708
  /-- [s6] 원문: "비상장주식인 ‘소외 2 회사’의 주식" -/
  f4 : w.asset = .unlistedShare
  /-- [s6] 원문: "보충적 방법으로 구 상속세및증여세법시행령(1998. 12. 31. 대통령령 제15971호로 개정되기 전의 것, 아래에서 ‘시행령’은 이를 가리킨다) 제54조 제1항 소정의 산식(이하 ‘이 사건 산식’이라 한다)에 따라 1주당 가액을 산정한 사실" -/
  f5 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 19970708
    asset := .unlistedShare
    method := .supplementary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2002Du9667
