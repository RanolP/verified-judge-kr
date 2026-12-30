import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2011-05-26 선고 2011도3161 (공문서 위조·위조 공문서 행사·특정 범죄 가중 처벌등에 관한 법률 위반(뇌물))

원문: precedent-kr `형사/대법원/대법원_2011-05-26_2011도3161.md` (sha256 `18dd70017b30aade…`).
문장 대장: `docs/agg3/ledger/2011도3161.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2011Do3161

namespace I1

/-!
## 쟁점 2011도3161-1 — 보정용

법원의 결론: 액수나 죄수에 관한 그 밖의 판단만 했다
[s17] 원문: "원심판결에는 작량감경에 관한 법리를 오해한 위법이 있고"

**미증명** (other): 대법원은 가중처벌 조항에 해당하는지를 판단하지 않았다. 프리미엄 상당의 뇌물수수가 유죄라는 원심을 수긍하고, 벌금형을 작량감경하지 않은 위법만으로 파기했다. 포괄일죄의 수뢰액 합계와 적용한 호, 시행 뒤 수수액을 말한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m9] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2008. 12. 26. 법률 제9169호로 개정되기 전의 것) 제2조 제1항" -/
  f1 : w.law = .bribe
  /-- [s13] 원문: "판시 제1의 가.항 뇌물수수죄" -/
  f2 : w.base = some .bribery
  /-- [s13] 원문: "포괄일죄인 피고인의 판시 제1의 가.항 뇌물수수죄 중 2008. 12. 26. 이후 수수한 범죄사실 부분" -/
  f3 : w.multi = some true
  /-- [s13] 원문: "2008. 12. 26. 이후 수수한 범죄사실 부분" -/
  f4 : w.endedNotBefore = some 20081226
  /-- [s4] 원문: "2011. 2. 15. 선고" -/
  f5 : w.lowerOn = some 20110215

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    multi := some true
    endedNotBefore := some 20081226
    lowerOn := some 20110215 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2011Do3161
