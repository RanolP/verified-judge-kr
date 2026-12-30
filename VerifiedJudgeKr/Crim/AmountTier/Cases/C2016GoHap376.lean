import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 의정부지방법원 2017-07-20 선고 2016고합376 (특정경제범죄가중처벌등에관한법률위반(배임))

원문: precedent-kr `형사/하급심/의정부지방법원_2017-07-20_2016고합376.md` (sha256 `9a8e4caf4de265ea…`).
문장 대장: `docs/agg3/ledger/2016고합376.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2016GoHap376

namespace I1

/-!
## 쟁점 2016고합376-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s64] 원문: "이 사건 공소사실은 범죄의 증명이 없는 때에 해당하므로"

**미증명** (rule_gap): 순환: 무죄의 이유가 액수가 아니라 임무위배, 배임의 고의, 손해 발생이 증명되지 않았다는 것, 곧 본죄의 불성립이다. 그 점이 다투어졌고 결론을 갈랐으므로 전제로 받지 않는다. Excluded에는 본죄 불성립의 갈래도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 특정경제범죄 가중처벌 등에 관한 법률(2012. 2. 10. 법률 제11304호로 개정되기 전의 것) 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [m1] 원문: "형법 제355조 제2항" -/
  f2 : w.base = some .breach
  /-- [s31] 원문: "2008. 10. 15." -/
  f3 : w.endedOn = some 20081015
  /-- [m1] 원문: "구 특정경제범죄 가중처벌 등에 관한 법률(2012. 2. 10. 법률 제11304호로 개정되기 전의 것)" -/
  f4 : w.citedOldBefore = some 20120210
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.lowerOn = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    endedOn := some 20081015
    citedOldBefore := some 20120210 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2016GoHap376
