import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2016-06-23 선고 2016도3753 (특정범죄가중처벌등에관한법률위반(뇌물)(인정된죄명:수뢰후부정처사·부정처사후수뢰·부정처사후뇌물수수약속)·정보통신망이용촉진및정보보호등에관한법률위반(명예훼손)·뇌물공여약속·뇌물공여·뇌물공여의사표시)

원문: precedent-kr `형사/대법원/대법원_2016-06-23_2016도3753.md` (sha256 `c60b74f9956af8bd…`).
문장 대장: `docs/agg3/ledger/2016도3753.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2016Do3753

namespace I1

/-!
## 쟁점 2016도3753-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s17] 원문: "특정범죄가중법 위반의 점 등은 무죄라고 판단한 것은 정당한 것으로 인정된다"

**미증명** (no_facts): 순환: 약속한 뇌물의 가액을 확정할 수 있는지가 바로 다툰 점이어서 unascertainable을 전제로 받지 않는다. 지분의 가치, 사무실운영비, PF자금이 확정되지 않았다는 사정에서 산정 불능을 끌어내는 규칙은 없고, 범행일을 말한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "특정범죄 가중처벌 등에 관한 법률 제2조 제1항 제1호" -/
  f1 : w.law = .bribe
  /-- [s14] 원문: "형법 제131조 제2항의 부정처사후 뇌물약속죄를 적용하고" -/
  f2 : w.base = some .bribery
  /-- [s4] 원문: "2016. 2. 17. 선고" -/
  f3 : w.lowerOn = some 20160217

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    lowerOn := some 20160217 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016도3753-2 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s36] 원문: "위와 같은 원심의 판단은 넉넉히 수긍할 수 있고"

**미증명** (rule_gap): 순환: 무죄의 이유가 뇌물을 주고받기로 하는 확정적 의사합치가 인정되지 않는다는 것, 곧 본죄의 불성립이다. 그 점이 다투어졌고 결론을 갈랐으므로 전제로 받지 않는다. Excluded에는 본죄 불성립의 갈래도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s4] 원문: "2016. 2. 17. 선고" -/
  f1 : w.lowerOn = some 20160217

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    lowerOn := some 20160217 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C2016Do3753
