import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2011-07-28 선고 2009도9122 (업무상 횡령·뇌물 공여·특정 범죄 가중 처벌등에 관한 법률 위반(뇌물)·범죄 수익 은닉의 규제및 처벌등에 관한 법률 위반)

원문: precedent-kr `형사/대법원/대법원_2011-07-28_2009도9122.md` (sha256 `681c0dea0dd83ed5…`).
문장 대장: `docs/agg3/ledger/2009도9122.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2009Do9122

namespace I1

/-!
## 쟁점 2009도9122-1 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s17] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (rule_gap): 순환: 무죄의 이유가 액수가 아니라 받은 돈이 동업에 따른 이익배당금 등이어서 뇌물이 아니라는 것, 곧 본죄의 불성립이다. 그 점이 상고이유로 다투어졌고 결론을 갈랐으므로 전제로 받지 않는다. Excluded에는 본죄 불성립으로 가중처벌이 배제되는 갈래도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고인 2의 구 특정범죄 가중처벌 등에 관한 법률(이하 ‘특가법’이라 한다) 위반(뇌물)의 점" -/
  f1 : w.law = .bribe
  /-- [s13] 원문: "이익배당금이나 대여금 등으로 합계 4억 7,200만 원을 주고받은" -/
  f2 : w.acts = [⟨.cash 472000000, .self, none, none, none⟩]
  /-- [s13] 원문: "합계 4억 7,200만 원을 주고받은" -/
  f3 : w.exhaustive = true
  /-- [s4] 원문: "2009. 8. 19. 선고" -/
  f4 : w.lowerOn = some 20090819

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    acts := [⟨.cash 472000000, .self, none, none, none⟩]
    exhaustive := true
    lowerOn := some 20090819 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009도9122-2 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s42] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 사업에 참여할 기회라는 무형의 이익의 가액이 얼마인지, 또는 가액을 산정할 수 없는지를 말한 구절이 없다. 법원은 뇌물수수죄의 공소시효 5년이 지났다는 이유로 면소를 수긍했을 뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "피고인 2에 대한 특가법 위반(뇌물)의 공소사실" -/
  f1 : w.law = .bribe
  /-- [s41] 원문: "위 뇌물수수 범행" -/
  f2 : w.base = some .bribery
  /-- [s4] 원문: "2009. 8. 19. 선고" -/
  f3 : w.lowerOn = some 20090819

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    lowerOn := some 20090819 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C2009Do9122
